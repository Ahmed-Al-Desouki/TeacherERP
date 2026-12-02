import 'audit_models.dart';

abstract interface class AuditRepository {
  Future<AuditPage> load({
    required String? targetUserId,
    required int page,
    required int pageSize,
  });
}
