import 'student_dashboard_models.dart';

abstract interface class StudentDashboardRepository {
  Future<StudentDashboardData> load({required String studentId});
  Future<StudentTimelinePage> loadTimeline({
    required int page,
    required int pageSize,
  });
}
