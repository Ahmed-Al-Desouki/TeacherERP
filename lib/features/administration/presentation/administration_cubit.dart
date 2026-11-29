import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/errors/failures.dart';
import '../domain/administration_models.dart';
import '../domain/administration_repository.dart';

class AdministrationState {
  const AdministrationState({
    this.requests = const [],
    this.teachers = const [],
    this.centers = const [],
    this.centerTeachers = const [],
    this.requestPage = 0,
    this.requestHasMore = true,
    this.isLoadingRequests = false,
    this.isLoadingMoreRequests = false,
    this.isSearchingDirectory = false,
    this.isLoadingMoreDirectory = false,
    this.directoryHasMore = false,
    this.directoryPage = 0,
    this.directoryTerm = '',
    this.selectedRequestStatus,
    this.busyAction,
    this.errorMessage,
    this.directoryError,
    this.directoryMode,
  });

  final List<AdminTeacherRequest> requests;
  final List<AdminTeacher> teachers;
  final List<AdminCenter> centers;
  final List<AdminCenterTeacher> centerTeachers;
  final int requestPage;
  final bool requestHasMore;
  final bool isLoadingRequests;
  final bool isLoadingMoreRequests;
  final bool isSearchingDirectory;
  final bool isLoadingMoreDirectory;
  final bool directoryHasMore;
  final int directoryPage;
  final String directoryTerm;
  final String? selectedRequestStatus;
  final String? busyAction;
  final String? errorMessage;
  final String? directoryError;
  final AdministrationDirectoryMode? directoryMode;

  AdministrationState copyWith({
    List<AdminTeacherRequest>? requests,
    List<AdminTeacher>? teachers,
    List<AdminCenter>? centers,
    List<AdminCenterTeacher>? centerTeachers,
    int? requestPage,
    bool? requestHasMore,
    bool? isLoadingRequests,
    bool? isLoadingMoreRequests,
    bool? isSearchingDirectory,
    bool? isLoadingMoreDirectory,
    bool? directoryHasMore,
    int? directoryPage,
    String? directoryTerm,
    String? selectedRequestStatus,
    bool clearSelectedRequestStatus = false,
    String? busyAction,
    bool clearBusyAction = false,
    String? errorMessage,
    bool clearError = false,
    String? directoryError,
    bool clearDirectoryError = false,
    AdministrationDirectoryMode? directoryMode,
    bool clearDirectoryMode = false,
  }) => AdministrationState(
    requests: requests ?? this.requests,
    teachers: teachers ?? this.teachers,
    centers: centers ?? this.centers,
    centerTeachers: centerTeachers ?? this.centerTeachers,
    requestPage: requestPage ?? this.requestPage,
    requestHasMore: requestHasMore ?? this.requestHasMore,
    isLoadingRequests: isLoadingRequests ?? this.isLoadingRequests,
    isLoadingMoreRequests: isLoadingMoreRequests ?? this.isLoadingMoreRequests,
    isSearchingDirectory: isSearchingDirectory ?? this.isSearchingDirectory,
    isLoadingMoreDirectory:
        isLoadingMoreDirectory ?? this.isLoadingMoreDirectory,
    directoryHasMore: directoryHasMore ?? this.directoryHasMore,
    directoryPage: directoryPage ?? this.directoryPage,
    directoryTerm: directoryTerm ?? this.directoryTerm,
    selectedRequestStatus: clearSelectedRequestStatus
        ? null
        : selectedRequestStatus ?? this.selectedRequestStatus,
    busyAction: clearBusyAction ? null : busyAction ?? this.busyAction,
    errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    directoryError: clearDirectoryError
        ? null
        : directoryError ?? this.directoryError,
    directoryMode: clearDirectoryMode
        ? null
        : directoryMode ?? this.directoryMode,
  );
}

class AdministrationCubit extends Cubit<AdministrationState> {
  AdministrationCubit(this._repository) : super(const AdministrationState());

