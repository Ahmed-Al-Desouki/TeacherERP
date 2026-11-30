import '../../../core/networking/api_constants.dart';
import '../../../core/networking/api_service.dart';
import '../../../core/utils/pagination.dart';
import '../domain/center_models.dart';

class CentersRemoteDataSource {
  const CentersRemoteDataSource(this._api);

  final ApiService _api;

  Future<List<CenterProfile>> loadMine() async =>
      _readList(await _api.get(ApiConstants.myCenters), CenterProfile.fromJson);

  Future<CenterProfile> createCenter(CenterWriteRequest request) async =>
      CenterProfile.fromJson(
        centerRequireJsonMap(
          await _api.post(ApiConstants.centers, request.toJson()),
        ),
      );

  Future<CenterProfile> updateCenter(
    String centerId,
    CenterWriteRequest request,
  ) async => CenterProfile.fromJson(
    centerRequireJsonMap(
      await _api.put('${ApiConstants.centers}/$centerId', request.toJson()),
    ),
  );

  Future<PageResult<CenterJoinRequest>> loadMyJoinRequests(
    PageRequest page,
  ) async => _readPage(
    await _api.get(
      '${ApiConstants.centers}/join-requests/mine',
      queryParameters: page.toQueryParameters(),
    ),
    CenterJoinRequest.fromJson,
  );

  Future<PageResult<CenterJoinRequest>> loadReceivedJoinRequests(
    PageRequest page, {
    CenterJoinRequestStatus? status,
  }) async {
    final query = <String, Object?>{...page.toQueryParameters()};
    if (status != null) query['status'] = status.wireValue;
    return _readPage(
      await _api.get(
        '${ApiConstants.centers}/join-requests/received',
        queryParameters: query,
      ),
      CenterJoinRequest.fromJson,
    );
  }

  Future<PageResult<CenterDirectoryItem>> searchCenters(
    String term,
    PageRequest page,
  ) async {
    final query = <String, Object?>{
      'term': term.trim(),
      ...page.toQueryParameters(),
    };
    return _readPage(
      await _api.get(ApiConstants.directorySearch, queryParameters: query),
      CenterDirectoryItem.fromJson,
    );
  }

  Future<TeacherDirectoryProfile> loadTeacherProfile(
    String teacherId,
    PageRequest page, {
    String? gradeLevel,
  }) async {
    final query = <String, Object?>{...page.toQueryParameters()};
    final normalizedGrade = gradeLevel?.trim();
    if (normalizedGrade?.isNotEmpty == true) {
      query['gradeLevel'] = normalizedGrade;
    }
    return TeacherDirectoryProfile.fromJson(
      centerRequireJsonMap(
        await _api.get(
          '${ApiConstants.directoryTeachers}/$teacherId',
          queryParameters: query,
        ),
      ),
    );
  }

  Future<CenterJoinRequest> requestToJoin(String centerId) async =>
      CenterJoinRequest.fromJson(
        centerRequireJsonMap(
          await _api.post('${ApiConstants.centers}/$centerId/join-requests'),
        ),
      );

  Future<void> resendJoinRequest(String requestId) async {
    await _api.post('${ApiConstants.centers}/join-requests/$requestId/resend');
  }

  Future<void> cancelJoinRequest(String requestId) async {
    await _api.delete('${ApiConstants.centers}/join-requests/$requestId');
  }

  Future<void> approveJoinRequest(String requestId) async {
    await _api.post('${ApiConstants.centers}/join-requests/$requestId/approve');
  }

  Future<void> rejectJoinRequest(String requestId, {String? reason}) async {
    final trimmedReason = reason?.trim();
    await _api.post('${ApiConstants.centers}/join-requests/$requestId/reject', {
      'reason': trimmedReason?.isEmpty == true ? null : trimmedReason,
    });
  }

  Future<CenterInvitation> createInvitation(String centerId) async =>
      CenterInvitation.fromJson(
        centerRequireJsonMap(
          await _api.post('${ApiConstants.centers}/$centerId/invitations'),
        ),
      );

  Future<CenterProfile> acceptInvitation(String token) async =>
      CenterProfile.fromJson(
        centerRequireJsonMap(
          await _api.post('${ApiConstants.centers}/invitations/accept', {
            'token': token.trim(),
          }),
        ),
      );

  List<T> _readList<T>(Object? payload, T Function(CenterJsonMap) parse) {
    if (payload is! List<Object?>) {
      throw const FormatException('Expected a center response list.');
    }
    return payload
        .map((item) => parse(centerRequireJsonMap(item)))
        .toList(growable: false);
  }

  PageResult<T> _readPage<T>(
    Object? payload,
    T Function(CenterJsonMap) parse,
  ) => toPageResult(
    CenterPagedItems<T>.fromJson(centerRequireJsonMap(payload), parse),
  );
}
