import '../../../core/utils/pagination.dart';
import '../domain/enrollment_models.dart';
import '../domain/enrollment_repository.dart';
import 'enrollment_remote_data_source.dart';

class EnrollmentRepositoryImpl implements EnrollmentRepository {
  const EnrollmentRepositoryImpl(this._remote);

  final EnrollmentRemoteDataSource _remote;

  @override
  Future<MyEnrollmentsResult> loadMine(PageRequest page) =>
      _remote.loadMine(page);

  @override
  Future<PageResult<StaffEnrollmentRequest>> loadStaffRequests({
    required PageRequest page,
    EnrollmentRequestStatus? status,
  }) => _remote.loadStaffRequests(page: page, status: status);

  @override
  Future<StudentEnrollmentRequest> requestGroup(String groupId) =>
      _remote.requestGroup(groupId);

  @override
  Future<StudentEnrollmentRequest> requestGroupByCode(String code) =>
      _remote.requestGroupByCode(code);

  @override
  Future<void> cancelRequest(String requestId) =>
      _remote.cancelRequest(requestId);

  @override
  Future<void> approveRequest(String requestId) =>
      _remote.approveRequest(requestId);

  @override
  Future<void> rejectRequest(String requestId, {String? note}) =>
      _remote.rejectRequest(requestId, note: note);

  @override
  Future<void> moveStudent(String studentId, String targetGroupId) =>
      _remote.moveStudent(studentId, targetGroupId);
}
