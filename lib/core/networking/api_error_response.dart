class ApiErrorResponse {
  final String? errorCode;
  final String? errorMessage;
  final Object? details;

  const ApiErrorResponse({
    this.errorCode,
    this.errorMessage,
    this.details,
  });

  factory ApiErrorResponse.fromPayload(Object? payload) {
    if (payload is! Map<Object?, Object?>) {
      return const ApiErrorResponse();
    }

    final details = payload['details'];
    return ApiErrorResponse(
      errorCode: _readString(payload['errorCode']),
      errorMessage:
          _readString(payload['errorMessage']) ??
          _readString(payload['detail']) ??
          _readString(payload['message']) ??
          _firstValidationMessage(payload['errors']) ??
          _firstValidationMessage(details) ??
          _readString(payload['title']),
      details: details ?? payload['errors'],
    );
  }

  static String? _readString(Object? value) {
    if (value is String && value.trim().isNotEmpty) return value.trim();
    return null;
  }

  static String? _firstValidationMessage(Object? value) {
    if (value is! Map<Object?, Object?>) return null;

    for (final entry in value.entries) {
      final messages = entry.value;
      if (messages is List<Object?>) {
        for (final message in messages) {
          final text = _readString(message);
          if (text != null) return text;
        }
      }

      final text = _readString(messages);
      if (text != null) return text;
    }

    return null;
  }
}
