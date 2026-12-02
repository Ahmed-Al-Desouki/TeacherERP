import 'package:smart_teacher_erp/core/networking/api_constants.dart';
import 'package:smart_teacher_erp/core/networking/api_service.dart';
import '../domain/notification_models.dart';

class NotificationsRemoteDataSource {
  NotificationsRemoteDataSource(this.api);
  final ApiService api;

  Future<NotificationPage> load({
    required bool unreadOnly,
    required int page,
    required int pageSize,
  }) async {
    final data = _map(
      await api.get(
        ApiConstants.notifications,
        queryParameters: {
          'unreadOnly': unreadOnly,
          'page': page,
          'pageSize': pageSize,
        },
        includeTenantHeader: false,
      ),
    );
    final rawItems = data['items'],
        parsedPage = data['page'],
        total = data['totalCount'];
    if (rawItems is! List<Object?> || parsedPage is! int || total is! int)
      throw const FormatException('Invalid notification page.');
    return NotificationPage(
      rawItems
          .map((raw) {
            final item = _map(raw);
            final id = item['id'],
                type = item['type'],
                message = item['message'],
                read = item['isRead'],
                date = item['createdAt'],
                related = item['relatedId'];
            final parsedDate = date is String ? DateTime.tryParse(date) : null;
            if (id is! String ||
                type is! String ||
                message is! String ||
                read is! bool ||
                parsedDate == null)
              throw const FormatException('Invalid notification item.');
            return NotificationItem(
              id: id,
              type: type,
              message: message,
              relatedId: related is String ? related : null,
              isRead: read,
              createdAt: parsedDate.toLocal(),
            );
          })
          .toList(growable: false),
      parsedPage,
      total,
    );
  }

  Future<void> markRead(String id) async => api.post(
    '${ApiConstants.notifications}/${Uri.encodeComponent(id)}/read',
    null,
    false,
  );
  Future<void> markAllRead() async =>
      api.post('${ApiConstants.notifications}/read-all', null, false);

  Future<WhatsAppShare> loadShare(String id) async {
    final data = _map(
      await api.get(
        '${ApiConstants.notifications}/${Uri.encodeComponent(id)}/whatsapp-share',
        includeTenantHeader: false,
      ),
    );
    final text = data['shareText'],
        url = data['whatsAppComposeUrl'],
        group = data['whatsAppGroupLink'];
    final parsedUrl = url is String ? Uri.tryParse(url) : null;
    if (text is! String ||
        url is! String ||
        parsedUrl == null ||
        !{'https', 'http'}.contains(parsedUrl.scheme))
      throw const FormatException('Invalid WhatsApp share response.');
    return WhatsAppShare(text, url, group is String ? group : null);
  }

  Map<String, Object?> _map(Object? value) {
    if (value is! Map<Object?, Object?>)
      throw const FormatException('Expected an object.');
    final result = <String, Object?>{};
    for (final entry in value.entries) {
      if (entry.key is! String)
        throw const FormatException('Invalid response key.');
      result[entry.key! as String] = entry.value;
    }
    return result;
  }
}
