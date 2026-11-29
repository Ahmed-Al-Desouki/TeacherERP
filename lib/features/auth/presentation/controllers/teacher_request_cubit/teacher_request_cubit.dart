import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/storage/secure_storage_helper.dart';
import '../../../domain/entities/teacher_access_request.dart';
import '../../../domain/repositories/teacher_request_repository.dart';
import 'teacher_request_state.dart';

class TeacherRequestCubit extends Cubit<TeacherRequestState> {
  TeacherRequestCubit(this._repository) : super(const TeacherRequestState());

  final TeacherRequestRepository _repository;
  Timer? _ticker;
  _TeacherRequestDraft? _draft;
  String? _reviewToken;

  Future<void> submit({
    required String fullName,
    required String email,
    required String subject,
    String? note,
  }) async {
    if (state.isLoading) return;
    await SecureStorageHelper.clearPendingTeacherRequestQr();
    final draft = _TeacherRequestDraft(
      fullName: fullName.trim(),
      email: email.trim(),
      subject: subject.trim(),
      note: note?.trim(),
    );
    await _submitDraft(draft, TeacherRequestOperation.submit);
  }

  Future<void> resendOtp() async {
    final draft = _draft;
    if (state.isLoading || draft == null || state.resendRemainingSeconds > 0) {
      return;
    }
    await _submitDraft(draft, TeacherRequestOperation.resend);
  }

  Future<void> _submitDraft(
    _TeacherRequestDraft draft,
    TeacherRequestOperation operation,
  ) async {
    emit(state.copyWith(operation: operation, clearFailure: true));
    final result = await _repository.submit(
      fullName: draft.fullName,
      email: draft.email,
      subject: draft.subject,
      note: draft.note,
    );
    await result.fold<Future<void>>(
      (failure) async => emit(
        state.copyWith(operation: TeacherRequestOperation.none, failure: failure),
      ),
      (challenge) async {
        _draft = draft;
        _startOtpTicker();
        emit(
          state.copyWith(
            step: TeacherRequestStep.otp,
            operation: TeacherRequestOperation.none,
            challenge: challenge,
            otpRemainingSeconds: challenge.expiresInSeconds,
            resendRemainingSeconds: challenge.resendAvailableInSeconds,
            clearFailure: true,
          ),
        );
      },
    );
  }

  Future<void> verifyOtp(String otpCode) async {
    final challenge = state.challenge;
    if (state.isLoading || challenge == null || state.otpRemainingSeconds <= 0) {
      return;
    }
    emit(
      state.copyWith(
        operation: TeacherRequestOperation.verify,
        clearFailure: true,
      ),
    );
    final result = await _repository.verify(
      email: challenge.email,
      otpCode: otpCode,
    );
    await result.fold<Future<void>>(
      (failure) async => emit(
        state.copyWith(operation: TeacherRequestOperation.none, failure: failure),
      ),
      (credential) async {
        await SecureStorageHelper.savePendingTeacherRequestQr(
          token: credential.token,
          email: challenge.email,
          expiresAtUtc: credential.expiresAtUtc,
        );
        _startQrTicker(credential.expiresAtUtc);
        emit(
          state.copyWith(
            step: TeacherRequestStep.credential,
            operation: TeacherRequestOperation.none,
            credential: credential,
            qrRemainingSeconds: _secondsUntil(credential.expiresAtUtc),
            clearStatus: true,
            clearFailure: true,
          ),
        );
        unawaited(refreshStatus());
      },
    );
  }

  Future<bool> restorePendingActivationQr() async {
    if (state.isLoading) return false;
    final saved = await SecureStorageHelper.getPendingTeacherRequestQr();
    if (saved == null) return false;
    final expiresAtUtc = DateTime.parse(saved['expiresAtUtc']!).toUtc();
    final credential = TeacherRequestCredential(
      token: saved['token']!,
      expiresAtUtc: expiresAtUtc,
    );
    _ticker?.cancel();
    _startQrTicker(expiresAtUtc);
    emit(state.copyWith(
      step: TeacherRequestStep.credential,
      operation: TeacherRequestOperation.none,
      credential: credential,
      clearChallenge: true,
      clearStatus: true,
      qrRemainingSeconds: _secondsUntil(expiresAtUtc),
      clearFailure: true,
    ));
    unawaited(refreshStatus());
    return true;
  }

  Future<void> refreshStatus() async {
    final credential = state.credential;
    if (state.isLoading || credential == null) return;
    emit(
      state.copyWith(
        operation: TeacherRequestOperation.status,
        clearFailure: true,
      ),
    );
    final result = await _repository.status(credential.token);
    await result.fold<Future<void>>(
      (failure) async {
        emit(
          state.copyWith(operation: TeacherRequestOperation.none, failure: failure),
        );
      },
      (status) async {
        if (status.status != TeacherAccessRequestStatus.pending) {
          await SecureStorageHelper.clearPendingTeacherRequestQr();
        }
        emit(state.copyWith(
          operation: TeacherRequestOperation.none,
          status: status,
          clearFailure: true,
        ));
      },
    );
  }

