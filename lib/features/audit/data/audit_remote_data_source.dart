import 'package:smart_teacher_erp/core/networking/api_constants.dart';
import 'package:smart_teacher_erp/core/networking/api_service.dart';
import '../domain/audit_models.dart';

class AuditRemoteDataSource {
  AuditRemoteDataSource(this.api);
  final ApiService api;

  Future<AuditPage> load({
    required String? targetUserId,
    required int page,
    required int pageSize,
  }) async {
    final query = <String, Object?>{'page': page, 'pageSize': pageSize};
    if (targetUserId != null && targetUserId.isNotEmpty)
      query['targetUserId'] = targetUserId;
    final json = _map(
      await api.get(ApiConstants.audit, queryParameters: query),
    );
    final rawItems = json['items'];
    final responsePage = json['page'];
    final total = json['totalCount'];
    if (rawItems is! List<Object?> || responsePage is! int || total is! int) {
      throw const FormatException('Invalid audit page response.');
    }
    final items = rawItems
        .map((raw) {
          final item = _map(raw);
          final id = item['id'];
          final action = item['action'];
          final actorId = item['actorUserId'];
          final actorName = item['actorName'];
          final targetId = item['targetUserId'];
          final targetName = item['targetName'];
          final reason = item['reason'];
          final createdAt = item['createdAt'];
          final date = createdAt is String
              ? DateTime.tryParse(createdAt)
              : null;
          if (id is! String ||
              action is! String ||
              date == null ||
              (actorId != null && actorId is! String) ||
              (actorName != null && actorName is! String) ||
              (targetId != null && targetId is! String) ||
              (targetName != null && targetName is! String) ||
              (reason != null && reason is! String)) {
            throw const FormatException('Invalid audit entry response.');
          }
          return AuditEntry(
            id: id,
            action: action,
            actorUserId: actorId as String?,
            actorName: actorName as String?,
            targetUserId: targetId as String?,
            targetName: targetName as String?,
            reason: reason as String?,
            createdAt: date.toLocal(),
          );
        })
        .toList(growable: false);
    return AuditPage(items: items, page: responsePage, totalCount: total);
  }

  Map<String, Object?> _map(Object? value) {
    if (value is! Map<Object?, Object?>)
      throw const FormatException('Expected JSON object.');
    final result = <String, Object?>{};
    for (final entry in value.entries) {
      if (entry.key is! String)
        throw const FormatException('Invalid JSON key.');
      result[entry.key! as String] = entry.value;
    }
    return result;
  }
}
