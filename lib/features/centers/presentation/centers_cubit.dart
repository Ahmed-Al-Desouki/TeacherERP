import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/errors/failures.dart';
import '../../../core/utils/pagination.dart';
import '../domain/center_models.dart';
import '../domain/centers_repository.dart';

enum CenterContentStatus { initial, loading, success, failure }

class CentersState {
  const CentersState({
    this.centersStatus = CenterContentStatus.initial,
    this.centers = const [],
    this.centersError,
    this.myRequestsStatus = CenterContentStatus.initial,
    this.myRequests = const [],
    this.myRequestsPage = 0,
    this.myRequestsHasMore = false,
    this.myRequestsError,
    this.receivedStatus = CenterContentStatus.initial,
    this.receivedRequests = const [],
    this.receivedPage = 0,
    this.receivedHasMore = false,
    this.receivedError,
    this.directoryStatus = CenterContentStatus.initial,
    this.directoryResults = const [],
    this.directoryPage = 0,
    this.directoryHasMore = false,
    this.directoryError,
    this.directoryTerm = '',
    this.teacherProfileStatus = CenterContentStatus.initial,
    this.teacherProfile,
    this.teacherProfilePage = 0,
    this.teacherProfileHasMore = false,
    this.teacherProfileGradeLevel,
    this.teacherProfileError,
    this.busyAction,
    this.errorMessage,
    this.invitation,
  });

  final CenterContentStatus centersStatus;
  final List<CenterProfile> centers;
  final String? centersError;
  final CenterContentStatus myRequestsStatus;
  final List<CenterJoinRequest> myRequests;
  final int myRequestsPage;
  final bool myRequestsHasMore;
  final String? myRequestsError;
  final CenterContentStatus receivedStatus;
  final List<CenterJoinRequest> receivedRequests;
  final int receivedPage;
  final bool receivedHasMore;
  final String? receivedError;
  final CenterContentStatus directoryStatus;
  final List<CenterDirectoryItem> directoryResults;
  final int directoryPage;
  final bool directoryHasMore;
  final String? directoryError;
  final String directoryTerm;
  final CenterContentStatus teacherProfileStatus;
  final TeacherDirectoryProfile? teacherProfile;
  final int teacherProfilePage;
  final bool teacherProfileHasMore;
  final String? teacherProfileGradeLevel;
  final String? teacherProfileError;
  final String? busyAction;
  final String? errorMessage;
  final CenterInvitation? invitation;

  CentersState copyWith({
    CenterContentStatus? centersStatus,
    List<CenterProfile>? centers,
    String? centersError,
    bool clearCentersError = false,
    CenterContentStatus? myRequestsStatus,
    List<CenterJoinRequest>? myRequests,
    int? myRequestsPage,
    bool? myRequestsHasMore,
    String? myRequestsError,
    bool clearMyRequestsError = false,
    CenterContentStatus? receivedStatus,
    List<CenterJoinRequest>? receivedRequests,
    int? receivedPage,
    bool? receivedHasMore,
    String? receivedError,
    bool clearReceivedError = false,
    CenterContentStatus? directoryStatus,
    List<CenterDirectoryItem>? directoryResults,
    int? directoryPage,
    bool? directoryHasMore,
    String? directoryError,
    bool clearDirectoryError = false,
    String? directoryTerm,
    CenterContentStatus? teacherProfileStatus,
    TeacherDirectoryProfile? teacherProfile,
    int? teacherProfilePage,
    bool? teacherProfileHasMore,
    String? teacherProfileGradeLevel,
    bool clearTeacherProfileGradeLevel = false,
    String? teacherProfileError,
    bool clearTeacherProfileError = false,
    String? busyAction,
    bool clearBusyAction = false,
    String? errorMessage,
    bool clearError = false,
    CenterInvitation? invitation,
    bool clearInvitation = false,
  }) => CentersState(
    centersStatus: centersStatus ?? this.centersStatus,
    centers: centers ?? this.centers,
    centersError: clearCentersError ? null : centersError ?? this.centersError,
    myRequestsStatus: myRequestsStatus ?? this.myRequestsStatus,
    myRequests: myRequests ?? this.myRequests,
    myRequestsPage: myRequestsPage ?? this.myRequestsPage,
    myRequestsHasMore: myRequestsHasMore ?? this.myRequestsHasMore,
    myRequestsError: clearMyRequestsError
        ? null
        : myRequestsError ?? this.myRequestsError,
    receivedStatus: receivedStatus ?? this.receivedStatus,
    receivedRequests: receivedRequests ?? this.receivedRequests,
    receivedPage: receivedPage ?? this.receivedPage,
    receivedHasMore: receivedHasMore ?? this.receivedHasMore,
    receivedError: clearReceivedError
        ? null
        : receivedError ?? this.receivedError,
    directoryStatus: directoryStatus ?? this.directoryStatus,
    directoryResults: directoryResults ?? this.directoryResults,
    directoryPage: directoryPage ?? this.directoryPage,
    directoryHasMore: directoryHasMore ?? this.directoryHasMore,
    directoryError: clearDirectoryError
        ? null
        : directoryError ?? this.directoryError,
    directoryTerm: directoryTerm ?? this.directoryTerm,
    teacherProfileStatus: teacherProfileStatus ?? this.teacherProfileStatus,
    teacherProfile: teacherProfile ?? this.teacherProfile,
    teacherProfilePage: teacherProfilePage ?? this.teacherProfilePage,
    teacherProfileHasMore: teacherProfileHasMore ?? this.teacherProfileHasMore,
    teacherProfileGradeLevel: clearTeacherProfileGradeLevel
        ? null
        : teacherProfileGradeLevel ?? this.teacherProfileGradeLevel,
    teacherProfileError: clearTeacherProfileError
        ? null
        : teacherProfileError ?? this.teacherProfileError,
    busyAction: clearBusyAction ? null : busyAction ?? this.busyAction,
    errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    invitation: clearInvitation ? null : invitation ?? this.invitation,
  );
}

