class NotificationItem {
  const NotificationItem({
    required this.id,
    required this.type,
    required this.message,
    required this.relatedId,
    required this.isRead,
    required this.createdAt,
  });
  final String id, type, message;
  final String? relatedId;
  final bool isRead;
  final DateTime createdAt;
  NotificationItem copyWith({bool? isRead}) => NotificationItem(
    id: id,
    type: type,
    message: message,
    relatedId: relatedId,
    isRead: isRead ?? this.isRead,
    createdAt: createdAt,
  );
  bool get canShare =>
      type == 'HomeworkUploaded' || type == 'SessionAttachmentUploaded';
}

class NotificationPage {
  const NotificationPage(this.items, this.page, this.totalCount);
  final List<NotificationItem> items;
  final int page, totalCount;
  bool get hasMore => items.length < totalCount;
}

class WhatsAppShare {
  const WhatsAppShare(
    this.shareText,
    this.whatsAppComposeUrl,
    this.whatsAppGroupLink,
  );
  final String shareText, whatsAppComposeUrl;
  final String? whatsAppGroupLink;
}
