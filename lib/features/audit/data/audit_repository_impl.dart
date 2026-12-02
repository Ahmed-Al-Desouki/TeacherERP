import '../domain/audit_models.dart';
import '../domain/audit_repository.dart';
import 'audit_remote_data_source.dart';

class AuditRepositoryImpl implements AuditRepository {
  AuditRepositoryImpl(this.remote);
  final AuditRemoteDataSource remote;

  @override
  Future<AuditPage> load({
    required String? targetUserId,
    required int page,
    required int pageSize,
  }) => remote.load(targetUserId: targetUserId, page: page, pageSize: pageSize);
}
