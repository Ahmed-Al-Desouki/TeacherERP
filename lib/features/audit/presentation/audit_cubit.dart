import 'package:flutter_bloc/flutter_bloc.dart';
import '../domain/audit_models.dart';
import '../domain/audit_repository.dart';

class AuditState {
  const AuditState({
    this.items = const [],
    this.targetUserId,
    this.page = 1,
    this.totalCount = 0,
    this.loading = true,
    this.loadingMore = false,
    this.error = false,
    this.loadMoreError = false,
  });
  final List<AuditEntry> items;
  final String? targetUserId;
  final int page, totalCount;
  final bool loading, loadingMore, error, loadMoreError;
  bool get hasMore => items.length < totalCount;

  AuditState copyWith({
    List<AuditEntry>? items,
    String? targetUserId,
    bool clearTarget = false,
    int? page,
    int? totalCount,
    bool? loading,
    bool? loadingMore,
    bool? error,
    bool? loadMoreError,
  }) => AuditState(
    items: items ?? this.items,
    targetUserId: clearTarget ? null : (targetUserId ?? this.targetUserId),
    page: page ?? this.page,
    totalCount: totalCount ?? this.totalCount,
    loading: loading ?? this.loading,
    loadingMore: loadingMore ?? this.loadingMore,
    error: error ?? this.error,
    loadMoreError: loadMoreError ?? this.loadMoreError,
  );
}

class AuditCubit extends Cubit<AuditState> {
  AuditCubit(this.repository) : super(const AuditState());
  final AuditRepository repository;
  static const _pageSize = 20;
  int _generation = 0;

  Future<void> load({String? targetUserId, bool clearTarget = false}) async {
    final generation = ++_generation;
    final filter = clearTarget ? null : (targetUserId ?? state.targetUserId);
    emit(
      state.copyWith(
        loading: true,
        loadingMore: false,
        error: false,
        loadMoreError: false,
        targetUserId: filter,
        clearTarget: clearTarget,
      ),
    );
    try {
      final result = await repository.load(
        targetUserId: filter,
        page: 1,
        pageSize: _pageSize,
      );
      if (isClosed || generation != _generation) return;
      emit(
        state.copyWith(
          items: result.items,
          page: result.page,
          totalCount: result.totalCount,
          loading: false,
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
    emit(state.copyWith(loadingMore: true, loadMoreError: false));
    try {
      final result = await repository.load(
        targetUserId: state.targetUserId,
        page: state.page + 1,
        pageSize: _pageSize,
      );
      if (isClosed || generation != _generation) return;
      emit(
        state.copyWith(
          items: [...state.items, ...result.items],
          page: result.page,
          totalCount: result.totalCount,
          loadingMore: false,
        ),
      );
    } catch (_) {
      if (isClosed || generation != _generation) return;
      emit(state.copyWith(loadingMore: false, loadMoreError: true));
    }
  }
}
