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
  String get attendanceSettingsTitle => 'Attendance settings';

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
  String get centerSearchHint => 'Search by center or subject';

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
}
