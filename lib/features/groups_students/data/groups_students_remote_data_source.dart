import '../../../core/networking/api_constants.dart';
import '../../../core/networking/api_service.dart';
import '../../../core/utils/pagination.dart';
import '../domain/groups_students_models.dart';

class GroupsStudentsRemoteDataSource {
  const GroupsStudentsRemoteDataSource(this._api);

  final ApiService _api;

  Future<PageResult<GroupProfile>> loadGroups(PageRequest page) async => _page(
    await _api.get(
      ApiConstants.groups,
      queryParameters: page.toQueryParameters(),
    ),
    GroupProfile.fromJson,
  );

  Future<GroupProfile> loadGroup(String groupId) async => GroupProfile.fromJson(
    requireGroupStudentJson(await _api.get('${ApiConstants.groups}/$groupId')),
  );

  Future<GroupProfile> createGroup(
    GroupWriteRequest request, {
    bool confirmRoomConflicts = false,
  }) async => GroupProfile.fromJson(
    requireGroupStudentJson(
      await _api.post(
        ApiConstants.groups,
        request.toJson(confirmRoomConflicts: confirmRoomConflicts),
      ),
    ),
  );

  Future<GroupProfile> updateGroup(
    String groupId,
    GroupWriteRequest request, {
    required bool isActive,
    bool confirmRoomConflicts = false,
  }) async {
    final body = request.toJson(confirmRoomConflicts: confirmRoomConflicts)
      ..['isActive'] = isActive;
    return GroupProfile.fromJson(
      requireGroupStudentJson(
        await _api.put('${ApiConstants.groups}/$groupId', body),
      ),
    );
  }

  Future<GroupProfile> updateGroupSchedule(
    String groupId,
    List<GroupSlot> slots, {
    DateTime? effectiveFrom,
    bool confirmRoomConflicts = false,
  }) async => GroupProfile.fromJson(
    requireGroupStudentJson(
      await _api.put('${ApiConstants.groups}/$groupId/schedule', {
        'effectiveFrom': effectiveFrom == null
            ? null
            : _dateOnly(effectiveFrom),
        'slots': slots.map((slot) => slot.toRequestJson()).toList(),
        'confirmRoomConflicts': confirmRoomConflicts,
      }),
    ),
  );

  Future<GroupJoinCodes> loadJoinCodes(String groupId) async =>
      GroupJoinCodes.fromJson(
        requireGroupStudentJson(
          await _api.get('${ApiConstants.groups}/$groupId/join-codes'),
        ),
      );

  Future<GroupJoinCodes> updateJoinCodes(
    String groupId, {
    required bool staticEnabled,
    required bool dynamicEnabled,
    bool rotateStaticCode = false,
    bool rotateDynamicCode = false,
  }) async => GroupJoinCodes.fromJson(
    requireGroupStudentJson(
      await _api.put('${ApiConstants.groups}/$groupId/join-codes', {
        'staticEnabled': staticEnabled,
        'dynamicEnabled': dynamicEnabled,
        'rotateStaticCode': rotateStaticCode,
        'rotateDynamicCode': rotateDynamicCode,
      }),
    ),
  );

  Future<PageResult<StudentProfile>> loadStudents(
    PageRequest page, {
    StudentMembershipStatus? status,
    String? groupId,
  }) async {
    final query = <String, Object?>{...page.toQueryParameters()};
    if (status != null) query['status'] = status.wireValue;
    if (groupId != null && groupId.isNotEmpty) query['groupId'] = groupId;
    return _page(
      await _api.get(ApiConstants.students, queryParameters: query),
      StudentProfile.fromJson,
    );
  }

  Future<StudentDetails> loadStudentDetails(String studentId) async =>
      StudentDetails.fromJson(
        requireGroupStudentJson(
          await _api.get('${ApiConstants.students}/$studentId/details'),
        ),
      );

  Future<void> unsuspendStudent(String studentId, String reason) async {
    await _api.post('${ApiConstants.students}/$studentId/unsuspend', {
      'reason': reason.trim(),
    });
  }

  Future<void> blacklistStudent(String studentId, String reason) async {
    await _api.post('${ApiConstants.students}/$studentId/blacklist', {
      'reason': reason.trim(),
    });
  }

  Future<void> unblacklistStudent(String studentId, String reason) async {
    await _api.post('${ApiConstants.students}/$studentId/unblacklist', {
      'reason': reason.trim(),
    });
  }

  PageResult<T> _page<T>(Object? payload, T Function(GroupStudentJson) parse) =>
      GroupStudentPage<T>.fromJson(
        requireGroupStudentJson(payload),
        parse,
      ).toPageResult();

  String _dateOnly(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
}
