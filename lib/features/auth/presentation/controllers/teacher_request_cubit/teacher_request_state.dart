import 'package:equatable/equatable.dart';

import '../../../../../core/errors/failures.dart';
import '../../../domain/entities/teacher_access_request.dart';

enum TeacherRequestStep { application, otp, credential }

enum TeacherRequestOperation { none, submit, resend, verify, status, preview, approve, reject }

class TeacherRequestState extends Equatable {
  const TeacherRequestState({
    this.step = TeacherRequestStep.application,
    this.operation = TeacherRequestOperation.none,
    this.challenge,
    this.credential,
    this.status,
    this.preview,
    this.approval,
    this.wasRejected = false,
    this.otpRemainingSeconds = 0,
    this.resendRemainingSeconds = 0,
    this.qrRemainingSeconds = 0,
    this.failure,
  });

  final TeacherRequestStep step;
  final TeacherRequestOperation operation;
  final TeacherRequestOtpChallenge? challenge;
  final TeacherRequestCredential? credential;
  final TeacherRequestStatus? status;
  final TeacherRequestPreview? preview;
  final TeacherRequestApproval? approval;
  final bool wasRejected;
  final int otpRemainingSeconds;
  final int resendRemainingSeconds;
  final int qrRemainingSeconds;
  final Failure? failure;

  bool get isLoading => operation != TeacherRequestOperation.none;

  TeacherRequestState copyWith({
    TeacherRequestStep? step,
    TeacherRequestOperation? operation,
    TeacherRequestOtpChallenge? challenge,
    TeacherRequestCredential? credential,
    TeacherRequestStatus? status,
    TeacherRequestPreview? preview,
    TeacherRequestApproval? approval,
    bool? wasRejected,
    int? otpRemainingSeconds,
    int? resendRemainingSeconds,
    int? qrRemainingSeconds,
    Failure? failure,
    bool clearChallenge = false,
    bool clearCredential = false,
    bool clearStatus = false,
    bool clearPreview = false,
    bool clearApproval = false,
    bool clearFailure = false,
  }) => TeacherRequestState(
    step: step ?? this.step,
    operation: operation ?? this.operation,
    challenge: clearChallenge ? null : challenge ?? this.challenge,
    credential: clearCredential ? null : credential ?? this.credential,
    status: clearStatus ? null : status ?? this.status,
    preview: clearPreview ? null : preview ?? this.preview,
    approval: clearApproval ? null : approval ?? this.approval,
    wasRejected: wasRejected ?? this.wasRejected,
    otpRemainingSeconds: otpRemainingSeconds ?? this.otpRemainingSeconds,
    resendRemainingSeconds:
        resendRemainingSeconds ?? this.resendRemainingSeconds,
    qrRemainingSeconds: qrRemainingSeconds ?? this.qrRemainingSeconds,
    failure: clearFailure ? null : failure ?? this.failure,
  );

  @override
  List<Object?> get props => [
    step,
    operation,
    challenge,
    credential,
    status,
    preview,
    approval,
    wasRejected,
    otpRemainingSeconds,
    resendRemainingSeconds,
    qrRemainingSeconds,
    failure,
  ];
}
