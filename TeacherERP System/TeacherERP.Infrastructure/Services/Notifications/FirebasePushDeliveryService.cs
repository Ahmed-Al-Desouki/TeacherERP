using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Logging;
using TeacherERP.Application.Interfaces;
using TeacherERP.Infrastructure.Data;

namespace TeacherERP.Infrastructure.Services.Notifications;

public sealed class FirebasePushDeliveryService : IFirebasePushDeliveryService
{
    private static readonly TimeSpan TransactionGracePeriod = TimeSpan.FromSeconds(10);
    private static readonly TimeSpan RetentionWindow = TimeSpan.FromDays(7);
    private const int BatchSize = 50;

    private readonly AppDbContext _context;
    private readonly IPushDeviceTokenRepository _tokens;
    private readonly IFirebasePushSender _sender;
    private readonly ILogger<FirebasePushDeliveryService> _logger;

    public FirebasePushDeliveryService(
        AppDbContext context,
        IPushDeviceTokenRepository tokens,
        IFirebasePushSender sender,
        ILogger<FirebasePushDeliveryService> logger)
    {
        _context = context;
        _tokens = tokens;
        _sender = sender;
        _logger = logger;
    }

    public async Task DispatchPendingAsync()
    {
        if (!_sender.IsConfigured) return;

        var now = DateTime.UtcNow;
        var pending = await _context.Notifications
            .Where(x => x.PushSentAt == null
                && x.CreatedAt <= now.Subtract(TransactionGracePeriod)
                && x.CreatedAt >= now.Subtract(RetentionWindow))
            .OrderBy(x => x.CreatedAt)
            .Take(BatchSize)
            .ToListAsync();

        foreach (var notification in pending)
        {
            var deviceTokens = await _tokens.GetTokensAsync(notification.RecipientUserId, CancellationToken.None);
            if (deviceTokens.Count == 0)
            {
                notification.MarkPushSent();
                continue;
            }

            var message = new FirebasePushMessage(
                notification.RecipientUserId,
                notification.Id,
                notification.TenantId,
                notification.Type.ToString(),
                notification.Message,
                notification.RelatedId);
            var atLeastOneDelivered = false;
            var hasRetryableFailure = false;

            foreach (var token in deviceTokens)
            {
                var result = await _sender.SendAsync(token, message, CancellationToken.None);
                atLeastOneDelivered |= result.Sent;
                if (result.InvalidToken)
                    await _tokens.RemoveAsync(notification.RecipientUserId, token, CancellationToken.None);
                else if (!result.Sent)
                    hasRetryableFailure = true;
            }

            // A successful delivery to any registered device prevents duplicates to that device on retry.
            if (atLeastOneDelivered || !hasRetryableFailure)
                notification.MarkPushSent();
        }

        if (pending.Count > 0)
            await _context.SaveChangesAsync();

        if (pending.Count == BatchSize)
            _logger.LogInformation("FCM push delivery batch reached its limit of {BatchSize}.", BatchSize);
    }
}
