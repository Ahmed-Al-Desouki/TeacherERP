import 'package:flutter_bloc/flutter_bloc.dart';
import '../domain/student_payment_models.dart';
import '../domain/student_payment_repository.dart';

class StudentPaymentState {
  const StudentPaymentState({
    this.details,
    this.loading = false,
    this.working = false,
    this.error = false,
    this.receiptTransactionId,
    this.paymobIntent,
  });
  final StudentPaymentDetails? details;
  final bool loading;
  final bool working;
  final bool error;
  final String? receiptTransactionId;
  final PaymobIntentResult? paymobIntent;
}

class StudentPaymentCubit extends Cubit<StudentPaymentState> {
  StudentPaymentCubit(this._repository) : super(const StudentPaymentState());
  final StudentPaymentRepository _repository;

  Future<void> loadOptions(String sessionId) async {
    emit(const StudentPaymentState(loading: true));
    try {
      emit(
        StudentPaymentState(
          details: await _repository.loadOptions(sessionId: sessionId),
        ),
      );
    } catch (_) {
      emit(const StudentPaymentState(error: true));
    }
  }

  Future<void> submitReceipt({
    required String sessionId,
    required String type,
    required double amount,
    required String filePath,
    required String fileName,
  }) async {
    if (state.working) return;
    final details = state.details;
    emit(StudentPaymentState(details: details, working: true));
    try {
      final id = await _repository.submitReceipt(
        sessionId: sessionId,
        type: type,
        amount: amount,
        filePath: filePath,
        fileName: fileName,
      );
      emit(StudentPaymentState(details: details, receiptTransactionId: id));
    } catch (_) {
      emit(StudentPaymentState(details: details, error: true));
    }
  }

  Future<void> createPaymobIntent({
    required String sessionId,
    required String type,
    required double amount,
    required String integration,
    required String idempotencyKey,
  }) async {
    if (state.working) return;
    final details = state.details;
    emit(StudentPaymentState(details: details, working: true));
    try {
      final intent = await _repository.createPaymobIntent(
        sessionId: sessionId,
        type: type,
        amount: amount,
        integration: integration,
        idempotencyKey: idempotencyKey,
      );
      emit(StudentPaymentState(details: details, paymobIntent: intent));
    } catch (_) {
      emit(StudentPaymentState(details: details, error: true));
    }
  }
}