class CentersCubit extends Cubit<CentersState> {
  CentersCubit(this._repository) : super(const CentersState());

  static const _pageSize = 20;
  final CentersRepository _repository;
  int _directorySequence = 0;
  int _teacherProfileSequence = 0;

  Future<void> loadCenters() async {
    if (state.centersStatus == CenterContentStatus.loading || isClosed) return;
    emit(
      state.copyWith(
        centersStatus: CenterContentStatus.loading,
        clearCentersError: true,
      ),
    );
    try {
      final centers = await _repository.loadMine();
      if (!isClosed) {
        emit(
          state.copyWith(
            centersStatus: CenterContentStatus.success,
            centers: centers,
            clearCentersError: true,
          ),
        );
      }
    } catch (error) {
      if (!isClosed) {
        emit(
          state.copyWith(
            centersStatus: CenterContentStatus.failure,
            centersError: _message(error),
          ),
        );
      }
    }
  }

  Future<void> loadMyRequests({bool append = false}) async {
    if (state.myRequestsStatus == CenterContentStatus.loading || isClosed) {
      return;
    }
    final page = append ? state.myRequestsPage + 1 : 1;
    emit(
      state.copyWith(
        myRequestsStatus: CenterContentStatus.loading,
        clearMyRequestsError: true,
      ),
    );
    try {
      final result = await _repository.loadMyJoinRequests(
        PageRequest(page: page, pageSize: _pageSize),
      );
      if (!isClosed) {
        emit(
          state.copyWith(
            myRequestsStatus: CenterContentStatus.success,
            myRequests: append
                ? [...state.myRequests, ...result.items]
                : result.items,
            myRequestsPage: result.page,
            myRequestsHasMore: result.hasMore,
            clearMyRequestsError: true,
          ),
        );
      }
    } catch (error) {
      if (!isClosed) {
        emit(
          state.copyWith(
            myRequestsStatus: CenterContentStatus.failure,
            myRequestsError: _message(error),
          ),
        );
      }
    }
  }

  Future<void> loadReceivedRequests({bool append = false}) async {
    if (state.receivedStatus == CenterContentStatus.loading || isClosed) return;
    final page = append ? state.receivedPage + 1 : 1;
    emit(
      state.copyWith(
        receivedStatus: CenterContentStatus.loading,
        clearReceivedError: true,
      ),
    );
    try {
      final result = await _repository.loadReceivedJoinRequests(
        PageRequest(page: page, pageSize: _pageSize),
      );
      if (!isClosed) {
        emit(
          state.copyWith(
            receivedStatus: CenterContentStatus.success,
            receivedRequests: append
                ? [...state.receivedRequests, ...result.items]
                : result.items,
            receivedPage: result.page,
            receivedHasMore: result.hasMore,
            clearReceivedError: true,
          ),
        );
      }
    } catch (error) {
      if (!isClosed) {
        emit(
          state.copyWith(
            receivedStatus: CenterContentStatus.failure,
            receivedError: _message(error),
          ),
        );
      }
    }
  }