  Future<void> previewRequest(String token) async {
    final normalized = token.trim();
    if (state.isLoading || normalized.isEmpty || normalized.length > 100) {
      return;
    }
    _reviewToken = normalized;
    emit(
      state.copyWith(
        operation: TeacherRequestOperation.preview,
        clearPreview: true,
        clearApproval: true,
        wasRejected: false,
        clearFailure: true,
      ),
    );
    final result = await _repository.preview(normalized);
    result.fold(
      (failure) => emit(
        state.copyWith(operation: TeacherRequestOperation.none, failure: failure),
      ),
      (preview) => emit(
        state.copyWith(
          operation: TeacherRequestOperation.none,
          preview: preview,
          clearFailure: true,
        ),
      ),
    );
  }

  Future<void> approveRequest() async {
    final token = _reviewToken;
    if (state.isLoading || token == null || state.preview == null) return;
    emit(
      state.copyWith(
        operation: TeacherRequestOperation.approve,
        clearFailure: true,
      ),
    );
    final result = await _repository.approve(token);
    result.fold(
      (failure) => emit(
        state.copyWith(operation: TeacherRequestOperation.none, failure: failure),
      ),
      (approval) => emit(
        state.copyWith(
          operation: TeacherRequestOperation.none,
          approval: approval,
          clearPreview: true,
          clearFailure: true,
        ),
      ),
    );
  }

  Future<void> rejectRequest({String? reason}) async {
    final token = _reviewToken;
    if (state.isLoading || token == null || state.preview == null) return;
    emit(
      state.copyWith(
        operation: TeacherRequestOperation.reject,
        clearFailure: true,
      ),
    );
    final result = await _repository.reject(token, reason: reason);
    result.fold(
      (failure) => emit(
        state.copyWith(operation: TeacherRequestOperation.none, failure: failure),
      ),
      (_) => emit(
        state.copyWith(
          operation: TeacherRequestOperation.none,
          wasRejected: true,
          clearPreview: true,
          clearFailure: true,
        ),
      ),
    );
  }

  void clearFailure() => emit(state.copyWith(clearFailure: true));

  void returnToApplication() {
    _ticker?.cancel();
    emit(
      state.copyWith(
        step: TeacherRequestStep.application,
        operation: TeacherRequestOperation.none,
        clearChallenge: true,
        clearCredential: true,
        clearStatus: true,
        otpRemainingSeconds: 0,
        resendRemainingSeconds: 0,
        qrRemainingSeconds: 0,
        clearFailure: true,
      ),
    );
  }

  void resetReview() {
    _reviewToken = null;
    emit(
      const TeacherRequestState().copyWith(
        step: TeacherRequestStep.credential,
        clearPreview: true,
        clearApproval: true,
        wasRejected: false,
        clearFailure: true,
      ),
    );
  }

  void _startOtpTicker() {
    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (isClosed || state.step != TeacherRequestStep.otp) return;
      final otpSeconds =
          (state.otpRemainingSeconds - 1).clamp(0, 1 << 30).toInt();
      final resendSeconds =
          (state.resendRemainingSeconds - 1).clamp(0, 1 << 30).toInt();
      emit(
        state.copyWith(
          otpRemainingSeconds: otpSeconds,
          resendRemainingSeconds: resendSeconds,
        ),
      );
      if (otpSeconds == 0 && resendSeconds == 0) {
        _ticker?.cancel();
        _ticker = null;
      }
    });
  }

  void _startQrTicker(DateTime expiresAtUtc) {
    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (isClosed || state.step != TeacherRequestStep.credential) return;
      final seconds = _secondsUntil(expiresAtUtc);
      emit(state.copyWith(qrRemainingSeconds: seconds));
      if (seconds == 0) {
        _ticker?.cancel();
        _ticker = null;
      }
    });
  }

  int _secondsUntil(DateTime expiresAtUtc) =>
      expiresAtUtc
          .difference(DateTime.now().toUtc())
          .inSeconds
          .clamp(0, 1 << 30)
          .toInt();

  @override
  Future<void> close() {
    _ticker?.cancel();
    _reviewToken = null;
    return super.close();
  }
}

class _TeacherRequestDraft {
  const _TeacherRequestDraft({
    required this.fullName,
    required this.email,
    required this.subject,
    this.note,
  });

  final String fullName;
  final String email;
  final String subject;
  final String? note;
}
