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
  String get teacherRequestCancel => 'Cancel';

  @override
  String get teacherRequestToggleTorch => 'Toggle flashlight';
}
