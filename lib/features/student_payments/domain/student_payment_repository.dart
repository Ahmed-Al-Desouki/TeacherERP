import 'student_payment_models.dart';

abstract interface class StudentPaymentRepository {
  Future<StudentPaymentDetails> loadOptions({required String sessionId});
  Future<String> submitReceipt({
    required String sessionId,
    required String type,
    required double amount,
    required String filePath,
    required String fileName,
  });
  Future<PaymobIntentResult> createPaymobIntent({
    required String sessionId,
    required String type,
    required double amount,
    required String integration,
    required String idempotencyKey,
  });
}
