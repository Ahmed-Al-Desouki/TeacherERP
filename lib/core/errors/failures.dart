import 'package:dio/dio.dart';
import '../networking/api_error_response.dart';
import '../networking/backend_error_mapper.dart';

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

  factory ServerFailure.unexpected() => const ServerFailure(
    'حدث خطأ غير متوقع، يرجى المحاولة لاحقاً.',
    errorCode: 'UNEXPECTED',
  );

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
          retryAfter: e.response?.headers.value('retry-after'),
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

  factory ServerFailure.fromApiResponse(
    int? statusCode,
    Object? payload, {
    String? retryAfter,
  }) {
    final apiError = ApiErrorResponse.fromPayload(
      payload,
      statusCode: statusCode,
    );
    final fallback = _messageForStatus(statusCode);
    final retrySeconds = statusCode == 429 ? int.tryParse(retryAfter ?? '') : null;
    final mappedMessage = BackendErrorMapper.map(
      apiError.errorCode,
      apiError.errorMessage,
    );
    return ServerFailure(
      mappedMessage ??
          (retrySeconds != null && retrySeconds > 0
              ? 'لقد تجاوزت الحد المسموح من المحاولات. يرجى الانتظار $retrySeconds ثانية ثم المحاولة مرة أخرى.'
              : fallback),
      errorCode: apiError.errorCode,
      statusCode: statusCode,
      details: apiError.details,
    );
  }

  static String _messageForStatus(int? statusCode) => switch (statusCode) {
    400 => 'البيانات المدخلة غير صحيحة. يرجى مراجعتها والمحاولة مرة أخرى.',
    401 => 'انتهت الجلسة أو بيانات الدخول غير صحيحة.',
    403 => 'ليس لديك صلاحية للقيام بهذا الإجراء.',
    404 => 'البيانات أو الخدمة المطلوبة غير موجودة.',
    409 => 'هذه البيانات مسجلة بالفعل أو يوجد طلب قيد الانتظار.',
    422 => 'تعذر معالجة البيانات المدخلة. يرجى التحقق منها.',
    429 => 'لقد تجاوزت الحد المسموح من المحاولات. يرجى الانتظار قليلاً ثم المحاولة مرة أخرى.',
    500 && 501 && 504 => 'حدث عطل مؤقت في الخادم. يرجى المحاولة بعد قليل.',
    _ => 'حدث خطأ غير متوقع، يرجى المحاولة لاحقًا.',
  };
}

class CacheFailure extends Failure {
  const CacheFailure(super.errmessage);
}

class OfflineFailure extends Failure {
  const OfflineFailure(super.errmessage);
}

class AuthFlowFailure extends Failure {
  const AuthFlowFailure(super.errmessage, {super.errorCode});
}
