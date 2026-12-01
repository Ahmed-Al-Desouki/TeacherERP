// موجود (تعديل) — TeacherERP.Application/Attendance/NotificationService.cs
using TeacherERP.Application.Interfaces;
using TeacherERP.Domain.Entities;

namespace TeacherERP.Application.Attendance
{
    public class NotificationService : INotificationService
    {
        private readonly INotificationRepository _repository;
        private readonly IPushNotificationScheduler _pushScheduler;

        public NotificationService(
            INotificationRepository repository,
            IPushNotificationScheduler pushScheduler)
        {
            _repository = repository;
            _pushScheduler = pushScheduler;
        }

        public Task NotifyUserAsync(
            Guid tenantId, Guid recipientUserId, NotificationType type,
            string message, Guid? relatedId, CancellationToken cancellationToken)
        {
            cancellationToken.ThrowIfCancellationRequested();
            Add(recipientUserId, tenantId, type, message, relatedId);
            _pushScheduler.SchedulePendingDelivery();
            return Task.CompletedTask;
        }

        public async Task NotifyTeacherAsync(
            Guid tenantId, NotificationType type, string message, Guid? relatedId, CancellationToken cancellationToken)
        {
            var teacherId = await _repository.GetTeacherRecipientIdAsync(tenantId, cancellationToken);
            Add(teacherId, tenantId, type, message, relatedId);
            _pushScheduler.SchedulePendingDelivery();
        }

        public async Task NotifyStaffAsync(
            Guid tenantId, NotificationType type, string message, Guid? relatedId, CancellationToken cancellationToken)
        {
            var recipients = await _repository.GetStaffRecipientIdsAsync(tenantId, cancellationToken);

            foreach (var recipientId in recipients)
            {
                Add(recipientId, tenantId, type, message, relatedId);
            }
            if (recipients.Count > 0)
                _pushScheduler.SchedulePendingDelivery();
        }

        public async Task NotifyGroupStudentsAsync(
            Guid tenantId, Guid groupId, NotificationType type,
            string message, Guid relatedId, CancellationToken cancellationToken)
        {
            var recipients = await _repository.GetGroupStudentRecipientIdsAsync(
                tenantId, groupId, cancellationToken);

            foreach (var recipientId in recipients)
            {
                Add(recipientId, tenantId, type, message, relatedId);
            }
            if (recipients.Count > 0)
                _pushScheduler.SchedulePendingDelivery();
        }

        private void Add(Guid recipientUserId, Guid tenantId, NotificationType type, string message, Guid? relatedId)
        {
            var boundedMessage = message.Length <= 300 ? message : message[..300];
            _repository.Add(Notification.Create(recipientUserId, tenantId, type, boundedMessage, relatedId));
        }
    }
}
