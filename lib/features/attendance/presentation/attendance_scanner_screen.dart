import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../core/di/service_locator.dart';
import '../../../core/networking/api_constants.dart';
import '../../../core/networking/api_error_response.dart';
import '../../../core/networking/api_service.dart';
import '../../../core/networking/backend_error_mapper.dart';
import '../../../core/utils/show_snack_bar.dart';
import '../../../core/widgets/app_avatar.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../l10n/app_localizations.dart';

class AttendanceScannerScreen extends StatefulWidget {
  const AttendanceScannerScreen({super.key});

  @override
  State<AttendanceScannerScreen> createState() =>
      _AttendanceScannerScreenState();
}

class _AttendanceScannerScreenState extends State<AttendanceScannerScreen> {
  final _codeController = TextEditingController();
  final _reviews = <_AttendanceReview>[];
  bool _isBusy = false;
  int _cameraKey = 0;
  String? _lastScanned;
  DateTime? _lastScanAt;

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 24),
      children: [
        Text(
          strings.attendanceScannerTitle,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          strings.attendanceScannerSubtitle,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        if (_reviews.firstOrNull?.centerName case final centerName?) ...[
          const SizedBox(height: 10),
          AppCard(
            padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 12, 8),
            child: Row(
              children: [
                Icon(Icons.apartment_rounded, color: theme.colorScheme.primary),
                const SizedBox(width: 8),
                Text(
                  '${strings.attendanceCenterContext}: ',
                  style: theme.textTheme.bodySmall,
                ),
                Expanded(
                  child: Text(
                    centerName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 16),
        AppCard(
          padding: const EdgeInsets.all(10),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: SizedBox(
              height: 280,
              child: MobileScanner(
                key: ValueKey(_cameraKey),
                onDetect: _onDetect,
                errorBuilder: (context, error) => Center(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.videocam_off_outlined, size: 36),
                        const SizedBox(height: 8),
                        Text(
                          strings.teacherRequestCameraUnavailable,
                          textAlign: TextAlign.center,
                        ),
                        TextButton.icon(
                          onPressed: () => setState(() => _cameraKey++),
                          icon: const Icon(Icons.refresh_rounded),
                          label: Text(strings.workspaceRetry),
                        ),
                      ],
                    ),
                  ),
                ),
                placeholderBuilder: (_) => Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const CircularProgressIndicator(),
                      const SizedBox(height: 12),
                      Text(strings.attendanceCameraStarting),
                    ],
                  ),
                ),
                overlayBuilder: (context, constraints) => IgnorePointer(
                  child: Center(
                    child: Container(
                      width: 205,
                      height: 205,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: theme.colorScheme.primary,
                          width: 3,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        if (_isBusy) ...[
          const SizedBox(height: 10),
          const LinearProgressIndicator(),
        ],
        if (_reviews.isNotEmpty) ...[
          const SizedBox(height: 16),
          for (final review in _reviews) ...[
            _AttendanceReviewCard(
              key: ValueKey(review),
              review: review,
              busy: _isBusy,
              onGroupChanged: (groupId) => _refreshPreview(review, groupId),
              onAccept: () => _confirmAttendance(review),
              onReject: () => _rejectScan(review),
              onResolveCompensation: () => _resolveCompensation(review),
            ),
            const SizedBox(height: 10),
          ],
        ],
        const SizedBox(height: 6),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                strings.attendanceManualFallback,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              AppTextField(
                controller: _codeController,
                label: strings.attendanceStudentCodeLabel,
                hint: strings.attendanceStudentCodeHint,
                maxLength: 64,
                textInputAction: TextInputAction.done,
                onFieldSubmitted: (_) => _previewCode(_codeController.text),
              ),
              const SizedBox(height: 10),
              FilledButton.icon(
                onPressed: _isBusy
                    ? null
                    : () => _previewCode(_codeController.text),
                icon: _isBusy
                    ? const SizedBox.square(
                        dimension: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.manage_search_rounded),
                label: Text(strings.attendanceReviewCardTitle),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _onDetect(BarcodeCapture capture) {
    if (_isBusy) return;
    for (final barcode in capture.barcodes) {
      if (barcode.format != BarcodeFormat.qrCode) continue;
      final code = barcode.rawValue?.trim();
      if (code == null ||
          code.isEmpty ||
          _reviews.any((review) => review.code == code)) {
        continue;
      }
      final now = DateTime.now();
      if (_lastScanned == code &&
          _lastScanAt != null &&
          now.difference(_lastScanAt!) < const Duration(seconds: 3)) {
        return;
      }
      _lastScanned = code;
      _lastScanAt = now;
      _codeController.text = code;
      _previewCode(code);
      return;
    }
  }

  Future<void> _previewCode(
    String rawCode, {
    _AttendanceReview? update,
    String? previousGroupId,
  }) async {
    final code = rawCode.trim();
    if (code.isEmpty || _isBusy) return;
    setState(() => _isBusy = true);
    try {
      final response = await getIt<ApiService>().post(
        ApiConstants.attendanceAdminScanPreview,
        {'studentQrCode': code, 'groupId': update?.selectedGroupId},
      );
      if (!mounted || response is! Map<Object?, Object?>) return;
      final json = Map<String, Object?>.from(response);
      setState(() {
        if (update == null) {
          _reviews.insert(0, _AttendanceReview(code: code, data: json));
        } else {
          update
            ..data = json
            ..selectedGroupId = json['suggestedGroupId']?.toString()
            ..errorMessage = null;
        }
        _codeController.clear();
      });
    } on DioException catch (error) {
      if (!mounted) return;
      final apiError = ApiErrorResponse.fromPayload(
        error.response?.data,
        statusCode: error.response?.statusCode,
      );
      final message = BackendErrorMapper.map(
        apiError.errorCode,
        apiError.errorMessage,
      );
      if (update != null) {
        setState(() {
          update
            ..selectedGroupId = previousGroupId
            ..errorMessage = message ?? apiError.errorMessage;
        });
      } else {
        showAppSnackBar(
          context,
          message:
              message ??
              apiError.errorMessage ??
              AppLocalizations.of(context)!.authGenericError,
          type: AppSnackBarType.error,
        );
      }
    } catch (_) {
      if (!mounted) return;
      showAppSnackBar(
        context,
        message: AppLocalizations.of(context)!.authGenericError,
        type: AppSnackBarType.error,
      );
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  Future<void> _refreshPreview(
    _AttendanceReview review,
    String? groupId,
  ) async {
    final code = review.code;
    if (code == null || _isBusy) return;
    final previousGroupId = review.selectedGroupId;
    setState(() {
      review
        ..selectedGroupId = groupId
        ..errorMessage = null;
    });
    await _previewCode(code, update: review, previousGroupId: previousGroupId);
  }

  Future<void> _confirmAttendance(_AttendanceReview review) async {
    final code = review.code;
    if (code == null || !review.canConfirm || _isBusy) return;
    setState(() => _isBusy = true);
    try {
      final response = await getIt<ApiService>().post(
        ApiConstants.attendanceAdminScan,
        {'studentQrCode': code, 'groupId': review.selectedGroupId},
      );
      if (!mounted) return;
      final json = response is Map<Object?, Object?>
          ? Map<String, Object?>.from(response)
          : const <String, Object?>{};
      setState(() {
        review
          ..accepted = true
          ..code = null
          ..result = json['outcome']?.toString()
          ..sessionId = json['sessionId']?.toString()
          ..recordId = json['recordId']?.toString()
          ..confirmedGroupName =
              json['groupName']?.toString() ?? review.selectedGroupName;
      });
    } on DioException catch (error) {
      if (!mounted) return;
      final apiError = ApiErrorResponse.fromPayload(
        error.response?.data,
        statusCode: error.response?.statusCode,
      );
      final message = BackendErrorMapper.map(
        apiError.errorCode,
        apiError.errorMessage,
      );
      setState(() {
        review.errorMessage =
            message ??
            apiError.errorMessage ??
            AppLocalizations.of(context)!.attendanceReviewUnavailable;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        review.errorMessage = AppLocalizations.of(
          context,
        )!.attendanceReviewUnavailable;
      });
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  Future<void> _resolveCompensation(_AttendanceReview review) async {
    final recordId = review.recordId;
    if (_isBusy || recordId == null) return;
    final strings = AppLocalizations.of(context)!;
    setState(() => _isBusy = true);
    try {
      final approved = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(strings.attendanceCompensationDecision),
          content: Text(strings.attendanceConfirmCompensationDecision),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(strings.cancel),
            ),
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(strings.attendanceRejectCompensation),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(strings.attendanceApproveCompensation),
            ),
          ],
        ),
      );
      if (approved == null || !mounted) return;
      await getIt<ApiService>().post(
        'Attendance/compensations/${Uri.encodeComponent(recordId)}/${approved ? 'approve' : 'reject'}',
      );
      if (!mounted) return;
      setState(() {
        review
          ..compensationResolved = true
          ..compensationApproved = approved;
      });
      showAppSnackBar(
        context,
        message: strings.attendanceCompensationResolved,
        type: AppSnackBarType.success,
      );
    } on DioException catch (error) {
      if (!mounted) return;
      final apiError = ApiErrorResponse.fromPayload(
        error.response?.data,
        statusCode: error.response?.statusCode,
      );
      showAppSnackBar(
        context,
        message:
            BackendErrorMapper.map(apiError.errorCode, apiError.errorMessage) ??
            apiError.errorMessage ??
            strings.authGenericError,
        type: AppSnackBarType.error,
      );
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  void _rejectScan(_AttendanceReview review) {
    if (review.accepted || review.rejected || _isBusy) return;
    setState(() {
      review
        ..rejected = true
        ..code = null
        ..errorMessage = null;
    });
  }
}

class _AttendanceReview {
  _AttendanceReview({required this.code, required this.data})
    : selectedGroupId = data['suggestedGroupId']?.toString();

  String? code;
  Map<String, Object?> data;
  String? selectedGroupId;
  String? confirmedGroupName;
  String? sessionId;
  String? recordId;
  String? result;
  String? errorMessage;
  bool accepted = false;
  bool rejected = false;
  bool compensationResolved = false;
  bool? compensationApproved;

  bool get canConfirm => data['canConfirm'] == true && !accepted && !rejected;
  bool get isOtherGroupSession => data['isOtherGroupSession'] == true;
  bool get hasCompensableSession => data['hasCompensableSession'] == true;
  bool get alreadyRecorded => data['alreadyRecorded'] == true;
  String? get blockReasonCode => data['blockReasonCode']?.toString();
  String? get studentName => data['studentName']?.toString();
  String? get profileImageUrl => data['profileImageUrl']?.toString();
  String? get membershipStatus => data['membershipStatus']?.toString();
  String? get currentGroupName => data['currentGroupName']?.toString();
  String? get centerName => sessions.firstOrNull?['centerName']?.toString();
  String? get studentId => data['studentId']?.toString();
  int? get consecutiveAbsences => data['consecutiveAbsences'] as int?;
  bool get hasPendingEnrollmentRequest =>
      data['hasPendingEnrollmentRequest'] == true;

  List<Map<String, Object?>> get sessions {
    final raw = data['runningSessions'];
    if (raw is! List) return const [];
    return raw
        .whereType<Map<Object?, Object?>>()
        .map(Map<String, Object?>.from)
        .toList(growable: false);
  }

  String? get selectedGroupName {
    for (final session in sessions) {
      if (session['groupId']?.toString() == selectedGroupId) {
        return session['groupName']?.toString();
      }
    }
    return confirmedGroupName;
  }
}

class _AttendanceReviewCard extends StatelessWidget {
  const _AttendanceReviewCard({
    super.key,
    required this.review,
    required this.busy,
    required this.onGroupChanged,
    required this.onAccept,
    required this.onReject,
    required this.onResolveCompensation,
  });

  final _AttendanceReview review;
  final bool busy;
  final ValueChanged<String?> onGroupChanged;
  final VoidCallback onAccept;
  final VoidCallback onReject;
  final VoidCallback onResolveCompensation;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final sessions = review.sessions;
    final needsGroupChoice =
        review.selectedGroupId == null &&
        sessions.length > 1 &&
        !review.accepted &&
        !review.rejected;
    final statusLabel = switch (review.membershipStatus) {
      'Active' => strings.studentStatusActive,
      'Suspended' => strings.studentStatusSuspended,
      'Blacklisted' => strings.studentStatusBlacklisted,
      _ => strings.attendanceStudentWalkIn,
    };
    final outcomeLabel = switch (review.result) {
      'Recorded' || 'Corrected' => strings.attendanceScanAccepted,
      'AlreadyRecorded' => strings.attendanceAlreadyRecordedPreview,
      'PendingApproval' => strings.attendancePendingApproval,
      'PendingCompensation' => strings.attendancePendingCompensation,
      _ => strings.attendanceScanAccepted,
    };
    final selectedGroupName = review.selectedGroupName;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              AppAvatar(
                semanticLabel: review.studentName ?? strings.students,
                imageUrl: review.profileImageUrl,
                displayName: review.studentName,
                size: 54,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      review.studentName ?? strings.students,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    if (review.currentGroupName?.isNotEmpty == true)
                      Text(
                        '${strings.attendanceCurrentGroup}: ${review.currentGroupName}',
                        style: theme.textTheme.bodySmall,
                      ),
                    if (selectedGroupName?.isNotEmpty == true)
                      Text(
                        '${strings.attendanceSessionGroup}: $selectedGroupName',
                        style: theme.textTheme.bodySmall,
                      ),
                    Text(
                      '${strings.attendanceStudentStatus}: $statusLabel',
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              Icon(
                review.accepted
                    ? Icons.check_circle_rounded
                    : review.rejected
                    ? Icons.cancel_rounded
                    : Icons.qr_code_scanner_rounded,
                color: review.accepted
                    ? Colors.green
                    : review.rejected
                    ? theme.colorScheme.error
                    : theme.colorScheme.primary,
              ),
            ],
          ),
          if (review.consecutiveAbsences case final absences?) ...[
            const SizedBox(height: 8),
            Text(strings.attendanceAbsencesCount(absences)),
          ],
          if (review.hasPendingEnrollmentRequest) ...[
            const SizedBox(height: 8),
            Text(strings.attendancePendingJoinExists),
          ],
          if (sessions.isNotEmpty && !review.accepted && !review.rejected) ...[
            const SizedBox(height: 12),
            if (sessions.length == 1)
              Text(
                '${strings.attendanceChooseSession}: ${sessions.single['groupName']}',
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              )
            else
              DropdownButtonFormField<String>(
                key: ValueKey(review.selectedGroupId),
                initialValue: review.selectedGroupId,
                decoration: InputDecoration(
                  labelText: strings.attendanceChooseSession,
                ),
                items: [
                  for (final session in sessions)
                    DropdownMenuItem<String>(
                      value: session['groupId']?.toString(),
                      child: Text(session['groupName']?.toString() ?? ''),
                    ),
                ],
                onChanged: busy ? null : onGroupChanged,
              ),
          ],
          if (review.isOtherGroupSession) ...[
            const SizedBox(height: 8),
            Text(
              review.hasCompensableSession
                  ? strings.attendanceHasCompensableSession
                  : strings.attendanceWillBeCompensation,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.tertiary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
          if (review.errorMessage case final message?) ...[
            const SizedBox(height: 8),
            Text(message, style: TextStyle(color: theme.colorScheme.error)),
          ],
          if (review.alreadyRecorded && !review.accepted) ...[
            const SizedBox(height: 8),
            Text(
              strings.attendanceAlreadyRecordedPreview,
              style: TextStyle(color: theme.colorScheme.error),
            ),
          ] else if (review.blockReasonCode case final code?
              when !review.accepted && !review.rejected) ...[
            const SizedBox(height: 8),
            Text(
              BackendErrorMapper.map(code, null) ??
                  strings.attendanceNoSessionAvailable,
              style: TextStyle(color: theme.colorScheme.error),
            ),
          ],
          if (review.accepted || review.rejected) ...[
            const SizedBox(height: 12),
            Text(
              review.rejected ? strings.attendanceScanRejected : outcomeLabel,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: review.rejected
                    ? theme.colorScheme.error
                    : theme.colorScheme.primary,
                fontWeight: FontWeight.w800,
              ),
            ),
            if (review.accepted && review.result == 'PendingCompensation') ...[
              const SizedBox(height: 10),
              if (review.compensationResolved)
                Text(
                  review.compensationApproved == true
                      ? strings.attendanceApproveCompensation
                      : strings.attendanceRejectCompensation,
                  style: theme.textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                )
              else
                FilledButton.tonalIcon(
                  onPressed: busy ? null : onResolveCompensation,
                  icon: const Icon(Icons.rule_folder_outlined),
                  label: Text(strings.attendanceCompensationDecision),
                ),
            ],
          ] else ...[
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: busy ? null : onReject,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: theme.colorScheme.error,
                    ),
                    icon: const Icon(Icons.close_rounded),
                    label: Text(strings.attendanceRejectScan),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: busy || !review.canConfirm || needsGroupChoice
                        ? null
                        : onAccept,
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.green.shade700,
                    ),
                    icon: const Icon(Icons.check_rounded),
                    label: Text(strings.attendanceConfirmScan),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
