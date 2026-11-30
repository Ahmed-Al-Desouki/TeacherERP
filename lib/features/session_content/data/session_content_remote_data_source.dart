import 'package:dio/dio.dart';

import '../../../core/networking/api_constants.dart';
import '../../../core/networking/api_service.dart';
import '../../../core/utils/pagination.dart';
import '../domain/session_content_models.dart';

class SessionContentRemoteDataSource {
  const SessionContentRemoteDataSource(this._api);

  final ApiService _api;

  Future<PageResult<SessionContentAttachment>> loadAttachments({
    required String sessionId,
    required PageRequest page,
    SessionAttachmentKind? kind,
  }) async {
    final query = <String, Object?>{...page.toQueryParameters()};
    if (kind != null) query['kind'] = kind.wireValue;
    final response = requireSessionContentJson(
      await _api.get(
        '${ApiConstants.scheduleSessions}/${Uri.encodeComponent(sessionId)}/attachments',
        queryParameters: query,
      ),
    );
    return SessionContentPage.fromJson(response).toPageResult();
  }

  Future<SessionContentAttachment> uploadAttachment({
    required String sessionId,
    required SessionContentUpload upload,
  }) async {
    final caption = upload.caption?.trim();
    final formData = FormData.fromMap({
      'file': await MultipartFile.fromFile(
        upload.filePath,
        filename: upload.fileName,
      ),
      'kind': upload.kind.wireValue,
      if (caption?.isNotEmpty == true) 'caption': caption,
    });
    return SessionContentAttachment.fromJson(
      requireSessionContentJson(
        await _api.postMultipart(
          '${ApiConstants.scheduleSessions}/${Uri.encodeComponent(sessionId)}/attachments',
          formData,
        ),
      ),
    );
  }

  Future<void> deleteAttachment(String attachmentId) async {
    await _api.delete(
      '${ApiConstants.scheduleAttachments}/${Uri.encodeComponent(attachmentId)}',
    );
  }
}
