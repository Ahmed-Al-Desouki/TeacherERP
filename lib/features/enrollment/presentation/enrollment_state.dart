import '../domain/enrollment_models.dart';

enum EnrollmentLoadStatus { initial, loading, success, failure }

enum EnrollmentView { student, staff }

class EnrollmentState {
  const EnrollmentState({
    this.view = EnrollmentView.student,
    this.loadStatus = EnrollmentLoadStatus.initial,
    this.loadError,
    this.enrollments = const [],
    this.studentRequests = const [],
    this.staffRequests = const [],
    this.page = 0,
    this.totalCount = 0,
    this.hasMore = false,
    this.loadingMore = false,
    this.statusFilter,
    this.isActing = false,
    this.busyRequestId,
    this.actionError,
    this.actionSucceeded = false,
  });

  final EnrollmentView view;
  final EnrollmentLoadStatus loadStatus;
  final String? loadError;
  final List<StudentEnrollment> enrollments;
  final List<StudentEnrollmentRequest> studentRequests;
  final List<StaffEnrollmentRequest> staffRequests;
  final int page;
  final int totalCount;
  final bool hasMore;
  final bool loadingMore;
  final EnrollmentRequestStatus? statusFilter;
  final bool isActing;
  final String? busyRequestId;
  final String? actionError;
  final bool actionSucceeded;

  List<Object> get visibleRequests =>
      view == EnrollmentView.student ? studentRequests : staffRequests;

  EnrollmentState copyWith({
    EnrollmentView? view,
    EnrollmentLoadStatus? loadStatus,
    String? loadError,
    bool clearLoadError = false,
    List<StudentEnrollment>? enrollments,
    List<StudentEnrollmentRequest>? studentRequests,
    List<StaffEnrollmentRequest>? staffRequests,
    int? page,
    int? totalCount,
    bool? hasMore,
    bool? loadingMore,
    EnrollmentRequestStatus? statusFilter,
    bool clearStatusFilter = false,
    bool? isActing,
    String? busyRequestId,
    bool clearBusyRequestId = false,
    String? actionError,
    bool clearActionError = false,
    bool? actionSucceeded,
  }) => EnrollmentState(
    view: view ?? this.view,
    loadStatus: loadStatus ?? this.loadStatus,
    loadError: clearLoadError ? null : loadError ?? this.loadError,
    enrollments: enrollments ?? this.enrollments,
    studentRequests: studentRequests ?? this.studentRequests,
    staffRequests: staffRequests ?? this.staffRequests,
    page: page ?? this.page,
    totalCount: totalCount ?? this.totalCount,
    hasMore: hasMore ?? this.hasMore,
    loadingMore: loadingMore ?? this.loadingMore,
    statusFilter: clearStatusFilter ? null : statusFilter ?? this.statusFilter,
    isActing: isActing ?? this.isActing,
    busyRequestId: clearBusyRequestId
        ? null
        : busyRequestId ?? this.busyRequestId,
    actionError: clearActionError ? null : actionError ?? this.actionError,
    actionSucceeded: actionSucceeded ?? this.actionSucceeded,
  );
}
