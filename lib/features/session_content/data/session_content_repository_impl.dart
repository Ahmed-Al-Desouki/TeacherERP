import '../../../core/utils/pagination.dart';
import '../domain/session_content_models.dart';
import '../domain/session_content_repository.dart';
import 'session_content_remote_data_source.dart';

class SessionContentRepositoryImpl implements SessionContentRepository {
  const SessionContentRepositoryImpl(this._remote);

  final SessionContentRemoteDataSource _remote;

  @override
  Future<PageResult<SessionContentAttachment>> loadAttachments({
    required String sessionId,
    required PageRequest page,
    SessionAttachmentKind? kind,
  }) => _remote.loadAttachments(sessionId: sessionId, page: page, kind: kind);

  @override
  Future<SessionContentAttachment> uploadAttachment({
    required String sessionId,
    required SessionContentUpload upload,
  }) => _remote.uploadAttachment(sessionId: sessionId, upload: upload);

  @override
  Future<void> deleteAttachment(String attachmentId) =>
      _remote.deleteAttachment(attachmentId);
}
