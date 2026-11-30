import '../../../core/utils/pagination.dart';
import 'groups_students_models.dart';

abstract interface class GroupsStudentsRepository {
  Future<PageResult<GroupProfile>> loadGroups(PageRequest page);
  Future<GroupProfile> loadGroup(String groupId);
  Future<GroupProfile> createGroup(
    GroupWriteRequest request, {
    bool confirmRoomConflicts = false,
  });
  Future<GroupProfile> updateGroup(
    String groupId,
    GroupWriteRequest request, {
    required bool isActive,
    bool confirmRoomConflicts = false,
  });
  Future<GroupProfile> updateGroupSchedule(
    String groupId,
    List<GroupSlot> slots, {
    DateTime? effectiveFrom,
    bool confirmRoomConflicts = false,
  });
  Future<GroupJoinCodes> loadJoinCodes(String groupId);
  Future<GroupJoinCodes> updateJoinCodes(
    String groupId, {
    required bool staticEnabled,
    required bool dynamicEnabled,
    bool rotateStaticCode = false,
    bool rotateDynamicCode = false,
  });
  Future<PageResult<StudentProfile>> loadStudents(
    PageRequest page, {
    StudentMembershipStatus? status,
    String? groupId,
  });
  Future<StudentDetails> loadStudentDetails(String studentId);
  Future<void> unsuspendStudent(String studentId, String reason);
  Future<void> blacklistStudent(String studentId, String reason);
  Future<void> unblacklistStudent(String studentId, String reason);
}
