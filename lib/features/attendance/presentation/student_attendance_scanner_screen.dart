import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../core/di/service_locator.dart';
import '../../../core/networking/api_constants.dart';
import '../../../core/networking/api_error_response.dart';
import '../../../core/networking/api_service.dart';
import '../../../core/networking/backend_error_mapper.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/utils/show_snack_bar.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../l10n/app_localizations.dart';
import '../../group_admins/presentation/group_admin_cubit.dart';
import '../domain/attendance_qr_payload.dart';

class StudentAttendanceScannerScreen extends StatefulWidget {
  const StudentAttendanceScannerScreen({super.key});

  @override
  State<StudentAttendanceScannerScreen> createState() =>
      _StudentAttendanceScannerScreenState();
}

class _StudentAttendanceScannerScreenState
    extends State<StudentAttendanceScannerScreen> {
  final _payloadController = TextEditingController();
  bool _busy = false;
  int _cameraKey = 0;

  @override
  void dispose() {
    _payloadController.dispose();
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
          strings.attendanceStudentScanTitle,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          strings.attendanceStudentScanSubtitle,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        BlocBuilder<GroupAdminCubit, GroupAdminState>(
          builder: (context, state) {
            if (state.context?.isGroupAdmin != true) {
              return const SizedBox.shrink();
            }
            return Padding(
              padding: const EdgeInsets.only(top: 12),
              child: OutlinedButton.icon(
                onPressed: () => context.push(AppRouter.kGroupAdminAttendance),
                icon: const Icon(Icons.groups_2_outlined),
                label: Text(strings.groupAdminAttendanceOpen),
              ),
            );
          },
        ),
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
        if (_busy) ...[
          const SizedBox(height: 10),
          const LinearProgressIndicator(),
        ],
        const SizedBox(height: 16),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                strings.attendanceStudentManualFallback,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              AppTextField(
                controller: _payloadController,
                label: strings.attendanceStudentPayloadLabel,
                hint: strings.attendanceStudentPayloadHint,
                maxLength: 260,
                textInputAction: TextInputAction.done,
                onFieldSubmitted: (_) =>
                    _submitPayload(_payloadController.text),
              ),
              const SizedBox(height: 10),
              FilledButton.icon(
                onPressed: _busy
                    ? null
                    : () => _submitPayload(_payloadController.text),
                icon: _busy
                    ? const SizedBox.square(
                        dimension: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.location_searching_rounded),
                label: Text(strings.attendanceSubmitCode),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _onDetect(BarcodeCapture capture) {
    if (_busy) return;
    for (final barcode in capture.barcodes) {
      if (barcode.format != BarcodeFormat.qrCode) continue;
      final value = barcode.rawValue?.trim();
      if (value == null || value.isEmpty) continue;
      _payloadController.text = value;
      _submitPayload(value);
      return;
    }
  }

  Future<void> _submitPayload(String rawPayload) async {
    if (_busy) return;
    final strings = AppLocalizations.of(context)!;
    final payload = AttendanceQrPayload.tryParse(rawPayload.trim());
    if (payload == null) {
      showAppSnackBar(
        context,
        message: strings.attendanceStudentPayloadInvalid,
        type: AppSnackBarType.error,
      );
      return;
    }

    setState(() => _busy = true);
    try {
      final position = await _getCurrentPosition(strings);
      if (position == null || !mounted) return;
      final response = await getIt<ApiService>()
          .post(ApiConstants.attendanceScan, {
            'teacherId': payload.teacherId,
            'code': payload.code,
            'latitude': position.latitude,
            'longitude': position.longitude,
            'accuracyMeters': position.accuracy,
            'isMockLocation': position.isMocked,
            'groupId': null,
          });
      if (!mounted) return;
      final result = response is Map<Object?, Object?> ? response : null;
      final outcome = result?['outcome']?.toString();
      final groupName = result?['groupName']?.toString();
      final message = switch (outcome) {
        'Recorded' || 'Corrected' => strings.attendanceRecorded,
        'AlreadyRecorded' => strings.attendanceAlreadyRecorded,
        'PendingApproval' => strings.attendancePendingApproval,
        'PendingCompensation' => strings.attendancePendingCompensation,
        _ => strings.attendanceScanCompleted,
      };
      _payloadController.clear();
      showAppSnackBar(
        context,
        message: groupName == null || groupName.isEmpty
            ? message
            : '$message · $groupName',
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
}
