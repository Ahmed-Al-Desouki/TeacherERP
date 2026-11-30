import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../core/utils/show_snack_bar.dart';
import '../../../core/widgets/app_avatar.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_state_widgets.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/status_badge.dart';
import '../../../core/utils/pagination.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/group_admin_models.dart';
import 'group_admin_cubit.dart';
import 'widgets/group_attendance_record_card.dart';

class GroupAdminAttendanceScreen extends StatefulWidget {
  const GroupAdminAttendanceScreen({super.key});

  @override
  State<GroupAdminAttendanceScreen> createState() =>
      _GroupAdminAttendanceScreenState();
}

class _GroupAdminAttendanceScreenState
    extends State<GroupAdminAttendanceScreen> {
  final _codeController = TextEditingController();
  bool _busy = false;
  int _cameraKey = 0;
  String? _lastScannedCode;
  DateTime? _lastScannedAt;
  GroupAttendanceResult? _lastResult;

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AppScaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: Text(strings.groupAdminAttendanceTitle),
      ),
      body: BlocBuilder<GroupAdminCubit, GroupAdminState>(
        builder: (context, state) {
          if (state.contextStatus == GroupAdminLoadStatus.loading &&
              state.context == null) {
            return const AppLoadingState();
          }
          if (state.contextStatus == GroupAdminLoadStatus.failure &&
              state.context == null) {
            return AppErrorState(
              message: state.errorMessage ?? strings.authGenericError,
              retryLabel: strings.workspaceRetry,
              onRetry: context.read<GroupAdminCubit>().loadMyContext,
            );
          }
          if (state.context?.isGroupAdmin != true) {
            return AppEmptyState(
              title: strings.groupAdminNoGroupAccess,
              icon: Icons.groups_2_outlined,
            );
          }
          if (state.groupSessionAttendance == null &&
              state.groupSessionStatus == GroupAdminLoadStatus.loading) {
            return const AppLoadingState();
          }
          if (state.groupSessionStatus == GroupAdminLoadStatus.failure) {
            return AppErrorState(
              message:
                  state.groupSessionError ?? strings.groupAdminNoActiveSession,
              retryLabel: strings.workspaceRetry,
              onRetry: context
                  .read<GroupAdminCubit>()
                  .loadMyGroupSessionAttendance,
            );
          }
          final groupContext = state.context!;
          final page = state.groupSessionAttendance;
          return RefreshIndicator(
            onRefresh: context
                .read<GroupAdminCubit>()
                .loadMyGroupSessionAttendance,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 24),
              children: [
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        groupContext.groupName ?? strings.groupAdminMyGroup,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        strings.groupAdminAttendanceSubtitle,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 10),
                      StatusBadge(
                        label: strings.groupAdminSessionActive,
                        tone: StatusBadgeTone.success,
                        icon: Icons.event_available_outlined,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                AppCard(
                  padding: const EdgeInsets.all(10),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: SizedBox(
                      height: 270,
                      child: MobileScanner(
                        key: ValueKey(_cameraKey),
                        onDetect: _onDetect,
                        errorBuilder: (context, error) => Center(
                          child: Padding(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.videocam_off_outlined,
                                  size: 36,
                                ),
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
                              const SizedBox(height: 10),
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
                                borderRadius: BorderRadius.circular(22),
                                border: Border.all(
                                  color: Theme.of(context).colorScheme.primary,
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
                if (_busy) ...[
                  const SizedBox(height: 10),
                  const LinearProgressIndicator(),
                ],
                if (_lastResult != null) ...[
                  const SizedBox(height: 12),
                  _GroupScanResultCard(
                    result: _lastResult!,
                    record: _recordForResult(page, _lastResult!),
                  ),
                ],
                const SizedBox(height: 12),
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        strings.groupAdminManualQrFallback,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 10),
                      AppTextField(
                        controller: _codeController,
                        label: strings.attendanceStudentCodeLabel,
                        hint: strings.groupAdminManualQrHint,
                        maxLength: 64,
                        textInputAction: TextInputAction.done,
                        onFieldSubmitted: (_) => _submit(_codeController.text),
                      ),
                      const SizedBox(height: 10),
                      FilledButton.icon(
                        onPressed: _busy
                            ? null
                            : () => _submit(_codeController.text),
                        icon: _busy
                            ? const SizedBox.square(
                                dimension: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.qr_code_scanner_rounded),
                        label: Text(strings.groupAdminSubmitScan),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        strings.groupAdminSessionAttendance,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w800),
                      ),
                    ),
                    IconButton(
                      tooltip: strings.workspaceRetry,
                      onPressed:
                          state.groupSessionStatus ==
                              GroupAdminLoadStatus.loading
                          ? null
                          : context
                                .read<GroupAdminCubit>()
                                .loadMyGroupSessionAttendance,
                      icon: const Icon(Icons.refresh_rounded),
                    ),
                  ],
                ),
                if (page == null || page.items.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Text(strings.groupAdminSessionAttendanceEmpty),
                  )
                else ...[
                  for (final record in page.items) ...[
                    GroupAttendanceRecordCard(record: record),
                    const SizedBox(height: 8),
                  ],
                  if (page.hasMore)
                    Center(
                      child: TextButton.icon(
                        onPressed:
                            state.groupSessionStatus ==
                                GroupAdminLoadStatus.loading
                            ? null
                            : () => context
                                  .read<GroupAdminCubit>()
                                  .loadMyGroupSessionAttendance(append: true),
                        icon: const Icon(Icons.expand_more_rounded),
                        label: Text(strings.scheduleLoadMore),
                      ),
                    ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }

  void _onDetect(BarcodeCapture capture) {
    if (_busy) return;
    for (final barcode in capture.barcodes) {
      if (barcode.format != BarcodeFormat.qrCode) continue;
      final code = barcode.rawValue?.trim();
      if (code == null || code.isEmpty || code.length > 64) continue;
      final now = DateTime.now();
      if (_lastScannedCode == code &&
          _lastScannedAt != null &&
          now.difference(_lastScannedAt!) < const Duration(seconds: 3)) {
        return;
      }
      _lastScannedCode = code;
      _lastScannedAt = now;
      _codeController.text = code;
      _submit(code);
      return;
    }
  }

  Future<void> _submit(String rawCode) async {
    final code = rawCode.trim();
    if (_busy) return;
    final state = context.read<GroupAdminCubit>().state;
    if (state.groupSessionStatus == GroupAdminLoadStatus.loading) return;
    final strings = AppLocalizations.of(context)!;
    if (code.isEmpty || code.length > 64) {
      showAppSnackBar(
        context,
        message: strings.groupAdminManualQrHint,
        type: AppSnackBarType.warning,
      );
      return;
    }
    if (state.context?.isGroupAdmin != true) return;
    if (state.groupSessionAttendance == null ||
        state.groupSessionStatus == GroupAdminLoadStatus.failure ||
        state.groupSessionStatus == GroupAdminLoadStatus.loading) {
      showAppSnackBar(
        context,
        message: state.groupSessionError ?? strings.groupAdminNoActiveSession,
        type: AppSnackBarType.warning,
      );
      return;
    }

    setState(() => _busy = true);
    try {
      final position = await _getCurrentPosition(strings);
      if (position == null || !mounted) return;
      final result = await context.read<GroupAdminCubit>().scanStudentCard(
        studentQrCode: code,
        latitude: position.latitude,
        longitude: position.longitude,
        isMockLocation: position.isMocked,
      );
      if (!mounted) return;
      if (result == null) {
        showAppSnackBar(
          context,
          message:
              context.read<GroupAdminCubit>().state.errorMessage ??
              strings.authGenericError,
          type: AppSnackBarType.error,
        );
        return;
      }
      setState(() {
        _lastResult = result;
        _codeController.clear();
      });
      showAppSnackBar(
        context,
        message: _outcomeLabel(strings, result.outcome),
        type:
            result.outcome == 'Recorded' || result.outcome == 'AlreadyRecorded'
            ? AppSnackBarType.success
            : AppSnackBarType.info,
      );
    } catch (_) {
      if (!mounted) return;
      showAppSnackBar(
        context,
        message: strings.authGenericError,
        type: AppSnackBarType.error,
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<Position?> _getCurrentPosition(AppLocalizations strings) async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      if (mounted) {
        showAppSnackBar(
          context,
          message: strings.attendanceLocationServiceRequired,
          type: AppSnackBarType.warning,
        );
      }
      return null;
    }
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      if (mounted) {
        showAppSnackBar(
          context,
          message: strings.attendanceLocationPermissionRequired,
          type: AppSnackBarType.warning,
        );
      }
      return null;
    }
    return Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        timeLimit: Duration(seconds: 15),
      ),
    );
  }

  GroupAttendanceRecord? _recordForResult(
    PageResult<GroupAttendanceRecord>? page,
    GroupAttendanceResult result,
  ) {
    final studentId = result.studentId;
    if (studentId == null || page == null) return null;
    for (final record in page.items) {
      if (record.studentId == studentId) return record;
    }
    return null;
  }

  String _outcomeLabel(AppLocalizations strings, String outcome) =>
      switch (outcome) {
        'Recorded' || 'Corrected' => strings.attendanceRecorded,
        'PendingApproval' => strings.attendancePendingApproval,
        'PendingCompensation' => strings.attendancePendingCompensation,
        'AlreadyRecorded' => strings.attendanceAlreadyRecorded,
        _ => strings.attendanceScanCompleted,
      };
}

class _GroupScanResultCard extends StatelessWidget {
  const _GroupScanResultCard({required this.result, required this.record});

  final GroupAttendanceResult result;
  final GroupAttendanceRecord? record;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final outcome = result.outcome;
    final label = switch (outcome) {
      'Recorded' || 'Corrected' => strings.attendanceScanAccepted,
      'PendingApproval' => strings.attendancePendingApproval,
      'PendingCompensation' => strings.attendancePendingCompensation,
      'AlreadyRecorded' => strings.attendanceAlreadyRecorded,
      _ => strings.attendanceScanCompleted,
    };
    final tone = switch (outcome) {
      'Recorded' || 'Corrected' || 'AlreadyRecorded' => StatusBadgeTone.success,
      'PendingApproval' || 'PendingCompensation' => StatusBadgeTone.warning,
      _ => StatusBadgeTone.info,
    };
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              AppAvatar(
                semanticLabel: record?.studentName ?? strings.students,
                imageUrl: record?.profileImageUrl,
                displayName: record?.studentName,
                size: 52,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      record?.studentName ?? strings.groupAdminStudentScanned,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    if (result.groupName?.isNotEmpty == true)
                      Text(
                        '${strings.attendanceSessionGroup}: ${result.groupName}',
                        style: theme.textTheme.bodySmall,
                      ),
                    if (result.studentId != null)
                      Text(
                        strings.groupAdminStudentId(result.studentId!),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          StatusBadge(label: label, tone: tone),
        ],
      ),
    );
  }
}
