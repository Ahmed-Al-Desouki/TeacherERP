import '../domain/student_dashboard_models.dart';
import '../domain/student_dashboard_repository.dart';
import 'student_dashboard_remote_data_source.dart';

class StudentDashboardRepositoryImpl implements StudentDashboardRepository {
  StudentDashboardRepositoryImpl(this._remoteDataSource);

  final StudentDashboardRemoteDataSource _remoteDataSource;

  @override
  Future<StudentDashboardData> load({
    required String studentId,
    bool offlineOnly = false,
  }) => _remoteDataSource.load(studentId: studentId, offlineOnly: offlineOnly);

  @override
  Future<StudentTimelinePage> loadTimeline({
    required int page,
    required int pageSize,
  }) => _remoteDataSource.loadTimeline(page: page, pageSize: pageSize);
}
