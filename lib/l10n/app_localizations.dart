import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @authFooterPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy matters'**
  String get authFooterPrivacy;

  /// No description provided for @authFooterSecure.
  ///
  /// In en, this message translates to:
  /// **'Secure sign in'**
  String get authFooterSecure;

  /// No description provided for @authFooterLearning.
  ///
  /// In en, this message translates to:
  /// **'Learn with confidence'**
  String get authFooterLearning;

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Smart Teacher ERP'**
  String get appName;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Student Registration'**
  String get register;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullName;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get email;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phoneNumber;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPassword;

  /// No description provided for @verifyOtp.
  ///
  /// In en, this message translates to:
  /// **'Verify Code'**
  String get verifyOtp;

  /// No description provided for @enterOtpCode.
  ///
  /// In en, this message translates to:
  /// **'Enter the verification code sent to your email'**
  String get enterOtpCode;

  /// No description provided for @dontHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get dontHaveAccount;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get alreadyHaveAccount;

  /// No description provided for @fieldRequired.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get fieldRequired;

  /// No description provided for @invalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Invalid email address'**
  String get invalidEmail;

  /// No description provided for @invalidPhone.
  ///
  /// In en, this message translates to:
  /// **'Invalid phone number'**
  String get invalidPhone;

  /// No description provided for @authWelcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get authWelcomeBack;

  /// No description provided for @authLoginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue to your learning workspace.'**
  String get authLoginSubtitle;

  /// No description provided for @authContinueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get authContinueWithGoogle;

  /// No description provided for @authOrContinueWith.
  ///
  /// In en, this message translates to:
  /// **'Or continue with'**
  String get authOrContinueWith;

  /// No description provided for @authNoAccount.
  ///
  /// In en, this message translates to:
  /// **'New to Smart Teacher?'**
  String get authNoAccount;

  /// No description provided for @authHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get authHaveAccount;

  /// No description provided for @authCreateAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get authCreateAccount;

  /// No description provided for @authRegisterSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Create a student account with your name and email.'**
  String get authRegisterSubtitle;

  /// No description provided for @takePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get takePhoto;

  /// No description provided for @chooseFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get chooseFromGallery;

  /// No description provided for @profileImageTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The image is larger than 5 MB. Choose a smaller image.'**
  String get profileImageTooLarge;

  /// No description provided for @profileImagePickFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the camera or photo library. Check permissions and try again.'**
  String get profileImagePickFailed;

  /// No description provided for @profileCompletionTitle.
  ///
  /// In en, this message translates to:
  /// **'Complete your profile'**
  String get profileCompletionTitle;

  /// No description provided for @profileCompletionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add the required details to continue to your account.'**
  String get profileCompletionSubtitle;

  /// No description provided for @profileCompletionProgress.
  ///
  /// In en, this message translates to:
  /// **'Profile completion'**
  String get profileCompletionProgress;

  /// No description provided for @profilePhoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Your mobile number'**
  String get profilePhoneLabel;

  /// No description provided for @profileGuardianName.
  ///
  /// In en, this message translates to:
  /// **'Guardian name'**
  String get profileGuardianName;

  /// No description provided for @profileGuardianPhone.
  ///
  /// In en, this message translates to:
  /// **'Guardian mobile number'**
  String get profileGuardianPhone;

  /// No description provided for @profileGuardianRelation.
  ///
  /// In en, this message translates to:
  /// **'Relationship to guardian'**
  String get profileGuardianRelation;

  /// No description provided for @profileGender.
  ///
  /// In en, this message translates to:
  /// **'Gender (optional)'**
  String get profileGender;

  /// No description provided for @profileDateOfBirth.
  ///
  /// In en, this message translates to:
  /// **'Date of birth (optional)'**
  String get profileDateOfBirth;

  /// No description provided for @profileSelectOption.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get profileSelectOption;

  /// No description provided for @profileMale.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get profileMale;

  /// No description provided for @profileFemale.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get profileFemale;

  /// No description provided for @profileRelationFather.
  ///
  /// In en, this message translates to:
  /// **'Father'**
  String get profileRelationFather;

  /// No description provided for @profileRelationMother.
  ///
  /// In en, this message translates to:
  /// **'Mother'**
  String get profileRelationMother;

  /// No description provided for @profileRelationBrother.
  ///
  /// In en, this message translates to:
  /// **'Brother'**
  String get profileRelationBrother;

  /// No description provided for @profileRelationSister.
  ///
  /// In en, this message translates to:
  /// **'Sister'**
  String get profileRelationSister;

  /// No description provided for @profileRelationUncle.
  ///
  /// In en, this message translates to:
  /// **'Uncle'**
  String get profileRelationUncle;

  /// No description provided for @profileRelationAunt.
  ///
  /// In en, this message translates to:
  /// **'Aunt'**
  String get profileRelationAunt;

  /// No description provided for @profileRelationGrandfather.
  ///
  /// In en, this message translates to:
  /// **'Grandfather'**
  String get profileRelationGrandfather;

  /// No description provided for @profileRelationGrandmother.
  ///
  /// In en, this message translates to:
  /// **'Grandmother'**
  String get profileRelationGrandmother;

  /// No description provided for @profileRelationOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get profileRelationOther;

  /// No description provided for @profileInvalidPhone.
  ///
  /// In en, this message translates to:
  /// **'Enter 11 digits starting with 010, 011, 012, or 015.'**
  String get profileInvalidPhone;

  /// No description provided for @profileGuardianPhoneMustDiffer.
  ///
  /// In en, this message translates to:
  /// **'The guardian number must differ from yours.'**
  String get profileGuardianPhoneMustDiffer;

  /// No description provided for @profileDateInvalid.
  ///
  /// In en, this message translates to:
  /// **'Choose a valid date within the last 100 years.'**
  String get profileDateInvalid;

  /// No description provided for @profileSaveContinue.
  ///
  /// In en, this message translates to:
  /// **'Save and continue'**
  String get profileSaveContinue;

  /// No description provided for @profileLoadRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get profileLoadRetry;

  /// No description provided for @roleDiscoveryTitle.
  ///
  /// In en, this message translates to:
  /// **'Your workspaces'**
  String get roleDiscoveryTitle;

  /// No description provided for @roleDiscoverySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a workspace assigned to your account to continue.'**
  String get roleDiscoverySubtitle;

  /// No description provided for @roleDiscoveryContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get roleDiscoveryContinue;

  /// No description provided for @roleDiscoveryNoRoles.
  ///
  /// In en, this message translates to:
  /// **'No roles are assigned to this account.'**
  String get roleDiscoveryNoRoles;

  /// No description provided for @roleDiscoveryUnsupported.
  ///
  /// In en, this message translates to:
  /// **'There is no supported workspace for this role yet.'**
  String get roleDiscoveryUnsupported;

  /// No description provided for @authAssistantAccount.
  ///
  /// In en, this message translates to:
  /// **'Assistant account?'**
  String get authAssistantAccount;

  /// No description provided for @authActivateAssistant.
  ///
  /// In en, this message translates to:
  /// **'Activate account'**
  String get authActivateAssistant;

  /// No description provided for @authActivationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the email and six-digit code sent after your first sign-in attempt.'**
  String get authActivationSubtitle;

  /// No description provided for @authOtpSent.
  ///
  /// In en, this message translates to:
  /// **'A verification code was sent to your email.'**
  String get authOtpSent;

  /// No description provided for @authStudentVerified.
  ///
  /// In en, this message translates to:
  /// **'Your account is verified. You can now sign in.'**
  String get authStudentVerified;

  /// No description provided for @authInvalidName.
  ///
  /// In en, this message translates to:
  /// **'Enter a name up to 100 characters.'**
  String get authInvalidName;

  /// No description provided for @authEmailTooLong.
  ///
  /// In en, this message translates to:
  /// **'Email must be 256 characters or fewer.'**
  String get authEmailTooLong;

  /// No description provided for @authPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter your password.'**
  String get authPasswordRequired;

  /// No description provided for @authPasswordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters.'**
  String get authPasswordTooShort;

  /// No description provided for @authPasswordNeedsDigit.
  ///
  /// In en, this message translates to:
  /// **'Password must include at least one number.'**
  String get authPasswordNeedsDigit;

  /// No description provided for @authOtpInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter all 6 digits using numbers only.'**
  String get authOtpInvalid;

  /// No description provided for @authRequestInvalid.
  ///
  /// In en, this message translates to:
  /// **'Check the information and try again.'**
  String get authRequestInvalid;

  /// No description provided for @authGenericErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t complete that'**
  String get authGenericErrorTitle;

  /// No description provided for @authLoginErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t sign you in'**
  String get authLoginErrorTitle;

  /// No description provided for @authRegisterErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t create the account'**
  String get authRegisterErrorTitle;

  /// No description provided for @authVerifyErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t verify the code'**
  String get authVerifyErrorTitle;

  /// No description provided for @authActivationErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t activate the account'**
  String get authActivationErrorTitle;

  /// No description provided for @authGoogleErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Google sign-in didn\'t work'**
  String get authGoogleErrorTitle;

  /// No description provided for @authInvalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'The email, password, or verification code is incorrect.'**
  String get authInvalidCredentials;

  /// No description provided for @authConflict.
  ///
  /// In en, this message translates to:
  /// **'This action cannot be completed for the current account state.'**
  String get authConflict;

  /// No description provided for @authUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The service is temporarily unavailable. Try again later.'**
  String get authUnavailable;

  /// No description provided for @authNetworkError.
  ///
  /// In en, this message translates to:
  /// **'Could not connect. Check your connection and try again.'**
  String get authNetworkError;

  /// No description provided for @authGenericError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get authGenericError;

  /// No description provided for @authGoogleConfigMissing.
  ///
  /// In en, this message translates to:
  /// **'Google sign-in is not configured for this build.'**
  String get authGoogleConfigMissing;

  /// No description provided for @authGoogleSignInFailed.
  ///
  /// In en, this message translates to:
  /// **'Google sign-in could not be completed. Try again.'**
  String get authGoogleSignInFailed;

  /// No description provided for @designPreview.
  ///
  /// In en, this message translates to:
  /// **'Design system preview'**
  String get designPreview;

  /// No description provided for @designPreviewDescription.
  ///
  /// In en, this message translates to:
  /// **'A sample of the shared components in light and dark themes.'**
  String get designPreviewDescription;

  /// No description provided for @designPreviewTheme.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get designPreviewTheme;

  /// No description provided for @lightTheme.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get lightTheme;

  /// No description provided for @darkTheme.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get darkTheme;

  /// No description provided for @typography.
  ///
  /// In en, this message translates to:
  /// **'Typography'**
  String get typography;

  /// No description provided for @displayStyle.
  ///
  /// In en, this message translates to:
  /// **'Display style'**
  String get displayStyle;

  /// No description provided for @headlineStyle.
  ///
  /// In en, this message translates to:
  /// **'Headline style'**
  String get headlineStyle;

  /// No description provided for @titleStyle.
  ///
  /// In en, this message translates to:
  /// **'Card title'**
  String get titleStyle;

  /// No description provided for @bodyStyle.
  ///
  /// In en, this message translates to:
  /// **'Body text'**
  String get bodyStyle;

  /// No description provided for @components.
  ///
  /// In en, this message translates to:
  /// **'Components'**
  String get components;

  /// No description provided for @fields.
  ///
  /// In en, this message translates to:
  /// **'Fields'**
  String get fields;

  /// No description provided for @previewCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Preview card'**
  String get previewCardTitle;

  /// No description provided for @previewCardBody.
  ///
  /// In en, this message translates to:
  /// **'A calm surface for presenting important information clearly.'**
  String get previewCardBody;

  /// No description provided for @previewNameHint.
  ///
  /// In en, this message translates to:
  /// **'Type a sample name'**
  String get previewNameHint;

  /// No description provided for @buttons.
  ///
  /// In en, this message translates to:
  /// **'Buttons'**
  String get buttons;

  /// No description provided for @primaryAction.
  ///
  /// In en, this message translates to:
  /// **'Primary action'**
  String get primaryAction;

  /// No description provided for @secondaryAction.
  ///
  /// In en, this message translates to:
  /// **'Secondary action'**
  String get secondaryAction;

  /// No description provided for @textAction.
  ///
  /// In en, this message translates to:
  /// **'Text action'**
  String get textAction;

  /// No description provided for @destructiveAction.
  ///
  /// In en, this message translates to:
  /// **'Destructive action'**
  String get destructiveAction;

  /// No description provided for @disabledAction.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get disabledAction;

  /// No description provided for @toggleLoading.
  ///
  /// In en, this message translates to:
  /// **'Toggle loading state'**
  String get toggleLoading;

  /// No description provided for @successStatus.
  ///
  /// In en, this message translates to:
  /// **'Complete'**
  String get successStatus;

  /// No description provided for @pendingStatus.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pendingStatus;

  /// No description provided for @errorStatus.
  ///
  /// In en, this message translates to:
  /// **'Needs review'**
  String get errorStatus;

  /// No description provided for @infoStatus.
  ///
  /// In en, this message translates to:
  /// **'Information'**
  String get infoStatus;

  /// No description provided for @showPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get showPassword;

  /// No description provided for @hidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get hidePassword;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @teacherWorkspace.
  ///
  /// In en, this message translates to:
  /// **'Teacher workspace'**
  String get teacherWorkspace;

  /// No description provided for @assistantWorkspace.
  ///
  /// In en, this message translates to:
  /// **'Assistant workspace'**
  String get assistantWorkspace;

  /// No description provided for @studentWorkspace.
  ///
  /// In en, this message translates to:
  /// **'Student workspace'**
  String get studentWorkspace;

  /// No description provided for @administratorWorkspace.
  ///
  /// In en, this message translates to:
  /// **'Administrator workspace'**
  String get administratorWorkspace;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @groups.
  ///
  /// In en, this message translates to:
  /// **'Groups'**
  String get groups;

  /// No description provided for @schedule.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get schedule;

  /// No description provided for @more.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get more;

  /// No description provided for @studentSchedule.
  ///
  /// In en, this message translates to:
  /// **'My schedule'**
  String get studentSchedule;

  /// No description provided for @studentCard.
  ///
  /// In en, this message translates to:
  /// **'My card'**
  String get studentCard;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @teachers.
  ///
  /// In en, this message translates to:
  /// **'Teachers'**
  String get teachers;

  /// No description provided for @centers.
  ///
  /// In en, this message translates to:
  /// **'Centers'**
  String get centers;

  /// No description provided for @requests.
  ///
  /// In en, this message translates to:
  /// **'Requests'**
  String get requests;

  /// No description provided for @sectionComingSoon.
  ///
  /// In en, this message translates to:
  /// **'This section will appear when its services are connected.'**
  String get sectionComingSoon;

  /// No description provided for @sessionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Devices and sessions'**
  String get sessionsTitle;

  /// No description provided for @sessionsRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh sessions'**
  String get sessionsRefresh;

  /// No description provided for @sessionsCurrentDevice.
  ///
  /// In en, this message translates to:
  /// **'This device'**
  String get sessionsCurrentDevice;

  /// No description provided for @sessionsOtherDevice.
  ///
  /// In en, this message translates to:
  /// **'Other device'**
  String get sessionsOtherDevice;

  /// No description provided for @sessionsCreatedAt.
  ///
  /// In en, this message translates to:
  /// **'Signed in'**
  String get sessionsCreatedAt;

  /// No description provided for @sessionsLastActive.
  ///
  /// In en, this message translates to:
  /// **'Last active'**
  String get sessionsLastActive;

  /// No description provided for @sessionsLogoutCurrent.
  ///
  /// In en, this message translates to:
  /// **'Sign out from this device'**
  String get sessionsLogoutCurrent;

  /// No description provided for @sessionsLogoutAll.
  ///
  /// In en, this message translates to:
  /// **'Sign out from all devices'**
  String get sessionsLogoutAll;

  /// No description provided for @sessionsRevoke.
  ///
  /// In en, this message translates to:
  /// **'Sign out this device'**
  String get sessionsRevoke;

  /// No description provided for @sessionsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No active sessions were found.'**
  String get sessionsEmpty;

  /// No description provided for @sessionsLogoutCurrentTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign out from this device?'**
  String get sessionsLogoutCurrentTitle;

  /// No description provided for @sessionsLogoutCurrentBody.
  ///
  /// In en, this message translates to:
  /// **'You will need to sign in again to use this device.'**
  String get sessionsLogoutCurrentBody;

  /// No description provided for @sessionsLogoutAllTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign out from all devices?'**
  String get sessionsLogoutAllTitle;

  /// No description provided for @sessionsLogoutAllBody.
  ///
  /// In en, this message translates to:
  /// **'This will end your account sessions on every device.'**
  String get sessionsLogoutAllBody;

  /// No description provided for @sessionsRevokeTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign out this device?'**
  String get sessionsRevokeTitle;

  /// No description provided for @sessionsRevokeBody.
  ///
  /// In en, this message translates to:
  /// **'This device will need to sign in again.'**
  String get sessionsRevokeBody;

  /// No description provided for @sessionsConfirm.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get sessionsConfirm;

  /// No description provided for @sessionsCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get sessionsCancel;

  /// No description provided for @authForgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get authForgotPassword;

  /// No description provided for @passwordResetTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset your password'**
  String get passwordResetTitle;

  /// No description provided for @passwordResetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your account email to receive a one-time code.'**
  String get passwordResetSubtitle;

  /// No description provided for @passwordResetSendCode.
  ///
  /// In en, this message translates to:
  /// **'Send verification code'**
  String get passwordResetSendCode;

  /// No description provided for @passwordResetCodeSent.
  ///
  /// In en, this message translates to:
  /// **'A verification code was sent to your email.'**
  String get passwordResetCodeSent;

  /// No description provided for @passwordResetVerifyCode.
  ///
  /// In en, this message translates to:
  /// **'Verify code'**
  String get passwordResetVerifyCode;

  /// No description provided for @passwordResetNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Create a new password'**
  String get passwordResetNewPassword;

  /// No description provided for @passwordResetSave.
  ///
  /// In en, this message translates to:
  /// **'Save new password'**
  String get passwordResetSave;

  /// No description provided for @passwordChangeTitle.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get passwordChangeTitle;

  /// No description provided for @passwordSetTitle.
  ///
  /// In en, this message translates to:
  /// **'Set your password'**
  String get passwordSetTitle;

  /// No description provided for @passwordCurrentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current password'**
  String get passwordCurrentPassword;

  /// No description provided for @passwordConfirmNew.
  ///
  /// In en, this message translates to:
  /// **'Confirm new password'**
  String get passwordConfirmNew;

  /// No description provided for @passwordMissingDigit.
  ///
  /// In en, this message translates to:
  /// **'Add at least one number.'**
  String get passwordMissingDigit;

  /// No description provided for @passwordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Use at least 6 characters.'**
  String get passwordTooShort;

  /// No description provided for @passwordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match.'**
  String get passwordMismatch;

  /// No description provided for @passwordMustDiffer.
  ///
  /// In en, this message translates to:
  /// **'Choose a password different from the current one.'**
  String get passwordMustDiffer;

  /// No description provided for @passwordResetSuccess.
  ///
  /// In en, this message translates to:
  /// **'Your password was updated. Sign in with the new password.'**
  String get passwordResetSuccess;

  /// No description provided for @passwordUpdateSuccess.
  ///
  /// In en, this message translates to:
  /// **'Your password was updated.'**
  String get passwordUpdateSuccess;

  /// No description provided for @passwordResetBackToLogin.
  ///
  /// In en, this message translates to:
  /// **'Back to sign in'**
  String get passwordResetBackToLogin;

  /// No description provided for @passwordCodeExpires.
  ///
  /// In en, this message translates to:
  /// **'Code expires in'**
  String get passwordCodeExpires;

  /// No description provided for @passwordResendIn.
  ///
  /// In en, this message translates to:
  /// **'You can request another code in'**
  String get passwordResendIn;

  /// No description provided for @passwordResend.
  ///
  /// In en, this message translates to:
  /// **'Send another code'**
  String get passwordResend;

  /// No description provided for @passwordOtp.
  ///
  /// In en, this message translates to:
  /// **'6-digit verification code'**
  String get passwordOtp;

  /// No description provided for @passwordDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get passwordDone;

  /// No description provided for @teacherRequestTitle.
  ///
  /// In en, this message translates to:
  /// **'Join as a teacher'**
  String get teacherRequestTitle;

  /// No description provided for @teacherRequestSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Verify your email and share your request QR with a teacher for review.'**
  String get teacherRequestSubtitle;

  /// No description provided for @teacherRequestSubject.
  ///
  /// In en, this message translates to:
  /// **'Teaching subject'**
  String get teacherRequestSubject;

  /// No description provided for @teacherRequestNote.
  ///
  /// In en, this message translates to:
  /// **'Additional note'**
  String get teacherRequestNote;

  /// No description provided for @teacherRequestNoteOptional.
  ///
  /// In en, this message translates to:
  /// **'Optional — up to 300 characters'**
  String get teacherRequestNoteOptional;

  /// No description provided for @teacherRequestSubmit.
  ///
  /// In en, this message translates to:
  /// **'Send verification code'**
  String get teacherRequestSubmit;

  /// No description provided for @teacherRequestOtpTitle.
  ///
  /// In en, this message translates to:
  /// **'Verify your email'**
  String get teacherRequestOtpTitle;

  /// No description provided for @teacherRequestOtpSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code sent to your email.'**
  String get teacherRequestOtpSubtitle;

  /// No description provided for @teacherRequestVerify.
  ///
  /// In en, this message translates to:
  /// **'Verify and create QR'**
  String get teacherRequestVerify;

  /// No description provided for @teacherRequestResend.
  ///
  /// In en, this message translates to:
  /// **'Send another code'**
  String get teacherRequestResend;

  /// No description provided for @teacherRequestCodeExpired.
  ///
  /// In en, this message translates to:
  /// **'This code has expired. Request a new one to continue.'**
  String get teacherRequestCodeExpired;

  /// No description provided for @teacherRequestQrTitle.
  ///
  /// In en, this message translates to:
  /// **'Your request QR'**
  String get teacherRequestQrTitle;

  /// No description provided for @teacherRequestQrSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show this QR to a teacher. It can only be used once and expires soon.'**
  String get teacherRequestQrSubtitle;

  /// No description provided for @teacherRequestQrExpires.
  ///
  /// In en, this message translates to:
  /// **'QR expires in'**
  String get teacherRequestQrExpires;

  /// No description provided for @teacherRequestRefreshStatus.
  ///
  /// In en, this message translates to:
  /// **'Refresh request status'**
  String get teacherRequestRefreshStatus;

  /// No description provided for @teacherRequestStatusUnknown.
  ///
  /// In en, this message translates to:
  /// **'Status not checked yet'**
  String get teacherRequestStatusUnknown;

  /// No description provided for @teacherRequestStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Under review'**
  String get teacherRequestStatusPending;

  /// No description provided for @teacherRequestStatusApproved.
  ///
  /// In en, this message translates to:
  /// **'Request approved'**
  String get teacherRequestStatusApproved;

  /// No description provided for @teacherRequestStatusRejected.
  ///
  /// In en, this message translates to:
  /// **'Request declined'**
  String get teacherRequestStatusRejected;

  /// No description provided for @teacherRequestStatusExpired.
  ///
  /// In en, this message translates to:
  /// **'Request expired'**
  String get teacherRequestStatusExpired;

  /// No description provided for @teacherRequestDecisionNote.
  ///
  /// In en, this message translates to:
  /// **'Review note'**
  String get teacherRequestDecisionNote;

  /// No description provided for @teacherRequestScannerTitle.
  ///
  /// In en, this message translates to:
  /// **'Review teacher request'**
  String get teacherRequestScannerTitle;

  /// No description provided for @teacherRequestScannerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Scan the request QR to review its details before deciding.'**
  String get teacherRequestScannerSubtitle;

  /// No description provided for @teacherRequestScannerHint.
  ///
  /// In en, this message translates to:
  /// **'Center the QR inside the frame'**
  String get teacherRequestScannerHint;

  /// No description provided for @teacherRequestScanAgain.
  ///
  /// In en, this message translates to:
  /// **'Scan another QR'**
  String get teacherRequestScanAgain;

  /// No description provided for @teacherRequestPreviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Request details'**
  String get teacherRequestPreviewTitle;

  /// No description provided for @teacherRequestApprove.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get teacherRequestApprove;

  /// No description provided for @teacherRequestReject.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get teacherRequestReject;

  /// No description provided for @teacherRequestReason.
  ///
  /// In en, this message translates to:
  /// **'Reason (optional)'**
  String get teacherRequestReason;

  /// No description provided for @teacherRequestReasonHint.
  ///
  /// In en, this message translates to:
  /// **'Add a short note for the applicant'**
  String get teacherRequestReasonHint;

  /// No description provided for @teacherRequestApproveSuccess.
  ///
  /// In en, this message translates to:
  /// **'The teacher request was approved.'**
  String get teacherRequestApproveSuccess;

  /// No description provided for @teacherRequestRejectSuccess.
  ///
  /// In en, this message translates to:
  /// **'The teacher request was declined.'**
  String get teacherRequestRejectSuccess;

  /// No description provided for @teacherRequestInvalidQr.
  ///
  /// In en, this message translates to:
  /// **'This QR code is not a valid teacher request.'**
  String get teacherRequestInvalidQr;

  /// No description provided for @teacherRequestCameraUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Camera access is unavailable. Check camera permission and try again.'**
  String get teacherRequestCameraUnavailable;

  /// No description provided for @teacherRequestScanEntry.
  ///
  /// In en, this message translates to:
  /// **'Review teacher request QR'**
  String get teacherRequestScanEntry;

  /// No description provided for @teacherRequestBackToLogin.
  ///
  /// In en, this message translates to:
  /// **'Back to sign in'**
  String get teacherRequestBackToLogin;

  /// No description provided for @teacherRequestEditDetails.
  ///
  /// In en, this message translates to:
  /// **'Edit request details'**
  String get teacherRequestEditDetails;

  /// No description provided for @teacherRequestCheckingStatus.
  ///
  /// In en, this message translates to:
  /// **'Checking the request status…'**
  String get teacherRequestCheckingStatus;

  /// No description provided for @teacherRequestLoginPrompt.
  ///
  /// In en, this message translates to:
  /// **'Applying to teach?'**
  String get teacherRequestLoginPrompt;

  /// No description provided for @teacherRequestEntry.
  ///
  /// In en, this message translates to:
  /// **'Teacher request'**
  String get teacherRequestEntry;

  /// No description provided for @teacherRequestHomeDescription.
  ///
  /// In en, this message translates to:
  /// **'Scan an applicant’s one-time QR to review their teaching request.'**
  String get teacherRequestHomeDescription;

  /// No description provided for @teacherRequestCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get teacherRequestCancel;

  /// No description provided for @teacherRequestToggleTorch.
  ///
  /// In en, this message translates to:
  /// **'Toggle flashlight'**
  String get teacherRequestToggleTorch;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
