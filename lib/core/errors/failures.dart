import 'package:dio/dio.dart';
import '../networking/api_error_response.dart';

abstract class Failure {
  final String errmessage;
  final String? errorCode;
  final int? statusCode;
  final Object? details;

  const Failure(
    this.errmessage, {
    this.errorCode,
    this.statusCode,
    this.details,
  });
}

class ServerFailure extends Failure {
  const ServerFailure(
    super.errmessage, {
    super.errorCode,
    super.statusCode,
    super.details,
  });

  factory ServerFailure.unexpected() =>
      const ServerFailure('حدث خطأ غير متوقع، يرجى المحاولة لاحقاً.');

  factory ServerFailure.fromDioException(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return ServerFailure('انتهت مهلة الاتصال بالخادم (Connection Timeout)');
      case DioExceptionType.sendTimeout:
        return ServerFailure('انتهت مهلة إرسال البيانات (Send Timeout)');
      case DioExceptionType.receiveTimeout:
        return ServerFailure(
          'انتهت مهلة استلام البيانات من الخادم (Receive Timeout)',
        );
      case DioExceptionType.badResponse:
        return ServerFailure.fromApiResponse(
          e.response?.statusCode,
          e.response?.data,
        );
      case DioExceptionType.connectionError:
        return ServerFailure('لا يوجد اتصال بالإنترنت، يرجى التحقق من الشبكة');
      case DioExceptionType.cancel:
        return ServerFailure('تم إلغاء الطلب');
      case DioExceptionType.unknown:
        return ServerFailure.unexpected();
      default:
        return ServerFailure.unexpected();
    }
  }

  factory ServerFailure.fromApiResponse(int? statusCode, Object? payload) {
    final apiError = ApiErrorResponse.fromPayload(payload);
    return ServerFailure(
      apiError.errorMessage ?? _messageForStatus(statusCode),
      errorCode: apiError.errorCode,
      statusCode: statusCode,
      details: apiError.details,
    );
  }

  static String _messageForStatus(int? statusCode) => switch (statusCode) {
    400 => 'الطلب غير صالح أو يحتوي على بيانات غير مقبولة.',
    401 => 'انتهت الجلسة أو بيانات الدخول غير صالحة.',
    403 => 'ليس لديك صلاحية لتنفيذ هذا الإجراء.',
    404 => 'العنصر المطلوب غير موجود.',
    409 => 'الطلب يتعارض مع الحالة الحالية.',
    503 => 'الخدمة غير متاحة حاليًا، يرجى المحاولة لاحقًا.',
    500 => 'حدث خطأ داخلي في الخادم، يرجى المحاولة لاحقًا.',
    _ => 'حدث خطأ غير متوقع، يرجى المحاولة لاحقًا.',
  };
}

class CacheFailure extends Failure {
  const CacheFailure(super.errmessage);
}

class OfflineFailure extends Failure {
  const OfflineFailure(super.errmessage);
}
