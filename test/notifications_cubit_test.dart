import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:smart_teacher_erp/features/notifications/domain/notification_models.dart';
import 'package:smart_teacher_erp/features/notifications/domain/notifications_repository.dart';
import 'package:smart_teacher_erp/features/notifications/presentation/notifications_cubit.dart';

void main() {
  group('NotificationsCubit', () {
    test('ignores a stale response after the filter changes', () async {
      final allNotifications = Completer<NotificationPage>();
      final unreadNotifications = Completer<NotificationPage>();
      final repository = _NotificationsRepositoryFake()
        ..loadResult = (unreadOnly, _, _) =>
            unreadOnly ? unreadNotifications.future : allNotifications.future;
      final cubit = NotificationsCubit(repository);

      final allLoad = cubit.load(unreadOnly: false);
      final unreadLoad = cubit.load(unreadOnly: true);
      unreadNotifications.complete(
        NotificationPage([_notification('unread')], 1, 1),
      );
      await unreadLoad;
      allNotifications.complete(
        NotificationPage([_notification('stale')], 1, 1),
      );
      await allLoad;

      expect(cubit.state.unreadOnly, isTrue);
      expect(cubit.state.items.map((item) => item.id), ['unread']);
      await cubit.close();
    });

    test(
      'marks all read even when unread items may be on later pages',
      () async {
        final repository = _NotificationsRepositoryFake();
        final cubit = NotificationsCubit(repository);
        repository.pages.add(
          NotificationPage(
            List.generate(
              20,
              (index) => _notification('read-$index', isRead: true),
            ),
            1,
            24,
          ),
        );

        await cubit.load(unreadOnly: false);
        expect(cubit.state.hasMore, isTrue);

        await cubit.markAllRead();

        expect(repository.markAllReadCalls, 1);
        await cubit.close();
      },
    );

    test('keeps the active filter when loading another page', () async {
      final repository = _NotificationsRepositoryFake()
        ..pages.addAll([
          NotificationPage(
            List.generate(20, (i) => _notification('u-$i')),
            1,
            21,
          ),
          NotificationPage([_notification('u-20')], 2, 21),
        ]);
      final cubit = NotificationsCubit(repository);

      await cubit.load(unreadOnly: true);
      await cubit.loadMore();

      expect(repository.requests.map((request) => request.unreadOnly), [
        true,
        true,
      ]);
      expect(cubit.state.items, hasLength(21));
      expect(cubit.state.hasMore, isFalse);
      await cubit.close();
    });
  });
}

NotificationItem _notification(String id, {bool isRead = false}) =>
    NotificationItem(
      id: id,
      type: 'General',
      message: id,
      relatedId: null,
      isRead: isRead,
      createdAt: DateTime.utc(2026),
    );

class _LoadRequest {
  const _LoadRequest(this.unreadOnly, this.page, this.pageSize);

  final bool unreadOnly;
  final int page;
  final int pageSize;
}

class _NotificationsRepositoryFake implements NotificationsRepository {
  final pages = <NotificationPage>[];
  final requests = <_LoadRequest>[];
  Future<NotificationPage> Function(bool unreadOnly, int page, int pageSize)?
  loadResult;
  int markAllReadCalls = 0;

  @override
  Future<NotificationPage> load({
    required bool unreadOnly,
    required int page,
    required int pageSize,
  }) {
    requests.add(_LoadRequest(unreadOnly, page, pageSize));
    final result = loadResult;
    if (result != null) return result(unreadOnly, page, pageSize);
    return Future.value(pages.removeAt(0));
  }

  @override
  Future<void> markAllRead() async => markAllReadCalls++;

  @override
  Future<void> markRead(String id) async {}

  @override
  Future<WhatsAppShare> loadShare(String id) async =>
      const WhatsAppShare('', '', null);
}
