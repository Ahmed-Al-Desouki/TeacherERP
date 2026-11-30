import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/errors/failures.dart';
import '../../../core/utils/pagination.dart';
import '../../groups_students/domain/groups_students_models.dart';
import '../../groups_students/domain/groups_students_repository.dart';
import '../domain/enrollment_models.dart';
import '../domain/enrollment_repository.dart';
import 'enrollment_state.dart';

class EnrollmentCubit extends Cubit<EnrollmentState> {
  EnrollmentCubit(this._repository, this._groupsRepository)
    : super(const EnrollmentState());

  static const pageSize = 20;
  final EnrollmentRepository _repository;
  final GroupsStudentsRepository _groupsRepository;
  int _loadRequestId = 0;

  Future<void> loadMine({bool append = false}) => _load(
    view: EnrollmentView.student,
    append: append,
    request: (page) =>
        _repository.loadMine(PageRequest(page: page, pageSize: pageSize)),
  );

  Future<void> loadStaffRequests({
    EnrollmentRequestStatus? status,
    bool append = false,
  }) => _load(
    view: EnrollmentView.staff,
    status: status,
    append: append,
    request: (page) => _repository.loadStaffRequests(
      page: PageRequest(page: page, pageSize: pageSize),
      status: status,
    ),
  );

  Future<void> loadMore() {
    if (state.loadingMore || !state.hasMore) return Future.value();
    return state.view == EnrollmentView.student
        ? loadMine(append: true)
        : loadStaffRequests(status: state.statusFilter, append: true);
  }

  Future<void> _load({
    required EnrollmentView view,
    required Future<Object> Function(int page) request,
    EnrollmentRequestStatus? status,
    bool append = false,
  }) async {
    if (isClosed || (append && (state.loadingMore || !state.hasMore))) return;
    final requestId = ++_loadRequestId;
    final page = append ? state.page + 1 : 1;
    emit(
      state.copyWith(
        view: view,
        loadStatus: append || state.visibleRequests.isNotEmpty
            ? EnrollmentLoadStatus.success
            : EnrollmentLoadStatus.loading,
        loadingMore: append,
        statusFilter: status,
        clearStatusFilter: view == EnrollmentView.staff && status == null,
        clearLoadError: true,
      ),
    );
    try {
      final result = await request(page);
      if (isClosed || requestId != _loadRequestId) return;
      if (result is MyEnrollmentsResult) {
        final requests = append
            ? _appendStudent(state.studentRequests, result.requests.items)
            : result.requests.items;
        emit(
          state.copyWith(
            view: view,
            loadStatus: EnrollmentLoadStatus.success,
            enrollments: result.enrollments,
            studentRequests: List.unmodifiable(requests),
            page: result.requests.page,
            totalCount: result.requests.totalCount,
            hasMore: result.requests.hasMore,
            loadingMore: false,
            clearLoadError: true,
          ),
        );
      } else if (result is PageResult<StaffEnrollmentRequest>) {
        final requests = append
            ? _appendStaff(state.staffRequests, result.items)
            : result.items;
        emit(
          state.copyWith(
            view: view,
            loadStatus: EnrollmentLoadStatus.success,
            staffRequests: List.unmodifiable(requests),
            page: result.page,
            totalCount: result.totalCount ?? requests.length,
            hasMore: result.hasMore,
            loadingMore: false,
            clearLoadError: true,
          ),
        );
      } else {
        throw StateError('Unexpected enrollment page response.');
      }
    } catch (error) {
      if (isClosed || requestId != _loadRequestId) return;
      emit(
        state.copyWith(
          loadStatus: state.visibleRequests.isEmpty
              ? EnrollmentLoadStatus.failure
              : EnrollmentLoadStatus.success,
          loadingMore: false,
          loadError: _failure(error).errmessage,
        ),
      );
    }
  }

  Future<bool> requestGroup(String groupId) async {
    if (groupId.trim().isEmpty) return false;
    return _mutate(() => _repository.requestGroup(groupId.trim()));
  }

  Future<bool> requestGroupByCode(String code) async {
    final normalized = code.trim();
    if (normalized.isEmpty || normalized.length > 160) return false;
    return _mutate(() => _repository.requestGroupByCode(normalized));
  }

  Future<bool> cancelRequest(String requestId) =>
      _mutate(() => _repository.cancelRequest(requestId));

  Future<bool> approveRequest(String requestId) =>
      _mutate(() => _repository.approveRequest(requestId));

  Future<bool> rejectRequest(String requestId, {String? note}) =>
      _mutate(() => _repository.rejectRequest(requestId, note: note));

  Future<bool> moveStudent(String studentId, String targetGroupId) => _mutate(
    () => _repository.moveStudent(studentId, targetGroupId),
    refresh: false,
  );

  Future<List<GroupProfile>> loadCompatibleMoveTargets(
    String sourceGroupId,
  ) async {
    final source = await _groupsRepository.loadGroup(sourceGroupId);
    final sourceGrade = source.grade;
    if (sourceGrade == null) return const [];
    final groups = <GroupProfile>[];
    var page = 1;
    var hasMore = true;
    while (hasMore && !isClosed) {
      final result = await _groupsRepository.loadGroups(
        PageRequest(page: page, pageSize: 100),
      );
      if (result.page < page) {
        throw const FormatException('Groups pagination did not advance.');
      }
      groups.addAll(result.items);
      hasMore = result.hasMore && result.items.isNotEmpty;
      page = result.page + 1;
    }
    return List.unmodifiable(
      groups.where(
        (group) =>
            group.isActive &&
            group.id != source.id &&
            group.grade?.stage == sourceGrade.stage &&
            group.grade?.number == sourceGrade.number,
      ),
    );
  }

  Future<bool> _mutate(
    Future<Object?> Function() request, {
    bool refresh = true,
  }) async {
    if (isClosed || state.isActing) return false;
    emit(
      state.copyWith(
        isActing: true,
        actionSucceeded: false,
        clearActionError: true,
        clearBusyRequestId: true,
      ),
    );
    try {
      await request();
      if (isClosed) return false;
      emit(state.copyWith(isActing: false, actionSucceeded: true));
      if (refresh) {
        if (state.view == EnrollmentView.student) {
          await loadMine();
        } else {
          await loadStaffRequests(status: state.statusFilter);
        }
      }
      return true;
    } catch (error) {
      if (!isClosed) {
        emit(
          state.copyWith(
            isActing: false,
            actionError: _failure(error).errmessage,
          ),
        );
      }
      return false;
    }
  }

  List<StudentEnrollmentRequest> _appendStudent(
    List<StudentEnrollmentRequest> current,
    List<StudentEnrollmentRequest> next,
  ) {
    final ids = current.map((item) => item.id).toSet();
    return [...current, ...next.where((item) => ids.add(item.id))];
  }

  List<StaffEnrollmentRequest> _appendStaff(
    List<StaffEnrollmentRequest> current,
    List<StaffEnrollmentRequest> next,
  ) {
    final ids = current.map((item) => item.id).toSet();
    return [...current, ...next.where((item) => ids.add(item.id))];
  }

  Failure _failure(Object error) {
    if (error is DioException) return ServerFailure.fromDioException(error);
    if (error is Failure) return error;
    return ServerFailure.unexpected();
  }
}
