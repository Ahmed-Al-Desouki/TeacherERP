class ApiErrorResponse {
  final String? errorCode;
  final String? errorMessage;
  final Object? details;

  const ApiErrorResponse({
    this.errorCode,
    this.errorMessage,
    this.details,
  });

  factory ApiErrorResponse.fromPayload(
    Object? payload, {
    int? statusCode,
  }) {
    if (payload is String) {
      return ApiErrorResponse(errorMessage: _readPlainBody(payload));
    }
    if (payload is! Map<Object?, Object?>) {
      return const ApiErrorResponse();
    }

    final details = payload['details'] ?? payload['errors'];
    final statusTitle = _genericStatusTitles[statusCode];
    final message = _readString(payload['errorMessage']) ??
        _firstValidationMessage(payload['errors']) ??
        _readString(payload['detail']) ??
        _readString(payload['message']) ??
        _readString(payload['msg']) ??
        _readString(payload['error']) ??
        _specificTitle(payload['title'], statusTitle);
    return ApiErrorResponse(
      errorCode: _readString(payload['errorCode']),
      errorMessage: message,
      details: details ?? payload['errors'],
    );
  }

  static const _genericStatusTitles = <int?, String>{
    400: 'Bad Request',
    401: 'Unauthorized',
    403: 'Forbidden',
    404: 'Not Found',
    409: 'Conflict',
    422: 'Unprocessable Entity',
    429: 'Too Many Requests',
    500: 'Internal Server Error',
    501: 'Not Implemented',
    502: 'Bad Gateway',
    503: 'Service Unavailable',
    504: 'Gateway Timeout',
  };

  static String? _specificTitle(Object? value, String? genericTitle) {
    final title = _readString(value);
    if (title == null ||
        (genericTitle != null && title.toLowerCase() == genericTitle.toLowerCase())) {
      return null;
    }
    return title;
  }

  static String? _readPlainBody(String value) {
    final body = value.trim();
    if (body.isEmpty || body.length > 500 ||
        RegExp(r'<\s*(?:!doctype\s+html|html|head|body)\b', caseSensitive: false)
            .hasMatch(body)) {
      return null;
    }
    return body;
  }

  static String? _readString(Object? value) {
    if (value is String && value.trim().isNotEmpty) return value.trim();
    return null;
  }

  static String? _firstValidationMessage(Object? value) {
    if (value is! Map<Object?, Object?>) return null;

    for (final entry in value.entries) {
      final messages = entry.value;
      if (messages is List) {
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
