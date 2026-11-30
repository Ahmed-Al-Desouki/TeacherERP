import '../../../core/utils/pagination.dart';
import 'session_content_models.dart';

abstract interface class SessionContentRepository {
  Future<PageResult<SessionContentAttachment>> loadAttachments({
    required String sessionId,
    required PageRequest page,
    SessionAttachmentKind? kind,
  });

  Future<SessionContentAttachment> uploadAttachment({
    required String sessionId,
    required SessionContentUpload upload,
  });

  Future<void> deleteAttachment(String attachmentId);
}
