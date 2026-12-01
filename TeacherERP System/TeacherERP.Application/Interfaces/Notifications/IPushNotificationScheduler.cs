namespace TeacherERP.Application.Interfaces;

/// <summary>Schedules push delivery after application notifications are persisted.</summary>
public interface IPushNotificationScheduler
{
    void SchedulePendingDelivery();
}

/// <summary>Fallback for hosts that do not run a background job provider.</summary>
public sealed class NoOpPushNotificationScheduler : IPushNotificationScheduler
{
    public void SchedulePendingDelivery() { }
}
