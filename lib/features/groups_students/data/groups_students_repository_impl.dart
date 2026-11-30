import '../../../core/utils/pagination.dart';
import '../domain/groups_students_models.dart';
import '../domain/groups_students_repository.dart';
import 'groups_students_remote_data_source.dart';

class GroupsStudentsRepositoryImpl implements GroupsStudentsRepository {
  const GroupsStudentsRepositoryImpl(this._remote);

  final GroupsStudentsRemoteDataSource _remote;

  @override
  Future<PageResult<GroupProfile>> loadGroups(PageRequest page) =>
      _remote.loadGroups(page);

  @override
  Future<GroupProfile> loadGroup(String groupId) => _remote.loadGroup(groupId);

  @override
  Future<GroupProfile> createGroup(
    GroupWriteRequest request, {
    bool confirmRoomConflicts = false,
  }) =>
      _remote.createGroup(request, confirmRoomConflicts: confirmRoomConflicts);

  @override
  Future<GroupProfile> updateGroup(
    String groupId,
    GroupWriteRequest request, {
    required bool isActive,
    bool confirmRoomConflicts = false,
  }) => _remote.updateGroup(
    groupId,
    request,
    isActive: isActive,
    confirmRoomConflicts: confirmRoomConflicts,
  );

  @override
  Future<GroupProfile> updateGroupSchedule(
    String groupId,
    List<GroupSlot> slots, {
    DateTime? effectiveFrom,
    bool confirmRoomConflicts = false,
  }) => _remote.updateGroupSchedule(
    groupId,
    slots,
    effectiveFrom: effectiveFrom,
    confirmRoomConflicts: confirmRoomConflicts,
  );

  @override
  Future<GroupJoinCodes> loadJoinCodes(String groupId) =>
      _remote.loadJoinCodes(groupId);

  @override
  Future<GroupJoinCodes> updateJoinCodes(
    String groupId, {
    required bool staticEnabled,
    required bool dynamicEnabled,
    bool rotateStaticCode = false,
    bool rotateDynamicCode = false,
  }) => _remote.updateJoinCodes(
    groupId,
    staticEnabled: staticEnabled,
    dynamicEnabled: dynamicEnabled,
    rotateStaticCode: rotateStaticCode,
    rotateDynamicCode: rotateDynamicCode,
  );

  @override
  Future<PageResult<StudentProfile>> loadStudents(
    PageRequest page, {
    StudentMembershipStatus? status,
    String? groupId,
  }) => _remote.loadStudents(page, status: status, groupId: groupId);

  @override
  Future<StudentDetails> loadStudentDetails(String studentId) =>
      _remote.loadStudentDetails(studentId);

  @override
  Future<void> unsuspendStudent(String studentId, String reason) =>
      _remote.unsuspendStudent(studentId, reason);

  @override
  Future<void> blacklistStudent(String studentId, String reason) =>
      _remote.blacklistStudent(studentId, reason);

  @override
  Future<void> unblacklistStudent(String studentId, String reason) =>
      _remote.unblacklistStudent(studentId, reason);
}
