// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get authFooterPrivacy => 'Privacy matters';

  @override
  String get authFooterSecure => 'Secure sign in';

  @override
  String get authFooterLearning => 'Learn with confidence';

  @override
  String get sessionContentTitle => 'Publish learning materials';

  @override
  String get sessionContentType => 'Material type';

  @override
  String get sessionContentBoard => 'Board';

  @override
  String get sessionContentHomework => 'Homework';

  @override
  String get sessionContentAnswer => 'Answer key';

  @override
  String get sessionContentExplanation => 'Explanation';

  @override
  String get sessionContentOther => 'Other';

  @override
  String get sessionContentDropHint =>
      'Choose photos from your device or take a new photo';

  @override
  String get sessionContentFileRules =>
      'Up to 10 photos, maximum 10 MB per photo';

  @override
  String get sessionContentGallery => 'Gallery';

  @override
  String get sessionContentCamera => 'Camera';

  @override
  String get sessionContentPublishOnSelect =>
      'Publish immediately after selection';

  @override
  String get sessionContentPublishOnSelectHint =>
      'Photos upload and publish to students immediately';

  @override
  String sessionContentQueued(int count) {
    return 'Photos ready to upload: $count';
  }

  @override
  String get sessionContentCaption => 'Optional description';

  @override
  String get sessionContentUploading => 'Uploading and publishing...';

  @override
  String get sessionContentUploadPublish => 'Upload and publish materials';

  @override
  String get sessionContentLimitReached =>
      'This session has reached the limit of 30 materials';

  @override
  String get sessionContentInvalidImage =>
      'Image rejected. Check its format and ensure it is no larger than 10 MB';

  @override
  String get sessionContentPickerFailed =>
      'Could not open the gallery or camera';

  @override
  String get sessionContentSession => 'Session';

  @override
  String get sessionContentPublished => 'Published materials';

  @override
  String get sessionContentFilter => 'Filter by type';

  @override
  String get sessionContentAll => 'All materials';

  @override
  String get sessionContentLoadFailed => 'Could not load materials';

  @override
  String get sessionContentEmpty =>
      'No materials have been published for this session yet';

  @override
  String get sessionContentLoadMore => 'Load more';

  @override
  String get sessionContentDeleteTitle => 'Delete material?';

  @override
  String get sessionContentDeleteBody =>
      'This file will be removed from the session materials.';

  @override
  String get sessionContentDeleteAction => 'Delete';

  @override
  String get sessionContentRemove => 'Remove from upload queue';

  @override
  String get sessionContentRetry => 'Retry';

  @override
  String get appName => 'Smart Teacher ERP';

  @override
  String get login => 'Login';

  @override
  String get register => 'Student Registration';

  @override
  String get fullName => 'Full Name';

  @override
  String get email => 'Email Address';

  @override
  String get phoneNumber => 'Phone Number';

  @override
  String get password => 'Password';

  @override
  String get confirmPassword => 'Confirm Password';

  @override
  String get verifyOtp => 'Verify Code';

  @override
  String get enterOtpCode => 'Enter the verification code sent to your email';

  @override
  String get dontHaveAccount => 'Don\'t have an account?';

  @override
  String get alreadyHaveAccount => 'Already have an account?';

  @override
  String get fieldRequired => 'This field is required';

  @override
  String get invalidEmail => 'Invalid email address';

  @override
  String get invalidPhone => 'Invalid phone number';

  @override
  String get authWelcomeBack => 'Welcome back';

  @override
  String get authLoginSubtitle =>
      'Sign in to continue to your learning workspace.';

  @override
  String get authContinueWithGoogle => 'Continue with Google';

  @override
  String get authOrContinueWith => 'Or continue with';

  @override
  String get authNoAccount => 'New to Smart Teacher?';

  @override
  String get authHaveAccount => 'Already have an account?';

  @override
  String get authCreateAccount => 'Create account';

  @override
  String get authRegisterSubtitle =>
      'Create a student account with your name and email.';

  @override
  String get takePhoto => 'Take a photo';

  @override
  String get chooseFromGallery => 'Choose from gallery';

  @override
  String get profileImageTooLarge =>
      'The image is larger than 5 MB. Choose a smaller image.';

  @override
  String get profileImagePickFailed =>
      'Could not open the camera or photo library. Check permissions and try again.';

  @override
  String get profileCompletionTitle => 'Complete your profile';

  @override
  String get profileCompletionSubtitle =>
      'Add the required details to continue to your account.';

  @override
  String get profileCompletionProgress => 'Profile completion';

  @override
  String get profilePhoneLabel => 'Your mobile number';

  @override
  String get profileGuardianName => 'Guardian name';

  @override
  String get profileGuardianPhone => 'Guardian mobile number';

  @override
  String get profileGuardianRelation => 'Relationship to guardian';

  @override
  String get profileGender => 'Gender (optional)';

  @override
  String get profileDateOfBirth => 'Date of birth (optional)';

  @override
  String get profileSelectOption => 'Select';

  @override
  String get profileMale => 'Male';

  @override
  String get profileFemale => 'Female';

  @override
  String get profileRelationFather => 'Father';

  @override
  String get profileRelationMother => 'Mother';

  @override
  String get profileRelationBrother => 'Brother';

  @override
  String get profileRelationSister => 'Sister';

  @override
  String get profileRelationUncle => 'Uncle';

  @override
  String get profileRelationAunt => 'Aunt';

  @override
  String get profileRelationGrandfather => 'Grandfather';

  @override
  String get profileRelationGrandmother => 'Grandmother';

  @override
  String get profileRelationOther => 'Other';

  @override
  String get profileInvalidPhone =>
      'Enter 11 digits starting with 010, 011, 012, or 015.';

  @override
  String get profileGuardianPhoneMustDiffer =>
      'The guardian number must differ from yours.';

  @override
  String get profileDateInvalid =>
      'Choose a valid date within the last 100 years.';

  @override
  String get profileSaveContinue => 'Save and continue';

  @override
  String get profileLoadRetry => 'Try again';

  @override
  String get roleDiscoveryTitle => 'Your workspaces';

  @override
  String get roleDiscoverySubtitle =>
      'Choose a workspace assigned to your account to continue.';

  @override
  String get roleDiscoveryContinue => 'Continue';

  @override
  String get roleDiscoveryNoRoles => 'No roles are assigned to this account.';

  @override
  String get roleDiscoveryUnsupported =>
      'There is no supported workspace for this role yet.';

  @override
  String get authAssistantAccount => 'Assistant account?';

  @override
  String get authActivateAssistant => 'Activate account';

  @override
  String get authActivationSubtitle =>
      'Enter the email and six-digit code sent after your first sign-in attempt.';

  @override
  String get authOtpSent => 'A verification code was sent to your email.';

  @override
  String get authStudentVerified =>
      'Your account is verified. You can now sign in.';

  @override
  String get authInvalidName => 'Enter a name up to 100 characters.';

  @override
  String get authEmailTooLong => 'Email must be 256 characters or fewer.';

  @override
  String get authPasswordRequired => 'Enter your password.';

  @override
  String get authPasswordTooShort => 'Password must be at least 6 characters.';

  @override
  String get authPasswordNeedsDigit =>
      'Password must include at least one number.';

  @override
  String get authOtpInvalid => 'Enter all 6 digits using numbers only.';

  @override
  String get authRequestInvalid => 'Check the information and try again.';

  @override
  String get authGenericErrorTitle => 'We couldn\'t complete that';

  @override
  String get authLoginErrorTitle => 'We couldn\'t sign you in';

  @override
  String get authRegisterErrorTitle => 'We couldn\'t create the account';

  @override
  String get authVerifyErrorTitle => 'We couldn\'t verify the code';

  @override
  String get authActivationErrorTitle => 'We couldn\'t activate the account';

  @override
  String get authGoogleErrorTitle => 'Google sign-in didn\'t work';

  @override
  String get authInvalidCredentials =>
      'The email, password, or verification code is incorrect.';

  @override
  String get authConflict =>
      'This action cannot be completed for the current account state.';

  @override
  String get authUnavailable =>
      'The service is temporarily unavailable. Try again later.';

  @override
  String get authNetworkError =>
      'Could not connect. Check your connection and try again.';

  @override
  String get authGenericError => 'Something went wrong. Please try again.';

  @override
  String get authGoogleConfigMissing =>
      'Google sign-in is not configured for this build.';

  @override
  String get authGoogleSignInFailed =>
      'Google sign-in could not be completed. Try again.';

  @override
  String get designPreview => 'Design system preview';

  @override
  String get designPreviewDescription =>
      'A sample of the shared components in light and dark themes.';

  @override
  String get designPreviewTheme => 'Appearance';

  @override
  String get lightTheme => 'Light';

  @override
  String get darkTheme => 'Dark';

  @override
  String get typography => 'Typography';

  @override
  String get displayStyle => 'Display style';

  @override
  String get headlineStyle => 'Headline style';

  @override
  String get titleStyle => 'Card title';

  @override
  String get bodyStyle => 'Body text';

  @override
  String get components => 'Components';

  @override
  String get fields => 'Fields';

  @override
  String get previewCardTitle => 'Preview card';

  @override
  String get previewCardBody =>
      'A calm surface for presenting important information clearly.';

  @override
  String get previewNameHint => 'Type a sample name';

  @override
  String get buttons => 'Buttons';

  @override
  String get primaryAction => 'Primary action';

  @override
  String get secondaryAction => 'Secondary action';

  @override
  String get textAction => 'Text action';

  @override
  String get destructiveAction => 'Destructive action';

  @override
  String get disabledAction => 'Disabled';

  @override
  String get toggleLoading => 'Toggle loading state';

  @override
  String get successStatus => 'Complete';

  @override
  String get pendingStatus => 'Pending';

  @override
  String get errorStatus => 'Needs review';

  @override
  String get infoStatus => 'Information';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get language => 'Language';

  @override
  String get teacherWorkspace => 'Teacher workspace';

  @override
  String get assistantWorkspace => 'Assistant workspace';

  @override
  String get studentWorkspace => 'Student workspace';

  @override
  String get administratorWorkspace => 'Administrator workspace';

  @override
  String get home => 'Home';

  @override
  String get groups => 'Groups';

  @override
  String get schedule => 'Schedule';

  @override
  String get more => 'More';

  @override
  String get studentSchedule => 'My schedule';

  @override
  String get studentCard => 'My card';

  @override
  String get profile => 'Profile';

  @override
  String get teachers => 'Teachers';

  @override
  String get centers => 'Centers';

  @override
  String get requests => 'Requests';

  @override
  String get sectionComingSoon =>
      'This section will appear when its services are connected.';

  @override
  String get workspaceSwitch => 'Switch workspace';

  @override
  String get teacherSpaces => 'Teacher workspaces';

  @override
  String get centersSection => 'Centers';

  @override
  String get activeWorkspace => 'Current workspace';

  @override
  String get activeStatus => 'Active';

  @override
  String get suspendedStatus => 'Suspended';

  @override
  String get ownerRole => 'Owner';

  @override
  String get assistantRole => 'Assistant';

  @override
  String get studentRole => 'Student';

  @override
  String get centerDetails => 'Center details';

  @override
  String get notifications => 'Notifications';

  @override
  String get notificationsUnavailable =>
      'An unread notification count is not available yet.';

  @override
  String get workspaceSelectBeforeDashboard =>
      'Select an active workspace to load its dashboard and continue.';

  @override
  String get dashboardGreeting => 'Welcome';

  @override
  String get teacherDashboardTitle => 'Teacher workspace overview';

  @override
  String get assistantDashboardTitle => 'Assistant workspace';

  @override
  String get studentDashboardTitle => 'Student workspace';

  @override
  String get administratorDashboardTitle => 'Platform pulse';

  @override
  String get openAttendanceQr => 'Open attendance and QR log';

  @override
  String get scanQr => 'Scan QR';

  @override
  String get attendance => 'Attendance';

  @override
  String get qrNavigationBadge => 'Scan';

  @override
  String get liveSession => 'Live session';

  @override
  String get noLiveOrSoonSessions =>
      'No session is running or starting within the next hour.';

  @override
  String sessionScheduleTime(Object start, Object end) {
    return 'Time: $start – $end';
  }

  @override
  String get noLiveSession => 'No live session right now';

  @override
  String get activeGroups => 'Active groups';

  @override
  String get activeStudents => 'Active students';

  @override
  String get students => 'Students';

  @override
  String get pendingEnrollments => 'Pending enrollment requests';

  @override
  String get pendingPayments => 'Pending payment reviews';

  @override
  String get sessionsToday => 'Today\'s sessions';

  @override
  String get collectedThisMonth => 'Collected this month';

  @override
  String get pendingAmount => 'Pending payments';

  @override
  String get outstandingDebt => 'Outstanding debt';

  @override
  String get platformCommission => 'Platform commission due';

  @override
  String get upcomingSessions => 'Upcoming sessions';

  @override
  String get noUpcomingSessions => 'No upcoming sessions.';

  @override
  String get pendingTeacherRequests => 'Pending teacher requests';

  @override
  String get pendingCenterRequests => 'Center join requests';

  @override
  String get pendingReceiptReviews => 'Receipts awaiting review';

  @override
  String get financeReceiptRejectConfirmationTitle =>
      'Reject this transfer receipt?';

  @override
  String get financeReceiptRejectConfirmationBody =>
      'The receipt will be rejected and removed from the review queue.';

  @override
  String get financeReceiptApproved => 'Receipt approved and payment recorded.';

  @override
  String get financeReceiptRejected => 'Receipt rejected.';

  @override
  String get financeReceiptsEmptyTitle => 'No receipts waiting';

  @override
  String get financeReceiptsEmptyDescription =>
      'New receipts submitted by students will appear here.';

  @override
  String get financeInstaPaySettingsTitle => 'InstaPay settings';

  @override
  String get financeInstaPaySettingsDescription =>
      'Update the transfer link and QR image shown to students.';

  @override
  String get financeInstaPayQrImage => 'Transfer QR image';

  @override
  String get financeInstaPayChangeQr => 'Choose QR image';

  @override
  String get financeInstaPayQrUnavailable =>
      'No QR image has been uploaded yet.';

  @override
  String get financeInstaPayLink => 'InstaPay link';

  @override
  String get financeInstaPayLinkRequired => 'Enter an InstaPay link.';

  @override
  String get financeInstaPayLinkTooLong =>
      'The link must be 2048 characters or fewer.';

  @override
  String get financeInstaPayLinkInvalid =>
      'Enter an InstaPay payment link from ipn.eg (the link should start with https://ipn.eg/S/...).';

  @override
  String get financeInstaPayFileNameTooLong =>
      'The image file name is too long.';

  @override
  String get financeInstaPaySave => 'Save settings';

  @override
  String get financeInstaPaySaved => 'InstaPay settings saved.';

  @override
  String get teacherFinanceTitle => 'Collections and commissions';

  @override
  String get teacherFinanceCollectionsTab => 'Collections';

  @override
  String get teacherFinanceCommissionsTab => 'Commissions';

  @override
  String get financeSuccessfulPayments => 'Successful payments';

  @override
  String get financeTransactionsCount => 'Transaction count';

  @override
  String get financePendingAmount => 'Pending amount';

  @override
  String get financeReviewAmount => 'Under review';

  @override
  String get financeOutstandingDebtAmount => 'Outstanding debts';

  @override
  String get financeFailedOrRefunded => 'Failed or refunded';

  @override
  String get financePaymentMethods => 'By payment method and type';

  @override
  String get financeTransactionsTitle => 'Monthly transactions';

  @override
  String get financeDebtsTitle => 'Outstanding debts';

  @override
  String get financeCommissionsTotalAmount => 'Total commission';

  @override
  String get financeCommissionsSettledAmount => 'Settled';

  @override
  String get financeCommissionsOutstandingAmount => 'Remaining to settle';

  @override
  String get financeCommissionsEmptyTitle => 'No commissions for this period';

  @override
  String get financeTransactionsEmpty =>
      'No transactions for the selected period.';

  @override
  String get financeDebtsEmpty => 'No debts for the selected period.';

  @override
  String get financePaymentStatusRefunded => 'Refunded';

  @override
  String get financeCommissionStatusSettled => 'Settled';

  @override
  String get financeCommissionStatusPending => 'Unsettled';

  @override
  String get financePaymentMethodCash => 'Cash';

  @override
  String get financePaymentMethodInstaPay => 'InstaPay';

  @override
  String get financePaymentMethodPaymob => 'Paymob';

  @override
  String get financePaymentMethodOther => 'Other method';

  @override
  String get financePreviousMonth => 'Previous month';

  @override
  String get financeNextMonth => 'Next month';

  @override
  String get pendingPaymobReviews => 'Pending Paymob reviews';

  @override
  String get workspaceRetry => 'Try again';

  @override
  String get noTeacherSpaces =>
      'No teacher workspaces are linked to your account.';

  @override
  String get noCenters => 'No centers are linked to your account.';

  @override
  String get assistantDashboardUnavailable =>
      'Work summary will appear when dashboard data is provided by the service.';

  @override
  String get studentDashboardUnavailable =>
      'Student summary will appear when dashboard data is provided by the service.';

  @override
  String get studentWelcomeBack => 'Welcome back';

  @override
  String get studentProfileImage => 'Student profile image';

  @override
  String get studentTodaySchedule => 'Today\'s sessions';

  @override
  String get studentNoSessionsToday => 'There are no sessions scheduled today.';

  @override
  String get studentOfflineData =>
      'Showing saved data; it may not include the latest updates.';

  @override
  String get studentOfflineCopy => 'Saved copy';

  @override
  String get studentOfflineActionsDisabled =>
      'You’re offline. Your saved student card is available; other services need an internet connection.';

  @override
  String get studentOfflineNoSavedCard =>
      'There is no saved student card yet. Connect to the internet once to make it available offline.';

  @override
  String get studentRetryConnection => 'Reconnect';

  @override
  String get studentSessionRemaining => 'Time remaining in the current session';

  @override
  String get studentEnrollments => 'My requests and groups';

  @override
  String get studentIdCardTitle => 'Smart Student\nID Pass Card';

  @override
  String studentNumber(String id) {
    return 'Student ID · $id';
  }

  @override
  String get studentIdCardFlipHint => 'Tap the card to show your attendance QR';

  @override
  String get studentAttendanceQrTitle => 'Attendance QR code';

  @override
  String get studentAttendanceQrHint =>
      'Show this code to your teacher to record attendance.';

  @override
  String get roleMore => 'More';

  @override
  String get onboardingFallbackTitle => 'Setup could not be opened';

  @override
  String get onboardingFallbackDescription =>
      'Sign out, then sign in again to continue.';

  @override
  String get authLogout => 'Sign out';

  @override
  String get sessionsTitle => 'Devices and sessions';

  @override
  String get sessionsRefresh => 'Refresh sessions';

  @override
  String get sessionsCurrentDevice => 'This device';

  @override
  String get sessionsOtherDevice => 'Other device';

  @override
  String get sessionsCreatedAt => 'Signed in';

  @override
  String get sessionsLastActive => 'Last active';

  @override
  String get sessionsLogoutCurrent => 'Sign out from this device';

  @override
  String get sessionsLogoutAll => 'Sign out from all devices';

  @override
  String get sessionsRevoke => 'Sign out this device';

  @override
  String get sessionsEmpty => 'No active sessions were found.';

  @override
  String get sessionsLogoutCurrentTitle => 'Sign out from this device?';

  @override
  String get sessionsLogoutCurrentBody =>
      'You will need to sign in again to use this device.';

  @override
  String get sessionsLogoutAllTitle => 'Sign out from all devices?';

  @override
  String get sessionsLogoutAllBody =>
      'This will end your account sessions on every device.';

  @override
  String get sessionsRevokeTitle => 'Sign out this device?';

  @override
  String get sessionsRevokeBody => 'This device will need to sign in again.';

  @override
  String get sessionsConfirm => 'Sign out';

  @override
  String get sessionsCancel => 'Cancel';

  @override
  String get authForgotPassword => 'Forgot password?';

  @override
  String get passwordResetTitle => 'Reset your password';

  @override
  String get passwordResetSubtitle =>
      'Enter your account email to receive a one-time code.';

  @override
  String get passwordResetSendCode => 'Send verification code';

  @override
  String get passwordResetCodeSent =>
      'A verification code was sent to your email.';

  @override
  String get passwordResetVerifyCode => 'Verify code';

  @override
  String get passwordResetNewPassword => 'Create a new password';

  @override
  String get passwordResetSave => 'Save new password';

  @override
  String get passwordChangeTitle => 'Change password';

  @override
  String get passwordSetTitle => 'Set your password';

  @override
  String get passwordCurrentPassword => 'Current password';

  @override
  String get passwordConfirmNew => 'Confirm new password';

  @override
  String get passwordMissingDigit => 'Add at least one number.';

  @override
  String get passwordTooShort => 'Use at least 6 characters.';

  @override
  String get passwordMismatch => 'Passwords do not match.';

  @override
  String get passwordMustDiffer =>
      'Choose a password different from the current one.';

  @override
  String get passwordResetSuccess =>
      'Your password was updated. Sign in with the new password.';

  @override
  String get passwordUpdateSuccess => 'Your password was updated.';

  @override
  String get passwordResetBackToLogin => 'Back to sign in';

  @override
  String get passwordCodeExpires => 'Code expires in';

  @override
  String get passwordResendIn => 'You can request another code in';

  @override
  String get passwordResend => 'Send another code';

  @override
  String get passwordOtp => '6-digit verification code';

  @override
  String get passwordDone => 'Done';

  @override
  String get teacherRequestTitle => 'Join as a teacher';

  @override
  String get teacherRequestSubtitle =>
      'Verify your email and share your request QR with a teacher for review.';

  @override
  String get teacherRequestSubject => 'Teaching subject';

  @override
  String get teacherRequestNote => 'Additional note';

  @override
  String get teacherRequestNoteOptional => 'Optional — up to 300 characters';

  @override
  String get teacherRequestSubmit => 'Send verification code';

  @override
  String get teacherRequestOtpTitle => 'Verify your email';

  @override
  String get teacherRequestOtpSubtitle =>
      'Enter the 6-digit code sent to your email.';

  @override
  String get teacherRequestVerify => 'Verify and create QR';

  @override
  String get teacherRequestResend => 'Send another code';

  @override
  String get teacherRequestCodeExpired =>
      'This code has expired. Request a new one to continue.';

  @override
  String get teacherRequestQrTitle => 'Your request QR';

  @override
  String get teacherRequestQrSubtitle =>
      'Show this QR to a teacher. It can only be used once and expires soon.';

  @override
  String get teacherRequestQrExpires => 'QR expires in';

  @override
  String get teacherRequestRefreshStatus => 'Refresh request status';

  @override
  String get teacherRequestStatusUnknown => 'Status not checked yet';

  @override
  String get teacherRequestStatusPending => 'Under review';

  @override
  String get teacherRequestStatusApproved => 'Request approved';

  @override
  String get teacherRequestStatusRejected => 'Request declined';

  @override
  String get teacherRequestStatusExpired => 'Request expired';

  @override
  String get teacherRequestDecisionNote => 'Review note';

  @override
  String get teacherRequestScannerTitle => 'Review teacher request';

  @override
  String get teacherRequestScannerSubtitle =>
      'Scan the request QR to review its details before deciding.';

  @override
  String get teacherRequestScannerHint => 'Center the QR inside the frame';

  @override
  String get teacherRequestScanAgain => 'Scan another QR';

  @override
  String get teacherRequestPreviewTitle => 'Request details';

  @override
  String get teacherRequestApprove => 'Approve';

  @override
  String get teacherRequestReject => 'Decline';

  @override
  String get teacherRequestReason => 'Reason (optional)';

  @override
  String get teacherRequestReasonHint => 'Add a short note for the applicant';

  @override
  String get teacherRequestApproveSuccess =>
      'The teacher request was approved.';

  @override
  String get teacherRequestRejectSuccess => 'The teacher request was declined.';

  @override
  String get teacherRequestInvalidQr =>
      'This QR code is not a valid teacher request.';

  @override
  String get teacherRequestCameraUnavailable =>
      'Camera access is unavailable. Check camera permission and try again.';

  @override
  String get teacherRequestScanEntry => 'Review teacher request QR';

  @override
  String get teacherRequestBackToLogin => 'Back to sign in';

  @override
  String get teacherRequestEditDetails => 'Edit request details';

  @override
  String get teacherRequestCheckingStatus => 'Checking the request status…';

  @override
  String get teacherRequestLoginPrompt => 'Applying to teach?';

  @override
  String get teacherRequestEntry => 'Teacher request';

  @override
  String get teacherRequestHomeDescription =>
      'Scan an applicant’s one-time QR to review their teaching request.';

  @override
  String get dashboardBrand => 'Smart Teacher';

  @override
  String get teacherRequestCancel => 'Cancel';

  @override
  String get teacherRequestToggleTorch => 'Toggle flashlight';

  @override
  String get outstandingDebtCount => 'Outstanding debts';

  @override
  String get moreWorkspaceSettings => 'Teacher workspace settings';

  @override
  String get moreWorkspaceSection => 'Learning workspace';

  @override
  String get moreAccountSection => 'Account';

  @override
  String get moreSecuritySection => 'Security and devices';

  @override
  String get moreWorkspaceSettingsSubtitle =>
      'Visibility, join requests, and group administration';

  @override
  String get moreWorkspaceSwitchSubtitle =>
      'Switch the active teaching workspace';

  @override
  String get morePasswordSubtitle =>
      'Change your password and secure your account';

  @override
  String get moreAssistantTeam => 'Assistant team';

  @override
  String get moreAssistantTeamSubtitle =>
      'Invite assistants and manage their access';

  @override
  String get moreAttendanceSettings => 'Attendance settings';

  @override
  String get moreAttendanceSettingsSubtitle =>
      'Attendance method and scan options';

  @override
  String get moreCenters => 'Centers';

  @override
  String get moreCentersSubtitle => 'Learning spaces linked to your account';

  @override
  String get moreDeviceSecurity => 'Devices and security';

  @override
  String get moreDeviceSecuritySubtitle =>
      'Active sessions and account security';

  @override
  String get moreLogout => 'Sign out';

  @override
  String get workspaceSettingsTitle => 'Teacher workspace settings';

  @override
  String get workspaceListedInSearch => 'List the teacher workspace in search';

  @override
  String get workspaceAutoApproveJoins => 'Automatically approve join requests';

  @override
  String get workspaceAutoApproveGroupAdmins =>
      'Automatically approve group administrator changes';

  @override
  String get workspaceSave => 'Save changes';

  @override
  String get workspaceSaved => 'Workspace settings saved.';

  @override
  String get teacherProfileTitle => 'Teacher profile';

  @override
  String get teacherProfileDescription =>
      'Update your name and teaching subject for this workspace.';

  @override
  String get teacherProfileName => 'Teacher name';

  @override
  String get teacherProfileSubject => 'Teaching subject';

  @override
  String get teacherProfileSaved => 'Teacher profile updated.';

  @override
  String get teacherProfileNameRequired => 'Enter the teacher name.';

  @override
  String get teacherProfileNameLimit => 'Name must be 150 characters or fewer.';

  @override
  String get teacherProfileSubjectRequired => 'Enter the teaching subject.';

  @override
  String get teacherProfileSubjectLimit =>
      'Subject must be 100 characters or fewer.';

  @override
  String get teamTitle => 'Assistant team';

  @override
  String get teamAddAssistant => 'Add assistant';

  @override
  String get teamEmpty => 'There are no assistants in this workspace yet.';

  @override
  String get teamFullName => 'Assistant name';

  @override
  String get teamEmail => 'Assistant email';

  @override
  String get teamCreate => 'Send invitation';

  @override
  String get teamCreated => 'Assistant invitation sent.';

  @override
  String get teamExistingAccount =>
      'This account already exists and was linked to the workspace.';

  @override
  String get teamPendingActivation => 'Waiting for account activation';

  @override
  String get teamActive => 'Active';

  @override
  String get teamSuspended => 'Suspended';

  @override
  String get teamFinancialDelegation => 'Financial delegation';

  @override
  String get teamNotDelegated => 'Not delegated';

  @override
  String get teamResendWelcome => 'Resend activation message';

  @override
  String get teamSuspend => 'Suspend assistant';

  @override
  String get teamActivate => 'Activate assistant';

  @override
  String get teamRemove => 'Remove assistant';

  @override
  String get teamRemoveConfirm =>
      'Remove this assistant from the teacher workspace?';

  @override
  String get teamActionSuccess => 'Assistant details updated.';

  @override
  String get teamManageCenters => 'Manage centers';

  @override
  String get teamNoAssignedCenters => 'No center assigned';

  @override
  String teamAdditionalCenters(int count) {
    return '+$count more centers';
  }

  @override
  String get assistantCentersTitle => 'Assistant center access';

  @override
  String get assistantCentersDescription =>
      'Choose which centers this assistant can work in.';

  @override
  String assistantSelectedCentersCount(int count) {
    return '$count centers selected';
  }

  @override
  String get assistantCentersEmpty =>
      'No centers are linked to this teacher workspace.';

  @override
  String get assistantCentersSave => 'Save changes';

  @override
  String get assistantCentersSaved => 'Assistant center access updated.';

  @override
  String get centerDashboardFilter => 'Filter teacher dashboard by center';

  @override
  String get allCenters => 'All centers';

  @override
  String get teamCancel => 'Cancel';

  @override
  String get attendanceScannerTitle => 'Scan student attendance';

  @override
  String get attendanceScannerSubtitle =>
      'Scan the QR code on a student card to record attendance for a current session.';

  @override
  String get attendanceManualFallback =>
      'Or enter the student card code manually';

  @override
  String get attendanceStudentCodeLabel => 'Student code';

  @override
  String get attendanceStudentCodeHint =>
      'Enter the code contained in the student card QR';

  @override
  String get attendanceSubmitCode => 'Record attendance';

  @override
  String get attendanceCameraStarting => 'Starting camera…';

  @override
  String get attendanceRecorded => 'Student attendance recorded.';

  @override
  String get attendanceAlreadyRecorded =>
      'Student attendance is already recorded.';

  @override
  String get attendancePendingApproval =>
      'The student request was sent for review.';

  @override
  String get attendancePendingCompensation =>
      'A compensation attendance request was sent for review.';

  @override
  String get compensationReviewTitle => 'Compensation reviews';

  @override
  String get compensationReviewSubtitle =>
      'Review student compensation attendance requests.';

  @override
  String get compensationEmptyTitle => 'No pending requests';

  @override
  String get compensationEmptyDescription =>
      'New compensation attendance requests will appear here.';

  @override
  String get compensationFor => 'for';

  @override
  String get compensationSessionTime => 'Session time';

  @override
  String get compensationRecordedAt => 'Requested at';

  @override
  String get compensationDecisionSaved => 'The review decision was saved.';

  @override
  String get studentTimelineTitle => 'Session history';

  @override
  String get studentTimelineEmpty => 'There are no sessions in this period.';

  @override
  String get studentTimelineCancelled => 'Cancelled session';

  @override
  String get studentTimelineAttachments => 'Session files';

  @override
  String get studentWeekTitle => 'My weekly schedule';

  @override
  String get studentAttendanceStatus => 'Attendance';

  @override
  String get studentAttendanceUnknown => 'Not recorded';

  @override
  String get studentPaymentsTitle => 'Session payments';

  @override
  String get studentPaymentsOpen => 'Payment options';

  @override
  String get studentPaymentOutstanding => 'Total outstanding';

  @override
  String get studentPaymentBalance => 'Account balance';

  @override
  String get studentPaymentWallet => 'Wallet credit';

  @override
  String get studentPaymentDebts => 'Outstanding debts';

  @override
  String get studentPaymentHistory => 'Recent payments';

  @override
  String get studentPaymentType => 'Payment type';

  @override
  String get studentPaymentDebtSettlement => 'Settle debts';

  @override
  String get studentPaymentPerSession => 'Session payment';

  @override
  String get studentPaymentMonthly => 'Monthly subscription';

  @override
  String get studentPaymentAmount => 'Amount';

  @override
  String get studentPaymentInstaPay => 'Pay by InstaPay';

  @override
  String get studentPaymentMethods => 'Payment methods';

  @override
  String get studentPaymentInstaPayLink => 'Transfer link';

  @override
  String get studentPaymentInstaPayQr => 'Scan to start the transfer';

  @override
  String get studentPaymentInstaPayMisconfigured =>
      'InstaPay is not set up correctly. Ask the school owner to update the official payment link and QR code.';

  @override
  String get studentPaymentOpenInstaPay => 'Open InstaPay payment link';

  @override
  String get studentPaymentOpenInstaPayFailed =>
      'Could not open the InstaPay payment link.';

  @override
  String get studentPaymentCopyFailed => 'Could not copy the link. Try again.';

  @override
  String get studentPaymentInstaPaySteps =>
      '1. Open the link or scan the QR code and transfer the amount shown. 2. Check the recipient name and confirm the successful transfer in InstaPay. 3. Return here, attach the transfer receipt, and submit it for review. The debt stays pending until the school approves the receipt.';

  @override
  String get studentPaymentMethodInstaPay => 'InstaPay';

  @override
  String get studentPaymentMethodPaymob => 'Bank card via Paymob';

  @override
  String get studentPaymentInstaPayStepsTitle => 'Transfer steps';

  @override
  String get studentPaymentInstaPayStep1Title => 'Open InstaPay';

  @override
  String get studentPaymentInstaPayStep1Body =>
      'Tap the link or scan the QR code to start the transfer.';

  @override
  String get studentPaymentInstaPayStep2Title => 'Check the transfer details';

  @override
  String get studentPaymentInstaPayStep2Body =>
      'Send the selected amount and confirm the recipient and successful transfer in InstaPay.';

  @override
  String get studentPaymentInstaPayStep3Title =>
      'Submit the receipt for review';

  @override
  String get studentPaymentInstaPayStep3Body =>
      'Upload the receipt image here. The payment remains unapproved until the school owner reviews it.';

  @override
  String get studentPaymentQrUnavailable =>
      'Could not load the QR code. Use the transfer link instead.';

  @override
  String get studentPaymentQrTapToEnlarge => 'Tap the code to view it larger.';

  @override
  String get studentPaymentHistoryEmpty =>
      'No payments have been recorded yet.';

  @override
  String get studentPaymentHistoryShowAll => 'Show all payments';

  @override
  String get studentPaymentHistoryShowLess => 'Show the latest 3 payments';

  @override
  String get studentPaymentNoInstaPay =>
      'InstaPay transfer details are unavailable for this account.';

  @override
  String get studentPaymentNoMethods =>
      'No payment methods are available for this account right now.';

  @override
  String get studentPaymentNoPayableOptions =>
      'No payment types are available for this session.';

  @override
  String get studentPaymentReceipt => 'Transfer receipt';

  @override
  String get studentPaymentPickReceipt => 'Choose receipt image';

  @override
  String get studentPaymentReceiptPickHint =>
      'After completing the transfer, attach its receipt image to enable submission.';

  @override
  String get studentPaymentCamera => 'Take a photo';

  @override
  String get studentPaymentGallery => 'Choose from gallery';

  @override
  String get studentPaymentReceiptTooLarge =>
      'The image is larger than 10 MiB.';

  @override
  String get studentPaymentReceiptInvalid =>
      'Choose a JPG, PNG, or WebP image.';

  @override
  String get studentPaymentSubmitReceipt => 'Submit receipt for review';

  @override
  String get studentPaymentSubmitted => 'Receipt submitted for teacher review.';

  @override
  String get studentPaymentSubscription => 'Monthly subscription';

  @override
  String get studentPaymentStatusPending => 'Pending review';

  @override
  String get studentPaymentStatusSuccessful => 'Completed';

  @override
  String get studentPaymentStatusFailed => 'Failed';

  @override
  String get studentPaymentStatusOther => 'Payment status';

  @override
  String get studentPaymentPaymob => 'Pay by Paymob';

  @override
  String get studentPaymentPaymobUnavailable =>
      'Paymob is not enabled in this app build. Use InstaPay or ask the administrator to enable Paymob.';

  @override
  String get studentPaymentPaymobCheckout => 'Pay with Paymob in the app';

  @override
  String get studentPaymentPaymobCard => 'Bank card (VPC)';

  @override
  String get studentPaymentPaymobOnline => 'Online payment (UIG)';

  @override
  String get studentPaymentPaymobCash => 'Cash payment (Paymob)';

  @override
  String get studentPaymentPaymobSuccessTitle => 'Payment successful';

  @override
  String studentPaymentPaymobSuccessMessage(String amount, String currency) {
    return 'Your payment of $amount $currency is confirmed.';
  }

  @override
  String get studentPaymentPaymobContinue => 'Back to payments';

  @override
  String get studentPaymentPaymobFailed =>
      'The payment did not complete. You can try again.';

  @override
  String get studentPaymentPaymobKeysMissing =>
      'Checkout could not be started. Try again or use InstaPay.';

  @override
  String get studentPaymentPaymobOpenFailed =>
      'Could not open Paymob checkout.';

  @override
  String get studentPaymentPaymobPending =>
      'Payment status will update after Paymob confirms it.';

  @override
  String get attendanceScanCompleted => 'Student card scanned.';

  @override
  String get attendanceReviewCardTitle => 'Review attendance';

  @override
  String get attendanceStudentActive => 'Student is active';

  @override
  String get attendanceStudentWalkIn =>
      'Student is not enrolled with this teacher';

  @override
  String get attendanceStudentStatus => 'Membership status';

  @override
  String get attendanceCenterContext => 'Current center';

  @override
  String get attendanceSessionGroup => 'Group';

  @override
  String get attendanceStudentScanTitle => 'Record student attendance';

  @override
  String get attendanceStudentScanSubtitle =>
      'Scan the attendance QR shown by the teacher. Location must be enabled to verify you are at the center.';

  @override
  String get attendanceStudentManualFallback =>
      'Or enter attendance QR data manually';

  @override
  String get attendanceStudentPayloadLabel => 'QR payload';

  @override
  String get attendanceStudentPayloadHint =>
      'Paste the copied attendance QR payload';

  @override
  String get attendanceStudentPayloadInvalid =>
      'QR data is invalid. Scan the official code or paste its full value.';

  @override
  String get attendanceLocationServiceRequired =>
      'Enable location services to record attendance.';

  @override
  String get attendanceLocationPermissionRequired =>
      'Allow precise location access to record attendance.';

  @override
  String get attendanceDisplayQrTitle => 'Rotating attendance QR';

  @override
  String get attendanceShowDisplayQr => 'Show attendance QR to students';

  @override
  String get attendanceDisplayQrRefresh => 'Refresh code';

  @override
  String get attendanceDisplayQrUnavailable =>
      'Attendance code could not be loaded. Check the settings and retry.';

  @override
  String attendanceDisplayQrExpires(int seconds) {
    return 'Code refreshes in $seconds seconds';
  }

  @override
  String get attendanceCurrentGroup => 'Current group';

  @override
  String attendanceAbsencesCount(int count) {
    return 'Consecutive absences: $count';
  }

  @override
  String get attendancePendingJoinExists =>
      'The student already has a join request under review.';

  @override
  String get attendanceChooseSession =>
      'Choose the group to record attendance for';

  @override
  String get attendanceWillBeCompensation =>
      'This attendance will be recorded as compensation for an earlier session.';

  @override
  String get attendanceHasCompensableSession =>
      'The student has an earlier session eligible for compensation.';

  @override
  String get attendanceAlreadyRecordedPreview =>
      'Attendance is already recorded for this session.';

  @override
  String get attendanceNoSessionAvailable =>
      'There is no session in progress right now.';

  @override
  String get attendanceConfirmScan => 'Accept attendance';

  @override
  String get attendanceRejectScan => 'Reject scan';

  @override
  String get attendanceScanRejected =>
      'Scan rejected. No attendance was recorded.';

  @override
  String get attendanceScanAccepted => 'Attendance recording approved.';

  @override
  String get attendanceReviewUnavailable =>
      'Attendance could not be confirmed. Scan the card again to review it.';

  @override
  String get attendanceCompensationDecision => 'Compensation session decision';

  @override
  String get attendanceApproveCompensation => 'Approve compensation';

  @override
  String get attendanceRejectCompensation => 'Reject compensation';

  @override
  String get attendanceConfirmCompensationDecision =>
      'Approve this student\'s compensation attendance?';

  @override
  String get attendanceCompensationResolved => 'Compensation decision saved.';

  @override
  String get attendanceSettingsTitle => 'Attendance settings';

  @override
  String get attendanceGeofenceTitle => 'Attendance location range';

  @override
  String get attendanceGeofenceDescription =>
      'Self-scan checks the center location and range linked to the active session. Set the radius for each center.';

  @override
  String get attendanceGeofenceNoCenters =>
      'There are no linked centers to show a location range for.';

  @override
  String get attendanceGeofenceManage => 'Manage centers and location ranges';

  @override
  String attendanceGeofenceRadius(int meters) {
    return 'Check-in range: $meters m';
  }

  @override
  String get attendanceSessionRecords => 'Session attendance';

  @override
  String get attendanceSessionRecordsEmpty =>
      'There are no attendance records for this session yet.';

  @override
  String get attendanceManualEntry => 'Record manually';

  @override
  String get attendanceManualChooseStudent =>
      'Choose a student to record attendance';

  @override
  String get attendanceManualSearch => 'Search students';

  @override
  String get attendanceManualNoStudents =>
      'No active students found in this group.';

  @override
  String get attendanceManualConfirmTitle => 'Confirm manual attendance';

  @override
  String attendanceManualConfirmBody(Object studentName) {
    return 'Record attendance for $studentName?';
  }

  @override
  String get attendanceManualReason => 'Correction reason';

  @override
  String get attendanceManualReasonRequired =>
      'Enter a reason to correct attendance after the session.';

  @override
  String get attendanceManualRecorded => 'Manual attendance was recorded.';

  @override
  String get attendanceManualAlreadyRecorded =>
      'Attendance was already recorded for this student.';

  @override
  String get attendanceManualFailed =>
      'Manual attendance could not be recorded.';

  @override
  String get attendanceStatusPresent => 'Present';

  @override
  String get attendanceStatusAbsent => 'Absent';

  @override
  String get attendanceStatusPendingCompensation =>
      'Compensation pending review';

  @override
  String get attendanceStatusRejected => 'Rejected';

  @override
  String get attendanceMethodSelfScan => 'Student scan';

  @override
  String get attendanceMethodAdminScan => 'Group-admin scan';

  @override
  String get attendanceMethodManual => 'Manual entry';

  @override
  String get attendanceMethodSystem => 'System';

  @override
  String get groupAdminsTitle => 'Group admins';

  @override
  String get groupAdminsDescription =>
      'A group can have up to two students assigned to manage attendance during a session.';

  @override
  String get groupAdminsEmpty => 'No admins are assigned to this group.';

  @override
  String get groupAdminsLimitReached =>
      'This group has reached its limit of two student admins.';

  @override
  String get groupAdminAppoint => 'Appoint a student admin';

  @override
  String get groupAdminRemove => 'Remove group admin';

  @override
  String groupAdminConfirmRemove(String name) {
    return 'Remove $name from this group\'s admins?';
  }

  @override
  String get groupAdminChangeApplied => 'Group admins were updated.';

  @override
  String get groupAdminChangePending =>
      'The request was sent to the teacher for approval.';

  @override
  String get groupAdminChooseStudent => 'Choose a student from this group';

  @override
  String get groupAdminLoadMoreStudents =>
      'Load more students to choose an admin.';

  @override
  String get groupAdminNoEligibleStudents =>
      'There are no active students available to appoint.';

  @override
  String get groupAdminRequestsTitle => 'Group-admin requests';

  @override
  String get groupAdminRequestsSubtitle =>
      'Review assistant requests to appoint or remove a group admin.';

  @override
  String get groupAdminRequestFilter => 'Request status';

  @override
  String get groupAdminRequestAll => 'All statuses';

  @override
  String get groupAdminRequestPending => 'Pending';

  @override
  String get groupAdminRequestApproved => 'Approved';

  @override
  String get groupAdminRequestRejected => 'Rejected';

  @override
  String get groupAdminRequestsEmpty =>
      'There are no requests with this status.';

  @override
  String get groupAdminApproveRequest => 'Approve';

  @override
  String groupAdminConfirmApprove(String name) {
    return 'Approve the request affecting $name?';
  }

  @override
  String get groupAdminRejectRequest => 'Reject request';

  @override
  String get groupAdminRejectNote => 'Rejection note (optional)';

  @override
  String get groupAdminRejectNoteHint => 'Enter a short reason for rejection';

  @override
  String get groupAdminRequestDecisionSaved =>
      'The request decision was saved.';

  @override
  String get groupAdminRequestedBy => 'Requested by';

  @override
  String get groupAdminUnknownRequester => 'Unknown';

  @override
  String get groupAdminDecisionNote => 'Decision note';

  @override
  String get groupAdminRequestAppoint => 'Appoint admin';

  @override
  String get groupAdminRequestRemove => 'Remove admin';

  @override
  String get groupAdminAttendanceOpen => 'Record group attendance';

  @override
  String get groupAdminAttendanceTitle => 'Group attendance';

  @override
  String get groupAdminAttendanceSubtitle =>
      'Scan a student card in your group. Your location is used to check the center range.';

  @override
  String get groupAdminSessionActive => 'Current session';

  @override
  String get groupAdminSessionAttendance => 'Recorded attendance';

  @override
  String get groupAdminSessionAttendanceEmpty => 'No attendance records yet.';

  @override
  String get groupAdminManualQrFallback => 'Enter a student card code manually';

  @override
  String get groupAdminManualQrHint =>
      'Type or paste the code from the student card';

  @override
  String get groupAdminSubmitScan => 'Record attendance';

  @override
  String get groupAdminNoGroupAccess =>
      'You are not assigned as a group admin.';

  @override
  String get groupAdminNoActiveSession =>
      'There is no active session for your group right now.';

  @override
  String get groupAdminMyGroup => 'My group';

  @override
  String get groupAdminStudentScanned => 'Student card verified';

  @override
  String groupAdminStudentId(String id) {
    return 'Student ID: $id';
  }

  @override
  String get attendanceMode => 'Attendance method';

  @override
  String get attendanceStaticQr => 'Static QR code';

  @override
  String get attendanceDynamicQr => 'On-screen QR code';

  @override
  String get attendanceAdminOnly => 'Administrator only';

  @override
  String get attendanceRejectMock => 'Reject mock locations';

  @override
  String get attendanceAutoRegister =>
      'Automatically register attendance after scanning';

  @override
  String get attendanceAutoApproveAdmin =>
      'Automatically approve group administrator scans';

  @override
  String get attendanceSave => 'Save attendance settings';

  @override
  String get attendanceSaved => 'Attendance settings saved.';

  @override
  String get attendanceStaticCode => 'Static attendance code';

  @override
  String get attendanceRevealCode => 'Show code';

  @override
  String get attendanceHideCode => 'Hide code';

  @override
  String get attendanceRegenerateCode => 'Regenerate attendance code';

  @override
  String get attendanceRegenerateConfirm =>
      'The current code will stop working. Issue a new code?';

  @override
  String get attendanceCodeRegenerated => 'A new attendance code was issued.';

  @override
  String get centersTitle => 'Linked centers';

  @override
  String get centersEmpty =>
      'There are no centers linked to your account right now.';

  @override
  String get centerOwner => 'Center owner';

  @override
  String get centerTeacher => 'Learning space';

  @override
  String get centerGeofenceRadius => 'Attendance radius';

  @override
  String get logoutConfirmTitle => 'Sign out';

  @override
  String get logoutConfirmBody => 'Do you want to sign out on this device?';

  @override
  String get logoutConfirmAction => 'Sign out';

  @override
  String get centerHubDescription =>
      'Manage your learning spaces and center collaboration requests.';

  @override
  String get centerCreate => 'Create a center';

  @override
  String get centerAcceptInvite => 'Accept invitation';

  @override
  String get centerMyCenters => 'My centers';

  @override
  String get centerRequests => 'Join requests';

  @override
  String get centerDiscover => 'Find a center';

  @override
  String get centerSearchHint => 'Search by teacher, center, or subject';

  @override
  String get directoryTitle => 'Teacher and center directory';

  @override
  String get directorySubtitle =>
      'Explore teachers, centers, groups, and their schedules.';

  @override
  String get teacherDirectoryProfile => 'Teacher profile and groups';

  @override
  String get teacherDirectoryBrowse => 'Browse directory';

  @override
  String get teacherTimezone => 'Time zone';

  @override
  String get teacherCenters => 'Teaching centers';

  @override
  String get teacherCentersEmpty => 'No centers are listed for this teacher.';

  @override
  String get teacherGroups => 'Groups and schedules';

  @override
  String get teacherGroupsEmpty => 'No groups match this search.';

  @override
  String get teacherGradeFilter => 'Filter by grade or stage';

  @override
  String get teacherGradeFilterHint => 'For example: Preparatory 1';

  @override
  String get teacherGradeFilterClear => 'Clear grade filter';

  @override
  String get teacherSchedule => 'Weekly schedule';

  @override
  String get teacherGroupRoom => 'Room';

  @override
  String teacherGroupAvailableSeats(int count) {
    return 'Available seats: $count';
  }

  @override
  String teacherGroupDuration(int minutes) {
    return '$minutes min';
  }

  @override
  String get centerSearchNeedTwoChars =>
      'Enter at least two characters to search.';

  @override
  String get centerSearchEmpty => 'No centers match your search.';

  @override
  String get centerJoin => 'Request to join';

  @override
  String get centerJoinSuccess => 'Your center join request was sent.';

  @override
  String get centerSentRequests => 'Sent requests';

  @override
  String get centerReceivedRequests => 'Incoming requests';

  @override
  String get centerNoCenters => 'No centers are linked to your account yet.';

  @override
  String get centerNoSentRequests => 'You have not sent any join requests yet.';

  @override
  String get centerNoReceivedRequests => 'There are no incoming join requests.';

  @override
  String get centerLoadMore => 'Load more';

  @override
  String get centerEdit => 'Edit center details';

  @override
  String get centerIssueInvite => 'Create a center invitation';

  @override
  String get centerInvitationCreated => 'A new invitation was issued.';

  @override
  String get centerInvitationToken => 'Invitation code';

  @override
  String get centerInvitationExpires => 'Invitation expires';

  @override
  String get centerCopyToken => 'Copy code';

  @override
  String get centerTokenCopied => 'Invitation code copied.';

  @override
  String get centerCopyFailed =>
      'Could not copy the code. Long-press it to copy manually.';

  @override
  String get centerInvitationAcceptTitle => 'Accept a center invitation';

  @override
  String get centerInvitationTokenLabel => 'Invitation code';

  @override
  String get centerInvitationAccepted =>
      'The center is now linked to your account.';

  @override
  String get centerCreateTitle => 'Center details';

  @override
  String get centerEditTitle => 'Edit center details';

  @override
  String get centerName => 'Center name';

  @override
  String get centerAddressLabel => 'Address';

  @override
  String get centerLatitude => 'Latitude';

  @override
  String get centerLongitude => 'Longitude';

  @override
  String get centerRadius => 'Attendance radius in meters';

  @override
  String get centerUseCurrentLocation => 'Use my current location';

  @override
  String get centerChooseMap => 'Choose on map';

  @override
  String get centerMapTitle => 'Set center location';

  @override
  String get centerMapInstructions =>
      'Move the map and tap the desired location.';

  @override
  String get centerMapTapToSelect => 'Tap the map to select a location';

  @override
  String get centerMapChooseFirst =>
      'Choose a center location on the map or use your current location first.';

  @override
  String get centerMapConfirm => 'Use this location';

  @override
  String get centerMapAttribution => '© OpenStreetMap contributors';

  @override
  String get centerLocationPermission =>
      'Location permission is needed to set the center coordinates.';

  @override
  String get centerLocationUnavailable =>
      'Could not determine your location. Enter coordinates manually.';

  @override
  String get centerSaved => 'Center created.';

  @override
  String get centerUpdated => 'Center details updated.';

  @override
  String get centerRadiusRange => 'Enter a value from 10 to 500 meters.';

  @override
  String get centerLatitudeRange => 'Latitude must be between -90 and 90.';

  @override
  String get centerLongitudeRange => 'Longitude must be between -180 and 180.';

  @override
  String get centerRequestPending => 'Under review';

  @override
  String get centerRequestApproved => 'Approved';

  @override
  String get centerRequestRejected => 'Rejected';

  @override
  String get centerRequestCancelled => 'Cancelled';

  @override
  String get centerResend => 'Resend request';

  @override
  String get centerCancelRequest => 'Cancel request';

  @override
  String get centerApprove => 'Approve request';

  @override
  String get centerReject => 'Reject request';

  @override
  String get centerRejectReasonTitle => 'Reason for rejection (optional)';

  @override
  String get centerRejectReasonHint =>
      'Add a short reason, up to 300 characters.';

  @override
  String get centerResendSuccess => 'The request was sent again.';

  @override
  String get centerCancelSuccess => 'The request was cancelled.';

  @override
  String get centerApproveSuccess => 'The join request was approved.';

  @override
  String get centerRejectSuccess => 'The join request was rejected.';

  @override
  String get centerConfirmApprove => 'Approve this teacher\'s request to join?';

  @override
  String get centerConfirmCancel => 'Cancel this join request?';

  @override
  String get centerTeacherSubject => 'Subject';

  @override
  String get adminWorkspaceSubtitle =>
      'Manage teachers, centers, and requests in one place.';

  @override
  String get adminCreateTeacher => 'Add teacher';

  @override
  String get adminCreateCenter => 'Create center';

  @override
  String get adminLinkTeacher => 'Link teacher to center';

  @override
  String get adminTeacherFullName => 'Teacher full name';

  @override
  String get adminTeacherEmail => 'Email address';

  @override
  String get adminTeacherTimeZone => 'Time zone (optional)';

  @override
  String get adminCenterName => 'Center name';

  @override
  String get adminOwnerTeacher => 'Center owner';

  @override
  String get adminCenterAddress => 'Address (optional)';

  @override
  String get adminCenterRadius => 'Attendance radius in meters';

  @override
  String get adminSelectLocation => 'Choose location on map';

  @override
  String get adminLocationRequired => 'Choose the center location on the map.';

  @override
  String get adminSearchDirectory => 'Search teachers or centers';

  @override
  String get adminDirectoryHint =>
      'Search for a teacher or center by name (at least two characters).';

  @override
  String get adminDirectoryVisibilityNote =>
      'Lists include all teachers and centers registered on the platform.';

  @override
  String get adminNoDirectoryResults => 'No matching results.';

  @override
  String get adminNoRequests => 'No requests in this status.';

  @override
  String get adminRequestsAll => 'All';

  @override
  String get adminRequestsPending => 'Pending';

  @override
  String get adminRequestsApproved => 'Approved';

  @override
  String get adminRequestsRejected => 'Rejected';

  @override
  String get adminRequestsExpired => 'Expired';

  @override
  String get adminRequestSubmitted => 'Submitted';

  @override
  String get adminRequestNote => 'Teacher note';

  @override
  String get adminApproveTeacher => 'Approve teacher';

  @override
  String get adminRejectTeacher => 'Reject request';

  @override
  String get adminConfirmApprove =>
      'This creates the teacher account and emails activation details. Continue?';

  @override
  String get adminRejectReason => 'Reason for rejection (optional)';

  @override
  String get adminRejectReasonHint => 'Add a short reason for the teacher.';

  @override
  String get adminTeacherCreated => 'Teacher account created.';

  @override
  String get adminCenterCreated => 'Center created and linked to the teacher.';

  @override
  String get adminTeacherApproved =>
      'Request approved and teacher account created.';

  @override
  String get adminTeacherRejected => 'Request rejected.';

  @override
  String get adminTeacherLinked => 'Teacher linked to center.';

  @override
  String get adminChooseTeacher => 'Choose a teacher from directory results';

  @override
  String get adminChooseCenter => 'Choose a center';

  @override
  String get adminRadiusDefault => 'Default radius is 50 meters';

  @override
  String get adminTeacherPickerSearch => 'Search by teacher or center name';

  @override
  String get adminTeacherAlreadyLinked =>
      'This teacher appears in the center directory.';

  @override
  String get adminReviewAction => 'Review';

  @override
  String get adminCreateCenterForTeacher =>
      'Would you like to create a center for this teacher now?';

  @override
  String get adminTeacherNameRange =>
      'Enter a name between 2 and 100 characters.';

  @override
  String get adminCenterNameRange =>
      'Enter a center name between 2 and 100 characters.';

  @override
  String get adminTeacherTimeZoneHint => 'Example: Africa/Cairo';

  @override
  String get adminAccountActivated => 'Account activated';

  @override
  String get adminAccountNeedsActivation => 'Awaiting account activation';

  @override
  String get adminTenantActive => 'Workspace active';

  @override
  String get adminTenantSuspended => 'Workspace suspended';

  @override
  String adminCenterOwnerAndTeachers(Object owner, int count) {
    return 'Owner: $owner · Active teachers: $count';
  }

  @override
  String get groupsStudentsTitle => 'Groups and students';

  @override
  String get groupsStudentsSubtitle =>
      'Manage classes, schedules, and student membership.';

  @override
  String get groupsTab => 'Groups';

  @override
  String get studentsTab => 'Students';

  @override
  String get groupCreate => 'Create group';

  @override
  String get groupEdit => 'Edit group';

  @override
  String get groupDetails => 'Group details';

  @override
  String get groupLiveSession => 'In progress now';

  @override
  String groupSessionUntil(Object time) {
    return 'Until $time';
  }

  @override
  String get groupSchedule => 'Weekly schedule';

  @override
  String get groupJoinCodes => 'Join codes';

  @override
  String get groupName => 'Group name';

  @override
  String get groupNameRequired => 'Enter a group name.';

  @override
  String get groupGrade => 'School grade';

  @override
  String get groupGradeRequired => 'Choose a school stage and grade.';

  @override
  String get groupStage => 'School stage';

  @override
  String get groupGradeNumber => 'Grade number';

  @override
  String get groupCenter => 'Center';

  @override
  String get groupCenterRequired => 'Choose a center.';

  @override
  String get groupNoCenters => 'Create or join a center before adding a group.';

  @override
  String get groupOpenCenters => 'Manage centers';

  @override
  String get groupSaved => 'Group saved.';

  @override
  String get groupRoom => 'Room (optional)';

  @override
  String get groupCapacity => 'Capacity (optional)';

  @override
  String get groupCapacityRange => 'Capacity must be between 1 and 500.';

  @override
  String get groupPerSessionPrice => 'Per-session price (optional)';

  @override
  String get groupMonthlyPrice => 'Monthly price (optional)';

  @override
  String get groupPriceInvalid =>
      'Enter a non-negative amount with up to 2 decimal places.';

  @override
  String get groupWhatsapp => 'WhatsApp group link (optional)';

  @override
  String get groupWhatsappInvalid => 'Enter a valid HTTP or HTTPS link.';

  @override
  String get groupSlotAdd => 'Add weekly session';

  @override
  String get groupSlotRemove => 'Remove session';

  @override
  String get groupSlotDuration => 'Duration in minutes';

  @override
  String get groupSlotsRequired => 'Add at least one weekly session.';

  @override
  String get groupSlotsLimit => 'A group can have up to 14 weekly sessions.';

  @override
  String get groupSlotDurationRange =>
      'Duration must be 15–480 minutes, and the session must end on the same day.';

  @override
  String get groupSlotOverlap => 'Sessions in this group cannot overlap.';

  @override
  String get groupEffectiveFrom => 'Schedule starts from';

  @override
  String get groupEffectiveFromDefault => 'Use today';

  @override
  String get groupRoomConflict =>
      'Another teacher has a session in this room. Continue anyway?';

  @override
  String get groupRoomConflictConfirm => 'Continue with room conflict';

  @override
  String get groupActive => 'Active';

  @override
  String get groupArchived => 'Archived';

  @override
  String get groupArchiveToggle => 'Keep this group active';

  @override
  String get groupNoGroups => 'No groups yet.';

  @override
  String get groupNoStudents => 'No students are enrolled in this group.';

  @override
  String groupCapacityValue(int count) {
    return 'Capacity: $count';
  }

  @override
  String get studentStatusFilter => 'Membership status';

  @override
  String get studentGroupFilter => 'Group';

  @override
  String get allItems => 'All';

  @override
  String get studentStatusActive => 'Active';

  @override
  String get studentStatusSuspended => 'Suspended';

  @override
  String get studentStatusBlacklisted => 'Blacklisted';

  @override
  String studentAbsenceCount(int count) {
    return 'Consecutive absences: $count';
  }

  @override
  String get studentNoGroup => 'No active group';

  @override
  String get studentsNoStudents => 'No students found.';

  @override
  String get studentDetails => 'Student details';

  @override
  String get studentEmail => 'Email';

  @override
  String get studentPhone => 'Phone number';

  @override
  String get studentGuardian => 'Guardian';

  @override
  String get studentGuardianPhone => 'Guardian phone';

  @override
  String studentProfileCompletion(int percentage) {
    return 'Profile completion: $percentage%';
  }

  @override
  String get studentActiveGroups => 'Active groups';

  @override
  String get studentReasonTitle => 'Reason for status change';

  @override
  String get studentReasonRequired => 'Enter a reason.';

  @override
  String get studentReasonLimit =>
      'The reason must be no more than 500 characters.';

  @override
  String get studentUnsuspend => 'Remove suspension';

  @override
  String get studentBlacklist => 'Blacklist student';

  @override
  String get studentUnblacklist => 'Remove blacklist';

  @override
  String get studentStatusUpdated => 'Student status updated.';

  @override
  String get groupJoinStatic => 'Static join code';

  @override
  String get groupJoinDynamic => 'Dynamic join code';

  @override
  String get groupJoinStaticEnabled => 'Enable static code';

  @override
  String get groupJoinDynamicEnabled => 'Enable dynamic code';

  @override
  String get groupJoinRotateStatic => 'Rotate static code';

  @override
  String get groupJoinRotateDynamic => 'Refresh dynamic code';

  @override
  String groupJoinExpires(int seconds) {
    return 'Expires in $seconds seconds';
  }

  @override
  String get groupJoinUrl => 'Join link';

  @override
  String get groupJoinSave => 'Save join code settings';

  @override
  String get groupJoinCopied => 'Copied to clipboard.';

  @override
  String get groupJoinSaved => 'Join code settings saved.';

  @override
  String get dayLabel => 'Day';

  @override
  String get daySunday => 'Sunday';

  @override
  String get dayMonday => 'Monday';

  @override
  String get dayTuesday => 'Tuesday';

  @override
  String get dayWednesday => 'Wednesday';

  @override
  String get dayThursday => 'Thursday';

  @override
  String get dayFriday => 'Friday';

  @override
  String get daySaturday => 'Saturday';

  @override
  String get stagePrimary => 'Primary';

  @override
  String get stagePreparatory => 'Preparatory';

  @override
  String get stageSecondary => 'Secondary';

  @override
  String get studentGender => 'Gender';

  @override
  String get studentBirthDate => 'Date of birth';

  @override
  String get studentGuardianRelation => 'Relationship to guardian';

  @override
  String get cancel => 'Cancel';

  @override
  String get confirm => 'Confirm';

  @override
  String get qrOpenActions => 'Open QR code actions';

  @override
  String get qrCopy => 'Copy code';

  @override
  String get qrShare => 'Share QR';

  @override
  String get qrSave => 'Save to phone';

  @override
  String get qrCopied => 'QR payload copied.';

  @override
  String get qrSaved => 'QR image saved to your photos.';

  @override
  String get qrActionFailed =>
      'Could not complete this QR action. Please try again.';

  @override
  String get qrScanInstruction => 'Scan to open or join.';

  @override
  String get groupWhatsApp => 'WhatsApp group';

  @override
  String get groupNoSchedule => 'No weekly sessions have been added yet.';

  @override
  String get linkCopy => 'Copy link';

  @override
  String get linkCopied => 'Link copied.';

  @override
  String get linkOpenFailed => 'Could not open this link.';

  @override
  String get linkCopyFailed => 'Could not copy this link.';

  @override
  String get scheduleManagementTitle => 'Schedule';

  @override
  String get scheduleManagementSubtitle =>
      'Manage one-off sessions and schedule changes.';

  @override
  String scheduleDurationSummary(int minutes) {
    return '$minutes min';
  }

  @override
  String get scheduleDateRange => 'Date range';

  @override
  String get scheduleFilterGroups => 'Group';

  @override
  String get scheduleAllGroups => 'All groups';

  @override
  String get scheduleNoGroups => 'No groups are available.';

  @override
  String get scheduleExtraSession => 'Add extra session';

  @override
  String get scheduleExtraTitle => 'Add a one-off session';

  @override
  String get scheduleRescheduleTitle => 'Reschedule session';

  @override
  String get scheduleMoveTitle => 'Move session';

  @override
  String get scheduleSessionDate => 'Session date';

  @override
  String get scheduleSessionTime => 'Start time';

  @override
  String get scheduleDurationMinutes => 'Duration in minutes';

  @override
  String get scheduleOptionalDuration => 'Duration in minutes (optional)';

  @override
  String get scheduleActionReschedule => 'Change time';

  @override
  String get scheduleActionMove => 'Move to another group';

  @override
  String get scheduleActionCancel => 'Cancel session';

  @override
  String get scheduleActionRestore => 'Restore session';

  @override
  String get scheduleSessionExtraBadge => 'Extra session';

  @override
  String get scheduleSessionModifiedBadge => 'Modified';

  @override
  String get scheduleSessionCancelledBadge => 'Cancelled';

  @override
  String get scheduleSessionCancelledReason => 'Reason';

  @override
  String get scheduleAddSuccess => 'Extra session added.';

  @override
  String get scheduleRescheduleSuccess => 'Session time updated.';

  @override
  String get scheduleMoveSuccess => 'Session moved.';

  @override
  String get scheduleCancelSuccess => 'Session cancelled.';

  @override
  String get scheduleRestoreSuccess => 'Session restored.';

  @override
  String get scheduleNoSessions => 'No sessions in this date range.';

  @override
  String get scheduleNoSessionsDescription =>
      'Try another date range or group.';

  @override
  String get scheduleLoadMore => 'Load more';

  @override
  String get scheduleBulkMenu => 'Bulk actions';

  @override
  String get scheduleBulkCancel => 'Cancel sessions in range';

  @override
  String get scheduleBulkShift => 'Shift sessions in range';

  @override
  String get scheduleBulkRange => 'Affected date range';

  @override
  String get scheduleBulkGroups => 'Groups (none selected means all groups)';

  @override
  String scheduleSelectedGroupCount(int count) {
    return '$count groups selected';
  }

  @override
  String get scheduleGroupLimit => 'Select no more than 100 groups.';

  @override
  String get scheduleShiftMinutes =>
      'Shift in minutes (negative brings sessions earlier)';

  @override
  String get scheduleCancelReason => 'Reason (optional)';

  @override
  String get scheduleCancelReasonHint => 'Up to 300 characters';

  @override
  String get scheduleDurationRequired => 'Enter a duration.';

  @override
  String get scheduleDurationRange => 'Duration must be 15–480 minutes.';

  @override
  String get scheduleDateRangeInvalid =>
      'Choose a valid range of no more than 62 days.';

  @override
  String get scheduleShiftInvalid =>
      'Enter a non-zero shift between -720 and 720 minutes.';

  @override
  String get scheduleReasonLimit => 'Reason must be 300 characters or fewer.';

  @override
  String get scheduleConfirmCancelTitle => 'Cancel this session?';

  @override
  String get scheduleConfirmCancelBody =>
      'The session will be marked cancelled. You can restore it later.';

  @override
  String get scheduleConfirmRestoreTitle => 'Restore this session?';

  @override
  String get scheduleConfirmRestoreBody =>
      'This session will return to the schedule.';

  @override
  String get scheduleConfirmBulkCancelTitle => 'Cancel sessions in this range?';

  @override
  String get scheduleConfirmBulkCancelBody =>
      'This applies to the selected groups, or all groups when none are selected.';

  @override
  String get scheduleConfirmBulkShiftTitle => 'Apply this schedule shift?';

  @override
  String get scheduleConfirmBulkShiftBody =>
      'This shifts upcoming sessions in the selected date range.';

  @override
  String get scheduleRoomConflictBody =>
      'The server found a room conflict. Continue only if you have checked and accept it.';

  @override
  String get scheduleBulkSuccess => 'Bulk schedule change completed.';

  @override
  String scheduleBulkResult(int affected, int skipped) {
    return 'Affected: $affected; skipped: $skipped.';
  }

  @override
  String get enrollmentTitle => 'Enrollments';

  @override
  String get enrollmentSubtitle =>
      'Manage group enrollment and student requests.';

  @override
  String get enrollmentStaffRequests => 'Enrollment requests';

  @override
  String get enrollmentMyRequests => 'My enrollments and requests';

  @override
  String get enrollmentRequestByCode => 'Join with a group code';

  @override
  String get enrollmentCodeDialogTitle => 'Enter group code';

  @override
  String get enrollmentCodeLabel => 'Group code';

  @override
  String get enrollmentCodeHint => 'Paste or type the code';

  @override
  String get enrollmentCodeRequired => 'Enter a group code.';

  @override
  String get enrollmentCodeLimit => 'The code must be 160 characters or fewer.';

  @override
  String get enrollmentSendRequest => 'Send request';

  @override
  String get enrollmentActiveGroups => 'Current groups';

  @override
  String get enrollmentPendingRequests => 'Your requests';

  @override
  String get enrollmentNoActiveGroups => 'You are not enrolled in a group yet.';

  @override
  String get enrollmentNoMyRequests => 'You have no enrollment requests.';

  @override
  String get enrollmentNoStaffRequests => 'No requests match this filter.';

  @override
  String get enrollmentRequestTypeJoin => 'Join';

  @override
  String get enrollmentRequestTypeTransfer => 'Transfer';

  @override
  String get enrollmentRequestStatusPending => 'Pending';

  @override
  String get enrollmentRequestStatusApproved => 'Approved';

  @override
  String get enrollmentRequestStatusRejected => 'Rejected';

  @override
  String get enrollmentRequestStatusCancelled => 'Cancelled';

  @override
  String get enrollmentFilterAll => 'All';

  @override
  String get enrollmentFilterStatus => 'Request status';

  @override
  String get enrollmentStudentName => 'Student';

  @override
  String get enrollmentTargetGroup => 'Requested group';

  @override
  String get enrollmentCurrentGroup => 'Current group';

  @override
  String get enrollmentRequestedAt => 'Requested';

  @override
  String get enrollmentApprove => 'Approve';

  @override
  String get enrollmentReject => 'Reject';

  @override
  String get enrollmentCancelRequest => 'Cancel request';

  @override
  String get enrollmentRejectTitle => 'Reject request';

  @override
  String get enrollmentRejectNote => 'Note (optional)';

  @override
  String get enrollmentRejectNoteHint => 'Up to 300 characters';

  @override
  String get enrollmentRejectNoteLimit =>
      'The note must be 300 characters or fewer.';

  @override
  String get enrollmentConfirmApproveTitle => 'Approve this request?';

  @override
  String get enrollmentConfirmApproveBody =>
      'The student will be enrolled in the requested group.';

  @override
  String get enrollmentConfirmCancelTitle => 'Cancel your request?';

  @override
  String get enrollmentConfirmCancelBody =>
      'This pending request will be withdrawn.';

  @override
  String get enrollmentRequestSent => 'Your request was sent.';

  @override
  String get enrollmentRequestCancelled => 'Your request was cancelled.';

  @override
  String get enrollmentRequestApproved => 'The student request was approved.';

  @override
  String get enrollmentRequestRejected => 'The student request was rejected.';

  @override
  String get enrollmentStudentMoved =>
      'The student was moved to the selected group.';

  @override
  String get enrollmentLoadMore => 'Load more requests';

  @override
  String get enrollmentMoveStudent => 'Move student to another group';

  @override
  String get enrollmentMoveStudentTitle => 'Choose a destination group';

  @override
  String enrollmentMoveStudentBody(String source, String target) {
    return 'Move this student from $source to $target?';
  }

  @override
  String get enrollmentMoveChooseGroup => 'Destination group';

  @override
  String get enrollmentNoCompatibleGroups =>
      'No active group is available for this student\'s grade.';

  @override
  String get enrollmentConfirmMove => 'Move student';

  @override
  String get adminFinanceTitle => 'Administration finance';

  @override
  String get adminFinanceCollectionsTab => 'Collections';

  @override
  String get adminFinancePaymobReviewsTab => 'Paymob reviews';

  @override
  String get adminFinanceCommissionsTab => 'Platform commissions';

  @override
  String get adminDashboardPendingPaymentReviews =>
      'Pending payment receipt reviews';

  @override
  String get adminDashboardPaymobReviews => 'Pending Paymob adjustments';

  @override
  String get adminDashboardOpenPaymobReviews => 'Open Paymob reviews';

  @override
  String get pendingCenterJoinRequests => 'Pending center join requests';

  @override
  String get adminFinanceProviderEvent => 'Provider event';

  @override
  String get adminFinanceTransaction => 'Transaction';

  @override
  String get adminFinanceProviderAmount => 'Provider confirmed amount';

  @override
  String get adminFinancePreviouslyRefunded => 'Previously refunded';

  @override
  String get adminFinanceApproveAdjustment => 'Approve adjustment';

  @override
  String get adminFinanceRejectAdjustment => 'Reject adjustment';

  @override
  String get adminFinanceStudentDebtAdjustment => 'Student debt adjustment';

  @override
  String get adminFinanceCommissionReversal => 'Commission reversal';

  @override
  String get adminFinanceCommissionServerValidation =>
      'The server checks the recorded commission limit.';

  @override
  String get adminFinanceDecisionNote => 'Decision note';

  @override
  String get adminFinanceDecisionNoteRequired =>
      'Enter a decision note of up to 300 characters.';

  @override
  String get adminFinanceAdjustmentAmountInvalid =>
      'Enter a valid amount with at most two decimal places.';

  @override
  String get adminFinanceNoPaymobReviews =>
      'There are no pending Paymob reviews.';

  @override
  String get adminFinanceCommissionSettings => 'Commission settings';

  @override
  String get adminFinancePerSession => 'Per-session commission (EGP)';

  @override
  String get adminFinanceMonthlySubscription =>
      'Monthly subscription commission (EGP)';

  @override
  String get adminFinanceCommissionAmountInvalid =>
      'Enter an amount from 0 to 100,000 with at most two decimal places.';

  @override
  String get adminFinanceSaveSettings => 'Save settings';

  @override
  String get adminFinanceSettingsSaved => 'Commission settings saved.';

  @override
  String get adminFinanceAdjustmentResolved => 'Paymob review resolved.';

  @override
  String get adminFinanceTeacherSummaries => 'Commission totals by teacher';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsMarkAllRead => 'Mark all read';

  @override
  String get notificationsAll => 'All';

  @override
  String get notificationsUnread => 'Unread';

  @override
  String get notificationsEmpty => 'There are no notifications yet.';

  @override
  String get notificationsNoUnread => 'There are no unread notifications.';

  @override
  String get notificationsLoadError =>
      'Could not load notifications. Check your connection and try again.';

  @override
  String get notificationsActionError =>
      'The action could not be completed. Please try again.';

  @override
  String get notificationsMarkedAllRead => 'Notifications marked as read.';

  @override
  String get notificationsShareWhatsApp => 'Share on WhatsApp';

  @override
  String get notificationsShareError =>
      'Could not share this notification on WhatsApp.';

  @override
  String get notificationsLoadMore => 'Load more';

  @override
  String get notificationsRetry => 'Retry';

  @override
  String get auditTitle => 'Audit log';

  @override
  String get auditSubtitle =>
      'Review administrative actions in the teacher workspace.';

  @override
  String get auditTargetFilter => 'Filter by affected user';

  @override
  String get auditTargetId => 'User ID (UUID)';

  @override
  String get auditInvalidTargetId => 'Enter a valid UUID.';

  @override
  String get auditClearFilter => 'Clear filter';

  @override
  String get auditApplyFilter => 'Apply';

  @override
  String get auditAllTargets => 'All affected users';

  @override
  String get auditFilteredTarget => 'Filtered by affected user';

  @override
  String get auditActor => 'Actor';

  @override
  String get auditTarget => 'Target';

  @override
  String get auditSystem => 'System';

  @override
  String get auditCreatedAt => 'Event time';

  @override
  String get auditAction => 'Action';

  @override
  String get auditReason => 'Reason';

  @override
  String get auditDetailsTitle => 'Event details';

  @override
  String get auditEmpty => 'There are no audit events.';

  @override
  String get auditLoadError =>
      'Could not load the audit log. Check your connection and try again.';

  @override
  String get auditRetry => 'Retry';

  @override
  String get auditLoadMore => 'Load more';

  @override
  String get auditLoadMoreRetry => 'Retry loading more';

  @override
  String get auditLoadMoreError =>
      'Could not load more events. Please try again.';

  @override
  String get connectivityTitle => 'Service connection';

  @override
  String get connectivityChecking => 'Checking server response';

  @override
  String get connectivityAvailable => 'Server is responding';

  @override
  String get connectivityUnavailable =>
      'Could not verify the server connection';

  @override
  String get connectivityNotChecked => 'Not checked yet';

  @override
  String connectivityLastChecked(String time) {
    return 'Last checked: $time';
  }

  @override
  String get connectivityCheckNow => 'Check now';

  @override
  String get attendancePaymentFree => 'Free session';

  @override
  String get attendancePaymentPaid => 'Session paid';

  @override
  String get attendancePaymentMonthly => 'Covered by monthly subscription';

  @override
  String get attendancePaymentWallet => 'Covered by student balance';

  @override
  String get attendancePaymentPending => 'Payment under review';

  @override
  String get attendancePaymentPartial => 'Payment incomplete';

  @override
  String get attendancePaymentUnpaid => 'Not paid yet';

  @override
  String get attendancePaymentCompensation => 'Compensation session';

  @override
  String get attendanceCollectCash => 'Collect cash';

  @override
  String get attendanceCompleteAttendance => 'Record attendance';

  @override
  String get attendanceConfirmCashPayment => 'Confirm cash received';

  @override
  String get attendanceCashReceivedConfirm =>
      'Confirm that you received the cash from the student before recording it.';

  @override
  String get attendanceCashPerSession => 'Pay for this session';

  @override
  String get attendanceCashMonthly => 'Monthly subscription';

  @override
  String get attendanceCashPaymentSuccess =>
      'Cash payment recorded. Recording attendance now.';

  @override
  String get attendancePaymentAmount => 'Amount';

  @override
  String get attendanceCashRetry =>
      'Retry payment recording with the same request ID';
}