  Future<void> searchCenters(String term, {bool append = false}) async {
    final normalized = term.trim();
    final sequence = ++_directorySequence;
    if (normalized.length < 2 || normalized.length > 50 || isClosed) {
      emit(
        state.copyWith(
          directoryStatus: CenterContentStatus.initial,
          directoryResults: const [],
          directoryPage: 0,
          directoryHasMore: false,
          directoryTerm: normalized,
          clearDirectoryError: true,
        ),
      );
      return;
    }
    final page = append ? state.directoryPage + 1 : 1;
    emit(
      state.copyWith(
        directoryStatus: CenterContentStatus.loading,
        directoryTerm: normalized,
        clearDirectoryError: true,
      ),
    );
    try {
      final result = await _repository.searchCenters(
        normalized,
        PageRequest(page: page, pageSize: _pageSize),
      );
      if (isClosed || sequence != _directorySequence) return;
      emit(
        state.copyWith(
          directoryStatus: CenterContentStatus.success,
          directoryResults: append
              ? [...state.directoryResults, ...result.items]
              : result.items,
          directoryPage: result.page,
          directoryHasMore: result.hasMore,
          clearDirectoryError: true,
        ),
      );
    } catch (error) {
      if (!isClosed && sequence == _directorySequence) {
        emit(
          state.copyWith(
            directoryStatus: CenterContentStatus.failure,
            directoryError: _message(error),
          ),
        );
      }
    }
  }

  Future<void> loadTeacherProfile(
    String teacherId, {
    String? gradeLevel,
    bool append = false,
  }) async {
    final normalizedGrade = gradeLevel?.trim();
    final filter = normalizedGrade?.isEmpty == true ? null : normalizedGrade;
    if (filter != null && filter.length > 50) return;
    if (isClosed) return;
    final sequence = ++_teacherProfileSequence;
    final page = append ? state.teacherProfilePage + 1 : 1;
    final filterChanged = filter != state.teacherProfileGradeLevel;
    final currentProfile = state.teacherProfile;
    final profileForLoading = !append && filterChanged && currentProfile != null
        ? TeacherDirectoryProfile(
            teacherId: currentProfile.teacherId,
            name: currentProfile.name,
            profileImageUrl: currentProfile.profileImageUrl,
            subject: currentProfile.subject,
            timeZoneId: currentProfile.timeZoneId,
            centers: currentProfile.centers,
            groups: const PageResult(items: [], page: 0, hasMore: false),
          )
        : currentProfile;
    emit(
      state.copyWith(
        teacherProfileStatus: CenterContentStatus.loading,
        teacherProfile: profileForLoading,
        teacherProfilePage: filterChanged ? 0 : state.teacherProfilePage,
        teacherProfileHasMore: filterChanged
            ? false
            : state.teacherProfileHasMore,
        teacherProfileGradeLevel: filter,
        clearTeacherProfileGradeLevel: filter == null,
        clearTeacherProfileError: true,
      ),
    );
    try {
      final result = await _repository.loadTeacherProfile(
        teacherId,
        PageRequest(page: page, pageSize: _pageSize),
        gradeLevel: filter,
      );
      if (isClosed || sequence != _teacherProfileSequence) return;
      final oldGroups = append ? state.teacherProfile?.groups.items ?? [] : [];
      final profile = TeacherDirectoryProfile(
        teacherId: result.teacherId,
        name: result.name,
        profileImageUrl: result.profileImageUrl,
        subject: result.subject,
        timeZoneId: result.timeZoneId,
        centers: result.centers,
        groups: PageResult(
          items: [...oldGroups, ...result.groups.items],
          page: result.groups.page,
          hasMore: result.groups.hasMore,
          totalCount: result.groups.totalCount,
        ),
      );
      emit(
        state.copyWith(
          teacherProfileStatus: CenterContentStatus.success,
          teacherProfile: profile,
          teacherProfilePage: result.groups.page,
          teacherProfileHasMore: result.groups.hasMore,
          clearTeacherProfileError: true,
        ),
      );
    } catch (error) {
      if (!isClosed && sequence == _teacherProfileSequence) {
        emit(
          state.copyWith(
            teacherProfileStatus: CenterContentStatus.failure,
            teacherProfileError: _message(error),
          ),
        );
      }
    }
  }

