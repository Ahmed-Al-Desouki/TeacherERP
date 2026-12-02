import 'package:flutter_bloc/flutter_bloc.dart';
import '../domain/notification_models.dart';
import '../domain/notifications_repository.dart';

class NotificationsState {
  const NotificationsState({
    this.items = const [],
    this.loading = true,
    this.loadingMore = false,
    this.unreadOnly = false,
    this.page = 1,
    this.hasMore = true,
    this.error = false,
    this.busyIds = const {},
  });
  final List<NotificationItem> items;
  final bool loading, loadingMore, unreadOnly, hasMore, error;
  final int page;
  final Set<String> busyIds;
  NotificationsState copyWith({
    List<NotificationItem>? items,
    bool? loading,
    bool? loadingMore,
    bool? unreadOnly,
    int? page,
    bool? hasMore,
    bool? error,
    Set<String>? busyIds,
  }) => NotificationsState(
    items: items ?? this.items,
    loading: loading ?? this.loading,
    loadingMore: loadingMore ?? this.loadingMore,
    unreadOnly: unreadOnly ?? this.unreadOnly,
    page: page ?? this.page,
    hasMore: hasMore ?? this.hasMore,
    error: error ?? this.error,
    busyIds: busyIds ?? this.busyIds,
  );
}

class NotificationsCubit extends Cubit<NotificationsState> {
  NotificationsCubit(this.repository) : super(const NotificationsState());
  final NotificationsRepository repository;
  static const _pageSize = 20;
  int _generation = 0;

  Future<void> load({bool? unreadOnly}) async {
    final generation = ++_generation;
    final filter = unreadOnly ?? state.unreadOnly;
    emit(
      state.copyWith(
        loading: true,
        loadingMore: false,
        error: false,
        unreadOnly: filter,
      ),
    );
    try {
      final page = await repository.load(
        unreadOnly: filter,
        page: 1,
        pageSize: _pageSize,
      );
      if (isClosed || generation != _generation) return;
      emit(
        state.copyWith(
          items: page.items,
          page: page.page,
          loading: false,
          hasMore: page.hasMore,
          error: false,
        ),
      );
    } catch (_) {
      if (isClosed || generation != _generation) return;
      emit(state.copyWith(loading: false, error: true));
    }
  }

  Future<void> loadMore() async {
    if (state.loading || state.loadingMore || !state.hasMore) return;
    final generation = _generation;
    emit(state.copyWith(loadingMore: true));
    try {
      final page = await repository.load(
        unreadOnly: state.unreadOnly,
        page: state.page + 1,
        pageSize: _pageSize,
      );
      if (isClosed || generation != _generation) return;
      emit(
        state.copyWith(
          items: [...state.items, ...page.items],
          page: page.page,
          loadingMore: false,
          hasMore: state.items.length + page.items.length < page.totalCount,
        ),
      );
    } catch (_) {
      if (isClosed || generation != _generation) return;
      emit(state.copyWith(loadingMore: false));
      rethrow;
    }
  }

  Future<void> markRead(NotificationItem item) async {
    if (item.isRead || state.busyIds.contains(item.id)) return;
    emit(state.copyWith(busyIds: {...state.busyIds, item.id}));
    try {
      await repository.markRead(item.id);
      final updated = state.items
          .map(
            (entry) =>
                entry.id == item.id ? entry.copyWith(isRead: true) : entry,
          )
          .toList(growable: false);
      emit(
        state.copyWith(
          items: state.unreadOnly
              ? updated.where((entry) => !entry.isRead).toList(growable: false)
              : updated,
          busyIds: {...state.busyIds}..remove(item.id),
        ),
      );
    } catch (_) {
      emit(state.copyWith(busyIds: {...state.busyIds}..remove(item.id)));
      rethrow;
    }
  }

  Future<void> markAllRead() async {
    if (state.unreadOnly && state.items.isEmpty) return;
    try {
      await repository.markAllRead();
      emit(
        state.copyWith(
          items: state.unreadOnly
              ? const []
              : state.items
                    .map((item) => item.copyWith(isRead: true))
                    .toList(growable: false),
          hasMore: state.unreadOnly ? false : state.hasMore,
        ),
      );
    } catch (_) {
      rethrow;
    }
  }

  Future<WhatsAppShare> loadShare(String id) => repository.loadShare(id);
}
