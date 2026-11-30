import '../../../core/utils/pagination.dart';

typedef SessionContentJson = Map<String, Object?>;

SessionContentJson requireSessionContentJson(Object? value) {
  if (value is Map<String, Object?>) return value;
  if (value is Map) {
    return value.map<String, Object?>(
      (key, value) => MapEntry(key.toString(), value),
    );
  }
  throw const FormatException('Expected a session attachment response.');
}

String _requiredString(SessionContentJson json, String key) {
  final value = json[key];
  if (value is String && value.isNotEmpty) return value;
  throw FormatException('Missing session attachment field: $key');
}

String? _optionalString(SessionContentJson json, String key) {
  final value = json[key];
  if (value == null || value is String) return value as String?;
  throw FormatException('Invalid session attachment field: $key');
}

int _requiredInt(SessionContentJson json, String key) {
  final value = json[key];
  if (value is int) return value;
  throw FormatException('Missing session attachment integer: $key');
}

DateTime _requiredUtcDateTime(SessionContentJson json, String key) {
  final value = json[key];
  if (value is String) {
    final parsed = DateTime.tryParse(value);
    if (parsed != null) return parsed.toUtc();
  }
  throw FormatException('Invalid session attachment timestamp: $key');
}

enum SessionAttachmentKind {
  board('Board'),
  explanation('Explanation'),
  homework('Homework'),
  homeworkAnswer('HomeworkAnswer'),
  other('Other');

  const SessionAttachmentKind(this.wireValue);
  final String wireValue;

  static SessionAttachmentKind fromWire(String value) {
    for (final kind in values) {
      if (kind.wireValue == value) return kind;
    }
    throw FormatException('Unknown session attachment kind: $value');
  }
}

class SessionContentAttachment {
  const SessionContentAttachment({
    required this.id,
    required this.sessionId,
    required this.kind,
    required this.url,
    required this.fileName,
    required this.contentType,
    required this.sizeBytes,
    required this.caption,
    required this.uploadedByUserId,
    required this.uploadedByName,
    required this.createdAt,
  });

  final String id;
  final String sessionId;
  final SessionAttachmentKind kind;
  final String url;
  final String fileName;
  final String contentType;
  final int sizeBytes;
  final String? caption;
  final String uploadedByUserId;
  final String? uploadedByName;
  final DateTime createdAt;

  factory SessionContentAttachment.fromJson(SessionContentJson json) =>
      SessionContentAttachment(
        id: _requiredString(json, 'id'),
        sessionId: _requiredString(json, 'sessionId'),
        kind: SessionAttachmentKind.fromWire(_requiredString(json, 'kind')),
        url: _requiredString(json, 'url'),
        fileName: _requiredString(json, 'fileName'),
        contentType: _requiredString(json, 'contentType'),
        sizeBytes: _requiredInt(json, 'sizeBytes'),
        caption: _optionalString(json, 'caption'),
        uploadedByUserId: _requiredString(json, 'uploadedByUserId'),
        uploadedByName: _optionalString(json, 'uploadedByName'),
        createdAt: _requiredUtcDateTime(json, 'createdAt'),
      );
}

class SessionContentPage {
  const SessionContentPage({
    required this.items,
    required this.page,
    required this.pageSize,
    required this.totalCount,
  });

  final List<SessionContentAttachment> items;
  final int page;
  final int pageSize;
  final int totalCount;

  PageResult<SessionContentAttachment> toPageResult() =>
      PageResult<SessionContentAttachment>(
        items: items,
        page: page,
        hasMore: page * pageSize < totalCount,
        totalCount: totalCount,
      );

  factory SessionContentPage.fromJson(SessionContentJson json) {
    final items = json['items'];
    if (items is! List<Object?>) {
      throw const FormatException('Invalid session attachments page.');
    }
    return SessionContentPage(
      items: items
          .map(
            (item) => SessionContentAttachment.fromJson(
              requireSessionContentJson(item),
            ),
          )
          .toList(growable: false),
      page: _requiredInt(json, 'page'),
      pageSize: _requiredInt(json, 'pageSize'),
      totalCount: _requiredInt(json, 'totalCount'),
    );
  }
}

class SessionContentUpload {
  const SessionContentUpload({
    required this.filePath,
    required this.fileName,
    required this.kind,
    this.caption,
  });

  final String filePath;
  final String fileName;
  final SessionAttachmentKind kind;
  final String? caption;
}
