import 'package:smart_teacher_erp/core/networking/api_constants.dart';
import 'package:smart_teacher_erp/core/networking/api_service.dart';
import '../domain/compensation_models.dart';

class CompensationRemoteDataSource {
  CompensationRemoteDataSource(this._api);
  final ApiService _api;

  Future<CompensationPage> loadPending({
    required int page,
    required int pageSize,
  }) async {
    final payload = _asMap(
      await _api.get(
        ApiConstants.pendingCompensations,
        queryParameters: {'page': page, 'pageSize': pageSize},
      ),
    );
    final rawItems = payload['items'];
    final parsedPage = payload['page'];
    final parsedSize = payload['pageSize'];
    final total = payload['totalCount'];
    if (rawItems is! List<Object?> ||
        parsedPage is! int ||
        parsedSize is! int ||
        total is! int) {
      throw const FormatException('Invalid pending compensation response.');
    }
    return CompensationPage(
      items: rawItems
          .map((raw) => _parseItem(_asMap(raw)))
          .toList(growable: false),
      page: parsedPage,
      pageSize: parsedSize,
      totalCount: total,
    );
  }

  Future<void> decide({required String recordId, required bool approve}) async {
    await _api.post(
      '${ApiConstants.pendingCompensations}/${Uri.encodeComponent(recordId)}/${approve ? 'approve' : 'reject'}',
    );
  }

  PendingCompensation _parseItem(Map<String, Object?> json) {
    DateTime date(String key) {
      final raw = json[key];
      final parsed = raw is String ? DateTime.tryParse(raw) : null;
      if (parsed == null) throw FormatException('Invalid compensation $key.');
      return parsed.toLocal();
    }

    DateTime? optionalDate(String key) {
      final raw = json[key];
      return raw is String ? DateTime.tryParse(raw)?.toLocal() : null;
    }

    final id = json['recordId'];
    final studentId = json['studentId'];
    final name = json['studentName'];
    final sessionId = json['sessionId'];
    final group = json['groupName'];
    final image = json['profileImageUrl'];
    final pastGroup = json['compensatesGroupName'];
    if (id is! String ||
        studentId is! String ||
        name is! String ||
        sessionId is! String ||
        group is! String) {
      throw const FormatException('Invalid compensation item.');
    }
    return PendingCompensation(
      recordId: id,
      studentId: studentId,
      studentName: name,
      profileImageUrl: image is String ? image : null,
      sessionId: sessionId,
      groupName: group,
      sessionStart: date('sessionStart'),
      compensatesSessionStart: optionalDate('compensatesSessionStart'),
      compensatesGroupName: pastGroup is String ? pastGroup : null,
      recordedAt: date('recordedAt'),
    );
  }

  Map<String, Object?> _asMap(Object? value) {
    if (value is! Map<Object?, Object?>)
      throw const FormatException('Expected object.');
    final result = <String, Object?>{};
    for (final entry in value.entries) {
      if (entry.key is! String)
        throw const FormatException('Invalid JSON key.');
      result[entry.key! as String] = entry.value;
    }
    return result;
  }
}
