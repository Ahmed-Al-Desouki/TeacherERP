import 'notification_models.dart';

abstract interface class NotificationsRepository {
  Future<NotificationPage> load({
    required bool unreadOnly,
    required int page,
    required int pageSize,
  });
  Future<void> markRead(String id);
  Future<void> markAllRead();
  Future<WhatsAppShare> loadShare(String id);
}
