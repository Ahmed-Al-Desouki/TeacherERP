import 'dart:convert';

class AttendanceQrPayload {
  const AttendanceQrPayload({required this.teacherId, required this.code});

  final String teacherId;
  final String code;

  String toQrValue() => jsonEncode({'teacherId': teacherId, 'code': code});

  static AttendanceQrPayload? tryParse(String rawValue) {
    try {
      final decoded = jsonDecode(rawValue);
      if (decoded is! Map<String, dynamic>) return null;
      final teacherId = decoded['teacherId'];
      final code = decoded['code'];
      if (teacherId is! String ||
          !RegExp(
            r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$',
          ).hasMatch(teacherId) ||
          code is! String ||
          code.trim().isEmpty ||
          code.length > 128) {
        return null;
      }
      return AttendanceQrPayload(teacherId: teacherId, code: code);
    } on FormatException {
      return null;
    }
  }
}
