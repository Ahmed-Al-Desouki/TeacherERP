import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../core/di/service_locator.dart';
import '../../../core/networking/api_constants.dart';
import '../../../core/networking/api_error_response.dart';
import '../../../core/networking/api_service.dart';
import '../../../core/networking/backend_error_mapper.dart';
import '../../../core/utils/show_snack_bar.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../l10n/app_localizations.dart';
import 'attendance_cash_collection_flow.dart';
import 'models/attendance_review.dart';
import 'widgets/attendance_review_card.dart';

part 'attendance_scanner_screen_actions.dart';

class AttendanceScannerScreen extends StatefulWidget {
  const AttendanceScannerScreen({super.key});

  @override
  State<AttendanceScannerScreen> createState() =>
      _AttendanceScannerScreenState();
}

abstract class _AttendanceScannerScreenBase
    extends State<AttendanceScannerScreen> {
  final _codeController = TextEditingController();
  final _reviews = <AttendanceReview>[];
  bool _isBusy = false;
  int _cameraKey = 0;
  String? _lastScanned;
  DateTime? _lastScanAt;

  void onDetect(BarcodeCapture capture);
  Future<void> previewCode(
    String rawCode, {
    AttendanceReview? update,
    String? previousGroupId,
  });
  Future<void> refreshPreview(AttendanceReview review, String? groupId);
  Future<void> confirmAttendance(AttendanceReview review);
  Future<void> resolveCompensation(AttendanceReview review);
  void rejectScan(AttendanceReview review);
}

class _AttendanceScannerScreenState extends _AttendanceScannerScreenBase
    with _AttendanceScannerActions {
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
                onDetect: onDetect,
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
            AttendanceReviewCard(
              key: ValueKey(review),
              review: review,
              busy: _isBusy,
              onGroupChanged: (groupId) => refreshPreview(review, groupId),
              onAccept: () => confirmAttendance(review),
              onReject: () => rejectScan(review),
              onCollectCash: () => AttendanceCashCollectionFlow.collect(
                context,
                review,
                onBusyChanged: (busy) {
                  if (mounted) setState(() => _isBusy = busy);
                },
                onChanged: () {
                  if (mounted) setState(() {});
                },
                onCashCollected: () => confirmAttendance(review),
              ),
              onResolveCompensation: () => resolveCompensation(review),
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
                onFieldSubmitted: (_) => previewCode(_codeController.text),
              ),
              const SizedBox(height: 10),
              FilledButton.icon(
                onPressed: _isBusy
                    ? null
                    : () => previewCode(_codeController.text),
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
}
