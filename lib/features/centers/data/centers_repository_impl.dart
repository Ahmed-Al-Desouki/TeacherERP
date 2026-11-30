import '../../../core/utils/pagination.dart';
import '../domain/center_models.dart';
import '../domain/centers_repository.dart';
import 'centers_remote_data_source.dart';

class CentersRepositoryImpl implements CentersRepository {
  const CentersRepositoryImpl(this._remote);

  final CentersRemoteDataSource _remote;

  @override
  Future<List<CenterProfile>> loadMine() => _remote.loadMine();

  @override
  Future<CenterProfile> createCenter(CenterWriteRequest request) =>
      _remote.createCenter(request);

  @override
  Future<CenterProfile> updateCenter(
    String centerId,
    CenterWriteRequest request,
  ) => _remote.updateCenter(centerId, request);

  @override
  Future<PageResult<CenterJoinRequest>> loadMyJoinRequests(PageRequest page) =>
      _remote.loadMyJoinRequests(page);

  @override
  Future<PageResult<CenterJoinRequest>> loadReceivedJoinRequests(
    PageRequest page, {
    CenterJoinRequestStatus? status,
  }) => _remote.loadReceivedJoinRequests(page, status: status);

  @override
  Future<PageResult<CenterDirectoryItem>> searchCenters(
    String term,
    PageRequest page,
  ) => _remote.searchCenters(term, page);

  @override
  Future<TeacherDirectoryProfile> loadTeacherProfile(
    String teacherId,
    PageRequest page, {
    String? gradeLevel,
  }) => _remote.loadTeacherProfile(teacherId, page, gradeLevel: gradeLevel);

  @override
  Future<CenterJoinRequest> requestToJoin(String centerId) =>
      _remote.requestToJoin(centerId);

  @override
  Future<void> resendJoinRequest(String requestId) =>
      _remote.resendJoinRequest(requestId);

  @override
  Future<void> cancelJoinRequest(String requestId) =>
      _remote.cancelJoinRequest(requestId);

  @override
  Future<void> approveJoinRequest(String requestId) =>
      _remote.approveJoinRequest(requestId);

  @override
  Future<void> rejectJoinRequest(String requestId, {String? reason}) =>
      _remote.rejectJoinRequest(requestId, reason: reason);

  @override
  Future<CenterInvitation> createInvitation(String centerId) =>
      _remote.createInvitation(centerId);

  @override
  Future<CenterProfile> acceptInvitation(String token) =>
      _remote.acceptInvitation(token);
}
