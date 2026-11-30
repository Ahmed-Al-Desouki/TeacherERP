import '../../../core/utils/pagination.dart';
import 'center_models.dart';

abstract interface class CentersRepository {
  Future<List<CenterProfile>> loadMine();

  Future<CenterProfile> createCenter(CenterWriteRequest request);

  Future<CenterProfile> updateCenter(
    String centerId,
    CenterWriteRequest request,
  );

  Future<PageResult<CenterJoinRequest>> loadMyJoinRequests(PageRequest page);

  Future<PageResult<CenterJoinRequest>> loadReceivedJoinRequests(
    PageRequest page, {
    CenterJoinRequestStatus? status,
  });

  Future<PageResult<CenterDirectoryItem>> searchCenters(
    String term,
    PageRequest page,
  );

  Future<TeacherDirectoryProfile> loadTeacherProfile(
    String teacherId,
    PageRequest page, {
    String? gradeLevel,
  });

  Future<CenterJoinRequest> requestToJoin(String centerId);

  Future<void> resendJoinRequest(String requestId);

  Future<void> cancelJoinRequest(String requestId);

  Future<void> approveJoinRequest(String requestId);

  Future<void> rejectJoinRequest(String requestId, {String? reason});

  Future<CenterInvitation> createInvitation(String centerId);

  Future<CenterProfile> acceptInvitation(String token);
}
