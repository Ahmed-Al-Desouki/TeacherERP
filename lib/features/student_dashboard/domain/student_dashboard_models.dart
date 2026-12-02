class StudentCardData {
  const StudentCardData({
    required this.studentId,
    required this.fullName,
    required this.profileImageUrl,
    required this.qrCode,
  });

  final String studentId;
  final String fullName;
  final String? profileImageUrl;
  final String qrCode;
}

class StudentTodaySession {
  const StudentTodaySession({
    required this.sessionId,
    required this.groupName,
    required this.startTime,
    required this.endTime,
    required this.isCancelled,
  });

  final String sessionId;
  final String groupName;
  final DateTime startTime;
  final DateTime endTime;
  final bool isCancelled;
}

class StudentDashboardData {
  const StudentDashboardData({
    required this.card,
    required this.todaySessions,
    required this.todaySlots,
    required this.weeklySlots,
    required this.isOffline,
  });

  final StudentCardData card;
  final List<StudentTodaySession> todaySessions;
  final List<StudentWeeklySlot> todaySlots;
  final List<StudentWeeklySlot> weeklySlots;
  final bool isOffline;
}

class StudentWeeklySlot {
  const StudentWeeklySlot({
    required this.day,
    required this.groupName,
    required this.startTime,
    required this.durationMinutes,
  });

  final int day;
  final String groupName;
  final TimeOfDayValue startTime;
  final int durationMinutes;
}

class TimeOfDayValue {
  const TimeOfDayValue({required this.hour, required this.minute});
  final int hour;
  final int minute;
}

class StudentTimelineAttachment {
  const StudentTimelineAttachment({
    required this.kind,
    required this.url,
    required this.fileName,
    this.caption,
  });
  final String kind;
  final String url;
  final String fileName;
  final String? caption;
}

class StudentTimelineSessionItem {
  const StudentTimelineSessionItem({
    required this.sessionId,
    required this.groupName,
    required this.startTime,
    required this.endTime,
    required this.isCancelled,
    this.cancelReason,
    this.attendanceStatus,
    required this.attachments,
  });
  final String sessionId;
  final String groupName;
  final DateTime startTime;
  final DateTime endTime;
  final bool isCancelled;
  final String? cancelReason;
  final String? attendanceStatus;
  final List<StudentTimelineAttachment> attachments;
}

class StudentTimelinePage {
  const StudentTimelinePage({
    required this.items,
    required this.page,
    required this.pageSize,
    required this.totalCount,
  });
  final List<StudentTimelineSessionItem> items;
  final int page;
  final int pageSize;
  final int totalCount;
}