  Future<void> createCenter(CenterWriteRequest request) =>
      _runAction('createCenter', () async {
        final created = await _repository.createCenter(request);
        emit(
          state.copyWith(
            centersStatus: CenterContentStatus.success,
            centers: [created, ...state.centers],
          ),
        );
      });

  Future<void> updateCenter(String centerId, CenterWriteRequest request) =>
      _runAction('updateCenter', () async {
        final updated = await _repository.updateCenter(centerId, request);
        emit(
          state.copyWith(
            centers: [
              for (final center in state.centers)
                if (center.id == updated.id) updated else center,
            ],
          ),
        );
      });

  Future<void> requestToJoin(String centerId) =>
      _runAction('requestToJoin', () async {
        await _repository.requestToJoin(centerId);
        await _reloadMyRequests();
      });

  Future<void> resendJoinRequest(String requestId) =>
      _runAction('resendJoinRequest', () async {
        await _repository.resendJoinRequest(requestId);
        await _reloadMyRequests();
      });

  Future<void> cancelJoinRequest(String requestId) =>
      _runAction('cancelJoinRequest', () async {
        await _repository.cancelJoinRequest(requestId);
        await _reloadMyRequests();
      });

  Future<void> approveJoinRequest(String requestId) =>
      _runAction('approveJoinRequest', () async {
        await _repository.approveJoinRequest(requestId);
        await _reloadReceivedRequests();
      });

  Future<void> rejectJoinRequest(String requestId, {String? reason}) =>
      _runAction('rejectJoinRequest', () async {
        await _repository.rejectJoinRequest(requestId, reason: reason);
        await _reloadReceivedRequests();
      });

  Future<void> createInvitation(String centerId) =>
      _runAction('createInvitation', () async {
        final invitation = await _repository.createInvitation(centerId);
        emit(state.copyWith(invitation: invitation));
      });

  Future<void> acceptInvitation(String token) =>
      _runAction('acceptInvitation', () async {
        final center = await _repository.acceptInvitation(token);
        emit(
          state.copyWith(
            centersStatus: CenterContentStatus.success,
            centers: [center, ...state.centers],
          ),
        );
      });

  void clearInvitation() => emit(state.copyWith(clearInvitation: true));

  Future<void> _reloadMyRequests() async {
    final result = await _repository.loadMyJoinRequests(
      PageRequest(page: 1, pageSize: _pageSize),
    );
    emit(
      state.copyWith(
        myRequestsStatus: CenterContentStatus.success,
        myRequests: result.items,
        myRequestsPage: result.page,
        myRequestsHasMore: result.hasMore,
        clearMyRequestsError: true,
      ),
    );
  }

  Future<void> _reloadReceivedRequests() async {
    final result = await _repository.loadReceivedJoinRequests(
      PageRequest(page: 1, pageSize: _pageSize),
    );
    emit(
      state.copyWith(
        receivedStatus: CenterContentStatus.success,
        receivedRequests: result.items,
        receivedPage: result.page,
        receivedHasMore: result.hasMore,
        clearReceivedError: true,
      ),
    );
  }

  Future<void> _runAction(
    String action,
    Future<void> Function() operation,
  ) async {
    if (state.busyAction != null || isClosed) return;
    emit(state.copyWith(busyAction: action, clearError: true));
    try {
      await operation();
      if (!isClosed) {
        emit(
          state.copyWith(
            busyAction: null,
            clearError: true,
            clearBusyAction: true,
          ),
        );
      }
    } catch (error) {
      if (!isClosed) {
        emit(
          state.copyWith(clearBusyAction: true, errorMessage: _message(error)),
        );
      }
    }
  }

  String _message(Object error) {
    if (error is DioException) {
      return ServerFailure.fromDioException(error).errmessage;
    }
    return ServerFailure.unexpected().errmessage;
  }
}
