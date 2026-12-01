namespace TeacherERP.Application.Interfaces;

public interface IFirebasePushDeliveryService
{
    Task DispatchPendingAsync();
}

public sealed record FirebasePushMessage(
    Guid RecipientUserId,
    Guid NotificationId,
    Guid TenantId,
    string Type,
    string Message,
    Guid? RelatedId);

public sealed record FirebasePushSendResult(bool Sent, bool InvalidToken = false);

public interface IFirebasePushSender
{
    bool IsConfigured { get; }
    Task<FirebasePushSendResult> SendAsync(string token, FirebasePushMessage message, CancellationToken cancellationToken);
}
