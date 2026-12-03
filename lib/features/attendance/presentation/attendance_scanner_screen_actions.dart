part of 'attendance_scanner_screen.dart';

mixin _AttendanceScannerActions on _AttendanceScannerScreenBase {
  @override
  void onDetect(BarcodeCapture capture) {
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
      previewCode(code);
      return;
    }
  }

  @override
  Future<void> previewCode(
    String rawCode, {
    AttendanceReview? update,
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
          _reviews.insert(0, AttendanceReview(code: code, data: json));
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

  @override
  Future<void> refreshPreview(AttendanceReview review, String? groupId) async {
    final code = review.code;
    if (code == null || _isBusy) return;
    final previousGroupId = review.selectedGroupId;
    setState(() {
      review
        ..selectedGroupId = groupId
        ..errorMessage = null;
    });
    await previewCode(code, update: review, previousGroupId: previousGroupId);
  }

  @override
  Future<void> confirmAttendance(AttendanceReview review) async {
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

  @override
  Future<void> resolveCompensation(AttendanceReview review) async {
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

  @override
  void rejectScan(AttendanceReview review) {
    if (review.accepted || review.rejected || _isBusy) return;
    setState(() {
      review
        ..rejected = true
        ..code = null
        ..errorMessage = null;
    });
  }
}
