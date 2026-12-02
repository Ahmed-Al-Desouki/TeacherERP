import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/errors/failures.dart';
import '../domain/student_dashboard_models.dart';
import '../domain/student_dashboard_repository.dart';

class StudentTimelineState {
  const StudentTimelineState({
    this.items = const [],
    this.loading = false,
    this.loadingMore = false,
    this.failed = false,
    this.noMembership = false,
    this.page = 0,
    this.totalCount = 0,
  });
  final List<StudentTimelineSessionItem> items;
  final bool loading;
  final bool loadingMore;
  final bool failed;
  final bool noMembership;
  final int page;
  final int totalCount;
  bool get hasMore => items.length < totalCount;
}

class StudentTimelineCubit extends Cubit<StudentTimelineState> {
  StudentTimelineCubit(this._repository) : super(const StudentTimelineState());
  final StudentDashboardRepository _repository;

  Future<void> load({bool nextPage = false}) async {
    if (state.loading || state.loadingMore || (nextPage && !state.hasMore))
      return;
    emit(
      StudentTimelineState(
        items: nextPage ? state.items : const [],
        loading: !nextPage,
        loadingMore: nextPage,
        page: state.page,
        totalCount: state.totalCount,
      ),
    );
    try {
      final result = await _repository.loadTimeline(
        page: nextPage ? state.page + 1 : 1,
        pageSize: 20,
      );
      emit(
        StudentTimelineState(
          items: [
            ...(nextPage ? state.items : const <StudentTimelineSessionItem>[]),
            ...result.items,
          ],
          loading: false,
          page: result.page,
          totalCount: result.totalCount,
        ),
      );
    } catch (error) {
      final failure = error is DioException
          ? ServerFailure.fromDioException(error)
          : null;
      emit(
        StudentTimelineState(
          items: state.items,
          loading: false,
          page: state.page,
          totalCount: state.totalCount,
          failed: true,
          noMembership: failure?.errorCode == 'Teacher.NoMembership',
        ),
      );
    }
  }
}
