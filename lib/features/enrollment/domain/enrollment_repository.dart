import '../../../core/utils/pagination.dart';
import 'enrollment_models.dart';

abstract interface class EnrollmentRepository {
  Future<MyEnrollmentsResult> loadMine(PageRequest page);

  Future<PageResult<StaffEnrollmentRequest>> loadStaffRequests({
    required PageRequest page,
    EnrollmentRequestStatus? status,
  });

  Future<StudentEnrollmentRequest> requestGroup(String groupId);

  Future<StudentEnrollmentRequest> requestGroupByCode(String code);

  Future<void> cancelRequest(String requestId);

  Future<void> approveRequest(String requestId);

  Future<void> rejectRequest(String requestId, {String? note});

  Future<void> moveStudent(String studentId, String targetGroupId);
}
