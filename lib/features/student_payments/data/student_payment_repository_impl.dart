import '../domain/student_payment_models.dart';
import '../domain/student_payment_repository.dart';
import 'student_payment_remote_data_source.dart';

class StudentPaymentRepositoryImpl implements StudentPaymentRepository {
  const StudentPaymentRepositoryImpl(this._remote);
  final StudentPaymentRemoteDataSource _remote;

  @override
  Future<StudentPaymentDetails> loadOptions({required String sessionId}) =>
      _remote.loadOptions(sessionId: sessionId);

  @override
  Future<String> submitReceipt({
    required String sessionId,
    required String type,
    required double amount,
    required String filePath,
    required String fileName,
  }) => _remote.submitReceipt(
    sessionId: sessionId,
    type: type,
    amount: amount,
    filePath: filePath,
    fileName: fileName,
  );

  @override
  Future<PaymobIntentResult> createPaymobIntent({
    required String sessionId,
    required String type,
    required double amount,
    required String integration,
    required String idempotencyKey,
  }) => _remote.createPaymobIntent(
    sessionId: sessionId,
    type: type,
    amount: amount,
    integration: integration,
    idempotencyKey: idempotencyKey,
  );
}
