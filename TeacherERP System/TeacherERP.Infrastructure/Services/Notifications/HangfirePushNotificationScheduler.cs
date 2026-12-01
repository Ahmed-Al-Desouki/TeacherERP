using Hangfire;
using Microsoft.Extensions.Logging;
using TeacherERP.Application.Interfaces;

namespace TeacherERP.Infrastructure.Services.Notifications;

public sealed class HangfirePushNotificationScheduler : IPushNotificationScheduler
{
    private readonly IBackgroundJobClient _jobs;
    private readonly ILogger<HangfirePushNotificationScheduler> _logger;

    public HangfirePushNotificationScheduler(
        IBackgroundJobClient jobs,
        ILogger<HangfirePushNotificationScheduler> logger)
    {
        _jobs = jobs;
        _logger = logger;
    }

    public void SchedulePendingDelivery()
    {
        // Notification rows are saved in the same unit of work as the business event.
        // A short delay lets that transaction commit before the dispatcher queries them.
        try
        {
            _jobs.Schedule<IFirebasePushDeliveryService>(
                delivery => delivery.DispatchPendingAsync(), TimeSpan.FromSeconds(2));

            // Covers transactions that take longer than expected; delivery is idempotently
            // marked on each notification and the recurring job remains the final fallback.
            _jobs.Schedule<IFirebasePushDeliveryService>(
                delivery => delivery.DispatchPendingAsync(), TimeSpan.FromSeconds(10));
        }
        catch (Exception exception)
        {
            // Push delivery is secondary: a Hangfire outage must not fail the business action.
            _logger.LogWarning(exception, "Could not enqueue immediate push delivery; the recurring dispatcher will retry.");
        }
    }
}
