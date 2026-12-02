import '../domain/notification_models.dart';
import '../domain/notifications_repository.dart';
import 'notifications_remote_data_source.dart';

class NotificationsRepositoryImpl implements NotificationsRepository {
  NotificationsRepositoryImpl(this.remote);
  final NotificationsRemoteDataSource remote;
  @override
  Future<NotificationPage> load({
    required bool unreadOnly,
    required int page,
    required int pageSize,
  }) => remote.load(unreadOnly: unreadOnly, page: page, pageSize: pageSize);
  @override
  Future<void> markRead(String id) => remote.markRead(id);
  @override
  Future<void> markAllRead() => remote.markAllRead();
  @override
  Future<WhatsAppShare> loadShare(String id) => remote.loadShare(id);
}