  final AdministrationRepository _repository;
  static const _pageSize = 20;

  Future<void> loadTeacherRequests({String? status}) async {
    if (isClosed || state.isLoadingRequests || state.busyAction != null) return;
    emit(
      state.copyWith(
        isLoadingRequests: true,
        requests: const [],
        requestPage: 0,
        requestHasMore: true,
        selectedRequestStatus: status,
        clearSelectedRequestStatus: status == null,
        clearError: true,
      ),
    );
    try {
      final page = await _repository.loadTeacherRequests(
        page: 1,
        pageSize: _pageSize,
        status: status,
      );
      if (!isClosed) {
        emit(
          state.copyWith(
            requests: page.items,
            requestPage: page.page,
            requestHasMore: page.hasMore,
            isLoadingRequests: false,
          ),
        );
      }
    } catch (error) {
      if (!isClosed) {
        emit(
          state.copyWith(
            isLoadingRequests: false,
            errorMessage: _message(error),
          ),
        );
      }
    }
  }

  Future<void> loadMoreTeacherRequests() async {
    if (isClosed ||
        state.isLoadingRequests ||
        state.isLoadingMoreRequests ||
        !state.requestHasMore) {
      return;
    }
    emit(state.copyWith(isLoadingMoreRequests: true, clearError: true));
    try {
      final page = await _repository.loadTeacherRequests(
        page: state.requestPage + 1,
        pageSize: _pageSize,
        status: state.selectedRequestStatus,
      );
      if (!isClosed) {
        emit(
          state.copyWith(
            requests: [...state.requests, ...page.items],
            requestPage: page.page,
            requestHasMore: page.hasMore,
            isLoadingMoreRequests: false,
          ),
        );
      }
    } catch (error) {
      if (!isClosed) {
        emit(
          state.copyWith(
            isLoadingMoreRequests: false,
            errorMessage: _message(error),
          ),
        );
      }
    }
  }

  Future<void> loadTeachers(String? term, {bool append = false}) async {
    await _loadDirectoryPage(
      AdministrationDirectoryMode.teachers,
      term,
      append: append,
    );
  }

  Future<void> loadCenters(String? term, {bool append = false}) async {
    await _loadDirectoryPage(
      AdministrationDirectoryMode.centers,
      term,
      append: append,
    );
  }

  Future<void> loadCenterTeachers(String centerId) async {
    if (isClosed) return;
    emit(state.copyWith(isSearchingDirectory: true, clearDirectoryError: true));
    try {
      final teachers = await _repository.loadCenterTeachers(centerId);
      if (!isClosed) {
        emit(
          state.copyWith(centerTeachers: teachers, isSearchingDirectory: false),
        );
      }
    } catch (error) {
      if (!isClosed) {
        emit(
          state.copyWith(
            isSearchingDirectory: false,
            directoryError: _message(error),
          ),
        );
      }
    }
  }

