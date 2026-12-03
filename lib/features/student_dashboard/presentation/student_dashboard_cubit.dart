import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/errors/failures.dart';
import '../../../core/networking/network_failure_utils.dart';
import '../domain/student_dashboard_models.dart';
import '../domain/student_dashboard_repository.dart';

class StudentDashboardState {
  const StudentDashboardState({
    this.data,
    this.loading = true,
    this.message,
    this.noMembership = false,
    this.offlineUnavailable = false,
  });

  final StudentDashboardData? data;
  final bool loading;
  final String? message;
  final bool noMembership;
  final bool offlineUnavailable;
}

class StudentDashboardCubit extends Cubit<StudentDashboardState> {
  StudentDashboardCubit(this._repository)
    : super(const StudentDashboardState());

  final StudentDashboardRepository _repository;

  void setNoMembership() =>
      emit(const StudentDashboardState(loading: false, noMembership: true));

  Future<void> load(String studentId, {bool offlineOnly = false}) async {
    emit(const StudentDashboardState());
    try {
      emit(
        StudentDashboardState(
          data: await _repository.load(
            studentId: studentId,
            offlineOnly: offlineOnly,
          ),
          loading: false,
        ),
      );
    } catch (error) {
      final failure = error is DioException
          ? ServerFailure.fromDioException(error)
          : null;
      emit(
        StudentDashboardState(
          loading: false,
          message: failure?.errmessage ?? 'load-failed',
          noMembership: failure?.errorCode == 'Teacher.NoMembership',
          offlineUnavailable: offlineOnly || isNetworkUnavailable(error),
        ),
      );
    }
  }
}
