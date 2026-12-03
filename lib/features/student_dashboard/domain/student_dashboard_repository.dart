import 'student_dashboard_models.dart';

abstract interface class StudentDashboardRepository {
  Future<StudentDashboardData> load({
    required String studentId,
    bool offlineOnly = false,
  });
  Future<StudentTimelinePage> loadTimeline({
    required int page,
    required int pageSize,
  });
}