  Future<void> _loadDirectoryPage(
    AdministrationDirectoryMode mode,
    String? term, {
    bool append = false,
  }) async {
    final cleanTerm = term?.trim();
    if (isClosed ||
        state.isSearchingDirectory ||
        (append && !state.directoryHasMore)) {
      return;
    }
    final pageNumber = append ? state.directoryPage + 1 : 1;
    emit(
      state.copyWith(
        isSearchingDirectory: !append,
        isLoadingMoreDirectory: append,
        directoryMode: mode,
        directoryTerm: cleanTerm ?? '',
        teachers: append ? state.teachers : const [],
        centers: append ? state.centers : const [],
        clearDirectoryError: true,
      ),
    );
    try {
      final result = mode == AdministrationDirectoryMode.teachers
          ? await _repository.loadTeachers(
              term: cleanTerm,
              page: pageNumber,
              pageSize: _pageSize,
            )
          : await _repository.loadCenters(
              term: cleanTerm,
              page: pageNumber,
              pageSize: _pageSize,
            );
      if (isClosed) return;
      emit(
        state.copyWith(
          teachers: mode == AdministrationDirectoryMode.teachers
              ? [
                  ...(append ? state.teachers : const <AdminTeacher>[]),
                  ...result.items.cast<AdminTeacher>(),
                ]
              : state.teachers,
          centers: mode == AdministrationDirectoryMode.centers
              ? [
                  ...(append ? state.centers : const <AdminCenter>[]),
                  ...result.items.cast<AdminCenter>(),
                ]
              : state.centers,
          directoryPage: result.page,
          directoryHasMore: result.hasMore,
          isSearchingDirectory: false,
          isLoadingMoreDirectory: false,
        ),
      );
    } catch (error) {
      if (!isClosed) {
        emit(
          state.copyWith(
            isSearchingDirectory: false,
            isLoadingMoreDirectory: false,
            directoryError: _message(error),
          ),
        );
      }
    }
  }

  Future<void> loadMoreDirectory() async {
    final mode = state.directoryMode;
    if (mode == null) return;
    await _loadDirectoryPage(mode, state.directoryTerm, append: true);
  }

  Future<AdminTeacher?> createTeacher({
    required String fullName,
    required String email,
    String? timeZoneId,
  }) async {
    final result = await _runAction<AdminTeacher>(
      'createTeacher',
      () => _repository.createTeacher(
        fullName: fullName,
        email: email,
        timeZoneId: timeZoneId,
      ),
    );
    return result;
  }

  Future<AdminCenter?> createCenter({
    required String name,
    required String ownerUserId,
    required String? address,
    required double latitude,
    required double longitude,
    required int geofenceRadiusMeters,
  }) => _runAction<AdminCenter>(
    'createCenter',
    () => _repository.createCenter(
      name: name,
      ownerUserId: ownerUserId,
      address: address,
      latitude: latitude,
      longitude: longitude,
      geofenceRadiusMeters: geofenceRadiusMeters,
    ),
  );

  Future<bool> linkTeacherToCenter({
    required String centerId,
    required String teacherUserId,
  }) async {
    final result = await _runAction<bool>('linkTeacher', () async {
      await _repository.linkTeacherToCenter(
        centerId: centerId,
        teacherUserId: teacherUserId,
      );
      return true;
    });
    return result ?? false;
  }

  Future<bool> approveTeacherRequest(String requestId) async {
    final teacher = await _runAction<AdminTeacher>(
      'approve:$requestId',
      () => _repository.approveTeacherRequest(requestId),
    );
    if (teacher == null) return false;
    await loadTeacherRequests(status: state.selectedRequestStatus);
    return true;
  }

  Future<bool> rejectTeacherRequest(String requestId, {String? reason}) async {
    final result = await _runAction<bool>('reject:$requestId', () async {
      await _repository.rejectTeacherRequest(requestId, reason: reason);
      return true;
    });
    if (result == null) return false;
    await loadTeacherRequests(status: state.selectedRequestStatus);
    return true;
  }

  Future<T?> _runAction<T>(
    String action,
    Future<T> Function() operation,
  ) async {
    if (isClosed || state.busyAction != null) return null;
    emit(state.copyWith(busyAction: action, clearError: true));
    try {
      final result = await operation();
      if (!isClosed) emit(state.copyWith(clearBusyAction: true));
      return result;
    } catch (error) {
      if (!isClosed) {
        emit(
          state.copyWith(clearBusyAction: true, errorMessage: _message(error)),
        );
      }
      return null;
    }
  }

  String _message(Object error) {
    if (error is DioException) {
      return ServerFailure.fromDioException(error).errmessage;
    }
    if (error is FormatException) return 'وصلت بيانات غير صالحة من الخادم.';
    return ServerFailure.unexpected().errmessage;
  }
}
