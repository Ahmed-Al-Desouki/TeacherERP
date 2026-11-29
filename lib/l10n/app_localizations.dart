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

  /// No description provided for @workspaceSwitch.
  ///
  /// In en, this message translates to:
  /// **'Switch workspace'**
  String get workspaceSwitch;

  /// No description provided for @teacherSpaces.
  ///
  /// In en, this message translates to:
  /// **'Teacher workspaces'**
  String get teacherSpaces;

  /// No description provided for @centersSection.
  ///
  /// In en, this message translates to:
  /// **'Centers'**
  String get centersSection;

  /// No description provided for @activeWorkspace.
  ///
  /// In en, this message translates to:
  /// **'Current workspace'**
  String get activeWorkspace;

  /// No description provided for @activeStatus.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get activeStatus;

  /// No description provided for @suspendedStatus.
  ///
  /// In en, this message translates to:
  /// **'Suspended'**
  String get suspendedStatus;

  /// No description provided for @ownerRole.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get ownerRole;

  /// No description provided for @assistantRole.
  ///
  /// In en, this message translates to:
  /// **'Assistant'**
  String get assistantRole;

  /// No description provided for @studentRole.
  ///
  /// In en, this message translates to:
  /// **'Student'**
  String get studentRole;

  /// No description provided for @centerDetails.
  ///
  /// In en, this message translates to:
  /// **'Center details'**
  String get centerDetails;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @notificationsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'An unread notification count is not available yet.'**
  String get notificationsUnavailable;

  /// No description provided for @workspaceSelectBeforeDashboard.
  ///
  /// In en, this message translates to:
  /// **'Select an active workspace to load its dashboard and continue.'**
  String get workspaceSelectBeforeDashboard;

  /// No description provided for @dashboardGreeting.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get dashboardGreeting;

  /// No description provided for @teacherDashboardTitle.
  ///
  /// In en, this message translates to:
  /// **'Teacher workspace overview'**
  String get teacherDashboardTitle;

  /// No description provided for @assistantDashboardTitle.
  ///
  /// In en, this message translates to:
  /// **'Assistant workspace'**
  String get assistantDashboardTitle;

  /// No description provided for @studentDashboardTitle.
  ///
  /// In en, this message translates to:
  /// **'Student workspace'**
  String get studentDashboardTitle;

  /// No description provided for @administratorDashboardTitle.
  ///
  /// In en, this message translates to:
  /// **'Platform pulse'**
  String get administratorDashboardTitle;

  /// No description provided for @openAttendanceQr.
  ///
  /// In en, this message translates to:
  /// **'Open attendance and QR log'**
  String get openAttendanceQr;

  /// No description provided for @scanQr.
  ///
  /// In en, this message translates to:
  /// **'Scan QR'**
  String get scanQr;

  /// No description provided for @attendance.
  ///
  /// In en, this message translates to:
  /// **'Attendance'**
  String get attendance;

  /// No description provided for @qrNavigationBadge.
  ///
  /// In en, this message translates to:
  /// **'Scan'**
  String get qrNavigationBadge;

  /// No description provided for @liveSession.
  ///
  /// In en, this message translates to:
  /// **'Live session'**
  String get liveSession;

  /// No description provided for @noLiveSession.
  ///
  /// In en, this message translates to:
  /// **'No live session right now'**
  String get noLiveSession;

  /// No description provided for @activeGroups.
  ///
  /// In en, this message translates to:
  /// **'Active groups'**
  String get activeGroups;

  /// No description provided for @activeStudents.
  ///
  /// In en, this message translates to:
  /// **'Active students'**
  String get activeStudents;

  /// No description provided for @students.
  ///
  /// In en, this message translates to:
  /// **'Students'**
  String get students;

  /// No description provided for @pendingEnrollments.
  ///
  /// In en, this message translates to:
  /// **'Pending enrollment requests'**
  String get pendingEnrollments;

  /// No description provided for @pendingPayments.
  ///
  /// In en, this message translates to:
  /// **'Pending payment reviews'**
  String get pendingPayments;

  /// No description provided for @sessionsToday.
  ///
  /// In en, this message translates to:
  /// **'Today\'s sessions'**
  String get sessionsToday;

  /// No description provided for @collectedThisMonth.
  ///
  /// In en, this message translates to:
  /// **'Collected this month'**
  String get collectedThisMonth;

  /// No description provided for @pendingAmount.
  ///
  /// In en, this message translates to:
  /// **'Pending payments'**
  String get pendingAmount;

  /// No description provided for @outstandingDebt.
  ///
  /// In en, this message translates to:
  /// **'Outstanding debt'**
  String get outstandingDebt;

  /// No description provided for @platformCommission.
  ///
  /// In en, this message translates to:
  /// **'Platform commission due'**
  String get platformCommission;

  /// No description provided for @upcomingSessions.
  ///
  /// In en, this message translates to:
  /// **'Upcoming sessions'**
  String get upcomingSessions;

  /// No description provided for @noUpcomingSessions.
  ///
  /// In en, this message translates to:
  /// **'No upcoming sessions.'**
  String get noUpcomingSessions;

  /// No description provided for @pendingTeacherRequests.
  ///
  /// In en, this message translates to:
  /// **'Pending teacher requests'**
  String get pendingTeacherRequests;

  /// No description provided for @pendingCenterRequests.
  ///
  /// In en, this message translates to:
  /// **'Center join requests'**
  String get pendingCenterRequests;

  /// No description provided for @pendingReceiptReviews.
  ///
  /// In en, this message translates to:
  /// **'Receipts awaiting review'**
  String get pendingReceiptReviews;

  /// No description provided for @pendingPaymobReviews.
  ///
  /// In en, this message translates to:
  /// **'Pending Paymob reviews'**
  String get pendingPaymobReviews;

  /// No description provided for @workspaceRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get workspaceRetry;

  /// No description provided for @noTeacherSpaces.
  ///
  /// In en, this message translates to:
  /// **'No teacher workspaces are linked to your account.'**
  String get noTeacherSpaces;

  /// No description provided for @noCenters.
  ///
  /// In en, this message translates to:
  /// **'No centers are linked to your account.'**
  String get noCenters;

  /// No description provided for @assistantDashboardUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Work summary will appear when dashboard data is provided by the service.'**
  String get assistantDashboardUnavailable;

  /// No description provided for @studentDashboardUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Student summary will appear when dashboard data is provided by the service.'**
  String get studentDashboardUnavailable;

  /// No description provided for @roleMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get roleMore;

  /// No description provided for @onboardingFallbackTitle.
  ///
  /// In en, this message translates to:
  /// **'Setup could not be opened'**
  String get onboardingFallbackTitle;

  /// No description provided for @onboardingFallbackDescription.
  ///
  /// In en, this message translates to:
  /// **'Sign out, then sign in again to continue.'**
  String get onboardingFallbackDescription;

  /// No description provided for @authLogout.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get authLogout;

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

  /// No description provided for @dashboardBrand.
  ///
  /// In en, this message translates to:
  /// **'Smart Teacher'**
  String get dashboardBrand;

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

  /// No description provided for @outstandingDebtCount.
  ///
  /// In en, this message translates to:
  /// **'Outstanding debts'**
  String get outstandingDebtCount;

  /// No description provided for @moreWorkspaceSettings.
  ///
  /// In en, this message translates to:
  /// **'Teacher workspace settings'**
  String get moreWorkspaceSettings;

  /// No description provided for @moreWorkspaceSection.
  ///
  /// In en, this message translates to:
  /// **'Learning workspace'**
  String get moreWorkspaceSection;

  /// No description provided for @moreAccountSection.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get moreAccountSection;

  /// No description provided for @moreSecuritySection.
  ///
  /// In en, this message translates to:
  /// **'Security and devices'**
  String get moreSecuritySection;

  /// No description provided for @moreWorkspaceSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Visibility, join requests, and group administration'**
  String get moreWorkspaceSettingsSubtitle;

  /// No description provided for @moreWorkspaceSwitchSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Switch the active teaching workspace'**
  String get moreWorkspaceSwitchSubtitle;

  /// No description provided for @morePasswordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Change your password and secure your account'**
  String get morePasswordSubtitle;

  /// No description provided for @moreAssistantTeam.
  ///
  /// In en, this message translates to:
  /// **'Assistant team'**
  String get moreAssistantTeam;

  /// No description provided for @moreAssistantTeamSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Invite assistants and manage their access'**
  String get moreAssistantTeamSubtitle;

  /// No description provided for @moreAttendanceSettings.
  ///
  /// In en, this message translates to:
  /// **'Attendance settings'**
  String get moreAttendanceSettings;

  /// No description provided for @moreAttendanceSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Attendance method and scan options'**
  String get moreAttendanceSettingsSubtitle;

  /// No description provided for @moreCenters.
  ///
  /// In en, this message translates to:
  /// **'Centers'**
  String get moreCenters;

  /// No description provided for @moreCentersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Learning spaces linked to your account'**
  String get moreCentersSubtitle;

  /// No description provided for @moreDeviceSecurity.
  ///
  /// In en, this message translates to:
  /// **'Devices and security'**
  String get moreDeviceSecurity;

  /// No description provided for @moreDeviceSecuritySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Active sessions and account security'**
  String get moreDeviceSecuritySubtitle;

  /// No description provided for @moreLogout.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get moreLogout;

  /// No description provided for @workspaceSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Teacher workspace settings'**
  String get workspaceSettingsTitle;

  /// No description provided for @workspaceListedInSearch.
  ///
  /// In en, this message translates to:
  /// **'List the teacher workspace in search'**
  String get workspaceListedInSearch;

  /// No description provided for @workspaceAutoApproveJoins.
  ///
  /// In en, this message translates to:
  /// **'Automatically approve join requests'**
  String get workspaceAutoApproveJoins;

  /// No description provided for @workspaceAutoApproveGroupAdmins.
  ///
  /// In en, this message translates to:
  /// **'Automatically approve group administrator changes'**
  String get workspaceAutoApproveGroupAdmins;

  /// No description provided for @workspaceSave.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get workspaceSave;

  /// No description provided for @workspaceSaved.
  ///
  /// In en, this message translates to:
  /// **'Workspace settings saved.'**
  String get workspaceSaved;

  /// No description provided for @teacherProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Teacher profile'**
  String get teacherProfileTitle;

  /// No description provided for @teacherProfileDescription.
  ///
  /// In en, this message translates to:
  /// **'Update your name and teaching subject for this workspace.'**
  String get teacherProfileDescription;

  /// No description provided for @teacherProfileName.
  ///
  /// In en, this message translates to:
  /// **'Teacher name'**
  String get teacherProfileName;

  /// No description provided for @teacherProfileSubject.
  ///
  /// In en, this message translates to:
  /// **'Teaching subject'**
  String get teacherProfileSubject;

  /// No description provided for @teacherProfileSaved.
  ///
  /// In en, this message translates to:
  /// **'Teacher profile updated.'**
  String get teacherProfileSaved;

  /// No description provided for @teacherProfileNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter the teacher name.'**
  String get teacherProfileNameRequired;

  /// No description provided for @teacherProfileNameLimit.
  ///
  /// In en, this message translates to:
  /// **'Name must be 150 characters or fewer.'**
  String get teacherProfileNameLimit;

  /// No description provided for @teacherProfileSubjectRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter the teaching subject.'**
  String get teacherProfileSubjectRequired;

  /// No description provided for @teacherProfileSubjectLimit.
  ///
  /// In en, this message translates to:
  /// **'Subject must be 100 characters or fewer.'**
  String get teacherProfileSubjectLimit;

  /// No description provided for @teamTitle.
  ///
  /// In en, this message translates to:
  /// **'Assistant team'**
  String get teamTitle;

  /// No description provided for @teamAddAssistant.
  ///
  /// In en, this message translates to:
  /// **'Add assistant'**
  String get teamAddAssistant;

  /// No description provided for @teamEmpty.
  ///
  /// In en, this message translates to:
  /// **'There are no assistants in this workspace yet.'**
  String get teamEmpty;

  /// No description provided for @teamFullName.
  ///
  /// In en, this message translates to:
  /// **'Assistant name'**
  String get teamFullName;

  /// No description provided for @teamEmail.
  ///
  /// In en, this message translates to:
  /// **'Assistant email'**
  String get teamEmail;

  /// No description provided for @teamCreate.
  ///
  /// In en, this message translates to:
  /// **'Send invitation'**
  String get teamCreate;

  /// No description provided for @teamCreated.
  ///
  /// In en, this message translates to:
  /// **'Assistant invitation sent.'**
  String get teamCreated;

  /// No description provided for @teamExistingAccount.
  ///
  /// In en, this message translates to:
  /// **'This account already exists and was linked to the workspace.'**
  String get teamExistingAccount;

  /// No description provided for @teamPendingActivation.
  ///
  /// In en, this message translates to:
  /// **'Waiting for account activation'**
  String get teamPendingActivation;

  /// No description provided for @teamActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get teamActive;

  /// No description provided for @teamSuspended.
  ///
  /// In en, this message translates to:
  /// **'Suspended'**
  String get teamSuspended;

  /// No description provided for @teamFinancialDelegation.
  ///
  /// In en, this message translates to:
  /// **'Financial delegation'**
  String get teamFinancialDelegation;

  /// No description provided for @teamNotDelegated.
  ///
  /// In en, this message translates to:
  /// **'Not delegated'**
  String get teamNotDelegated;

  /// No description provided for @teamResendWelcome.
  ///
  /// In en, this message translates to:
  /// **'Resend activation message'**
  String get teamResendWelcome;

  /// No description provided for @teamSuspend.
  ///
  /// In en, this message translates to:
  /// **'Suspend assistant'**
  String get teamSuspend;

  /// No description provided for @teamActivate.
  ///
  /// In en, this message translates to:
  /// **'Activate assistant'**
  String get teamActivate;

  /// No description provided for @teamRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove assistant'**
  String get teamRemove;

  /// No description provided for @teamRemoveConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove this assistant from the teacher workspace?'**
  String get teamRemoveConfirm;

  /// No description provided for @teamActionSuccess.
  ///
  /// In en, this message translates to:
  /// **'Assistant details updated.'**
  String get teamActionSuccess;

  /// No description provided for @teamManageCenters.
  ///
  /// In en, this message translates to:
  /// **'Manage centers'**
  String get teamManageCenters;

  /// No description provided for @teamNoAssignedCenters.
  ///
  /// In en, this message translates to:
  /// **'No center assigned'**
  String get teamNoAssignedCenters;

  /// No description provided for @teamAdditionalCenters.
  ///
  /// In en, this message translates to:
  /// **'+{count} more centers'**
  String teamAdditionalCenters(int count);

  /// No description provided for @assistantCentersTitle.
  ///
  /// In en, this message translates to:
  /// **'Assistant center access'**
  String get assistantCentersTitle;

  /// No description provided for @assistantCentersDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose which centers this assistant can work in.'**
  String get assistantCentersDescription;

  /// No description provided for @assistantSelectedCentersCount.
  ///
  /// In en, this message translates to:
  /// **'{count} centers selected'**
  String assistantSelectedCentersCount(int count);

  /// No description provided for @assistantCentersEmpty.
  ///
  /// In en, this message translates to:
  /// **'No centers are linked to this teacher workspace.'**
  String get assistantCentersEmpty;

  /// No description provided for @assistantCentersSave.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get assistantCentersSave;

  /// No description provided for @assistantCentersSaved.
  ///
  /// In en, this message translates to:
  /// **'Assistant center access updated.'**
  String get assistantCentersSaved;

  /// No description provided for @centerDashboardFilter.
  ///
  /// In en, this message translates to:
  /// **'Filter teacher dashboard by center'**
  String get centerDashboardFilter;

  /// No description provided for @allCenters.
  ///
  /// In en, this message translates to:
  /// **'All centers'**
  String get allCenters;

  /// No description provided for @teamCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get teamCancel;

  /// No description provided for @attendanceSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Attendance settings'**
  String get attendanceSettingsTitle;

  /// No description provided for @attendanceMode.
  ///
  /// In en, this message translates to:
  /// **'Attendance method'**
  String get attendanceMode;

  /// No description provided for @attendanceStaticQr.
  ///
  /// In en, this message translates to:
  /// **'Static QR code'**
  String get attendanceStaticQr;

  /// No description provided for @attendanceDynamicQr.
  ///
  /// In en, this message translates to:
  /// **'On-screen QR code'**
  String get attendanceDynamicQr;

  /// No description provided for @attendanceAdminOnly.
  ///
  /// In en, this message translates to:
  /// **'Administrator only'**
  String get attendanceAdminOnly;

  /// No description provided for @attendanceRejectMock.
  ///
  /// In en, this message translates to:
  /// **'Reject mock locations'**
  String get attendanceRejectMock;

  /// No description provided for @attendanceAutoRegister.
  ///
  /// In en, this message translates to:
  /// **'Automatically register attendance after scanning'**
  String get attendanceAutoRegister;

  /// No description provided for @attendanceAutoApproveAdmin.
  ///
  /// In en, this message translates to:
  /// **'Automatically approve group administrator scans'**
  String get attendanceAutoApproveAdmin;

  /// No description provided for @attendanceSave.
  ///
  /// In en, this message translates to:
  /// **'Save attendance settings'**
  String get attendanceSave;

  /// No description provided for @attendanceSaved.
  ///
  /// In en, this message translates to:
  /// **'Attendance settings saved.'**
  String get attendanceSaved;

  /// No description provided for @attendanceStaticCode.
  ///
  /// In en, this message translates to:
  /// **'Static attendance code'**
  String get attendanceStaticCode;

  /// No description provided for @attendanceRevealCode.
  ///
  /// In en, this message translates to:
  /// **'Show code'**
  String get attendanceRevealCode;

  /// No description provided for @attendanceHideCode.
  ///
  /// In en, this message translates to:
  /// **'Hide code'**
  String get attendanceHideCode;

  /// No description provided for @attendanceRegenerateCode.
  ///
  /// In en, this message translates to:
  /// **'Regenerate attendance code'**
  String get attendanceRegenerateCode;

  /// No description provided for @attendanceRegenerateConfirm.
  ///
  /// In en, this message translates to:
  /// **'The current code will stop working. Issue a new code?'**
  String get attendanceRegenerateConfirm;

  /// No description provided for @attendanceCodeRegenerated.
  ///
  /// In en, this message translates to:
  /// **'A new attendance code was issued.'**
  String get attendanceCodeRegenerated;

  /// No description provided for @centersTitle.
  ///
  /// In en, this message translates to:
  /// **'Linked centers'**
  String get centersTitle;

  /// No description provided for @centersEmpty.
  ///
  /// In en, this message translates to:
  /// **'There are no centers linked to your account right now.'**
  String get centersEmpty;

  /// No description provided for @centerOwner.
  ///
  /// In en, this message translates to:
  /// **'Center owner'**
  String get centerOwner;

  /// No description provided for @centerTeacher.
  ///
  /// In en, this message translates to:
  /// **'Learning space'**
  String get centerTeacher;

  /// No description provided for @centerGeofenceRadius.
  ///
  /// In en, this message translates to:
  /// **'Attendance radius'**
  String get centerGeofenceRadius;

  /// No description provided for @logoutConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get logoutConfirmTitle;

  /// No description provided for @logoutConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Do you want to sign out on this device?'**
  String get logoutConfirmBody;

  /// No description provided for @logoutConfirmAction.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get logoutConfirmAction;

  /// No description provided for @centerHubDescription.
  ///
  /// In en, this message translates to:
  /// **'Manage your learning spaces and center collaboration requests.'**
  String get centerHubDescription;

  /// No description provided for @centerCreate.
  ///
  /// In en, this message translates to:
  /// **'Create a center'**
  String get centerCreate;

  /// No description provided for @centerAcceptInvite.
  ///
  /// In en, this message translates to:
  /// **'Accept invitation'**
  String get centerAcceptInvite;

  /// No description provided for @centerMyCenters.
  ///
  /// In en, this message translates to:
  /// **'My centers'**
  String get centerMyCenters;

  /// No description provided for @centerRequests.
  ///
  /// In en, this message translates to:
  /// **'Join requests'**
  String get centerRequests;

  /// No description provided for @centerDiscover.
  ///
  /// In en, this message translates to:
  /// **'Find a center'**
  String get centerDiscover;

  /// No description provided for @centerSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by center or subject'**
  String get centerSearchHint;

  /// No description provided for @centerSearchNeedTwoChars.
  ///
  /// In en, this message translates to:
  /// **'Enter at least two characters to search.'**
  String get centerSearchNeedTwoChars;

  /// No description provided for @centerSearchEmpty.
  ///
  /// In en, this message translates to:
  /// **'No centers match your search.'**
  String get centerSearchEmpty;

  /// No description provided for @centerJoin.
  ///
  /// In en, this message translates to:
  /// **'Request to join'**
  String get centerJoin;

  /// No description provided for @centerJoinSuccess.
  ///
  /// In en, this message translates to:
  /// **'Your center join request was sent.'**
  String get centerJoinSuccess;

  /// No description provided for @centerSentRequests.
  ///
  /// In en, this message translates to:
  /// **'Sent requests'**
  String get centerSentRequests;

  /// No description provided for @centerReceivedRequests.
  ///
  /// In en, this message translates to:
  /// **'Incoming requests'**
  String get centerReceivedRequests;

  /// No description provided for @centerNoCenters.
  ///
  /// In en, this message translates to:
  /// **'No centers are linked to your account yet.'**
  String get centerNoCenters;

  /// No description provided for @centerNoSentRequests.
  ///
  /// In en, this message translates to:
  /// **'You have not sent any join requests yet.'**
  String get centerNoSentRequests;

  /// No description provided for @centerNoReceivedRequests.
  ///
  /// In en, this message translates to:
  /// **'There are no incoming join requests.'**
  String get centerNoReceivedRequests;

  /// No description provided for @centerLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get centerLoadMore;

  /// No description provided for @centerEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit center details'**
  String get centerEdit;

  /// No description provided for @centerIssueInvite.
  ///
  /// In en, this message translates to:
  /// **'Create a center invitation'**
  String get centerIssueInvite;

  /// No description provided for @centerInvitationCreated.
  ///
  /// In en, this message translates to:
  /// **'A new invitation was issued.'**
  String get centerInvitationCreated;

  /// No description provided for @centerInvitationToken.
  ///
  /// In en, this message translates to:
  /// **'Invitation code'**
  String get centerInvitationToken;

  /// No description provided for @centerInvitationExpires.
  ///
  /// In en, this message translates to:
  /// **'Invitation expires'**
  String get centerInvitationExpires;

  /// No description provided for @centerCopyToken.
  ///
  /// In en, this message translates to:
  /// **'Copy code'**
  String get centerCopyToken;

  /// No description provided for @centerTokenCopied.
  ///
  /// In en, this message translates to:
  /// **'Invitation code copied.'**
  String get centerTokenCopied;

  /// No description provided for @centerCopyFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not copy the code. Long-press it to copy manually.'**
  String get centerCopyFailed;

  /// No description provided for @centerInvitationAcceptTitle.
  ///
  /// In en, this message translates to:
  /// **'Accept a center invitation'**
  String get centerInvitationAcceptTitle;

  /// No description provided for @centerInvitationTokenLabel.
  ///
  /// In en, this message translates to:
  /// **'Invitation code'**
  String get centerInvitationTokenLabel;

  /// No description provided for @centerInvitationAccepted.
  ///
  /// In en, this message translates to:
  /// **'The center is now linked to your account.'**
  String get centerInvitationAccepted;

  /// No description provided for @centerCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'Center details'**
  String get centerCreateTitle;

  /// No description provided for @centerEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit center details'**
  String get centerEditTitle;

  /// No description provided for @centerName.
  ///
  /// In en, this message translates to:
  /// **'Center name'**
  String get centerName;

  /// No description provided for @centerAddressLabel.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get centerAddressLabel;

  /// No description provided for @centerLatitude.
  ///
  /// In en, this message translates to:
  /// **'Latitude'**
  String get centerLatitude;

  /// No description provided for @centerLongitude.
  ///
  /// In en, this message translates to:
  /// **'Longitude'**
  String get centerLongitude;

  /// No description provided for @centerRadius.
  ///
  /// In en, this message translates to:
  /// **'Attendance radius in meters'**
  String get centerRadius;

  /// No description provided for @centerUseCurrentLocation.
  ///
  /// In en, this message translates to:
  /// **'Use my current location'**
  String get centerUseCurrentLocation;

  /// No description provided for @centerChooseMap.
  ///
  /// In en, this message translates to:
  /// **'Choose on map'**
  String get centerChooseMap;

  /// No description provided for @centerMapTitle.
  ///
  /// In en, this message translates to:
  /// **'Set center location'**
  String get centerMapTitle;

  /// No description provided for @centerMapInstructions.
  ///
  /// In en, this message translates to:
  /// **'Move the map and tap the desired location.'**
  String get centerMapInstructions;

  /// No description provided for @centerMapTapToSelect.
  ///
  /// In en, this message translates to:
  /// **'Tap the map to select a location'**
  String get centerMapTapToSelect;

  /// No description provided for @centerMapChooseFirst.
  ///
  /// In en, this message translates to:
  /// **'Choose a center location on the map or use your current location first.'**
  String get centerMapChooseFirst;

  /// No description provided for @centerMapConfirm.
  ///
  /// In en, this message translates to:
  /// **'Use this location'**
  String get centerMapConfirm;

  /// No description provided for @centerMapAttribution.
  ///
  /// In en, this message translates to:
  /// **'© OpenStreetMap contributors'**
  String get centerMapAttribution;

  /// No description provided for @centerLocationPermission.
  ///
  /// In en, this message translates to:
  /// **'Location permission is needed to set the center coordinates.'**
  String get centerLocationPermission;

  /// No description provided for @centerLocationUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Could not determine your location. Enter coordinates manually.'**
  String get centerLocationUnavailable;

  /// No description provided for @centerSaved.
  ///
  /// In en, this message translates to:
  /// **'Center created.'**
  String get centerSaved;

  /// No description provided for @centerUpdated.
  ///
  /// In en, this message translates to:
  /// **'Center details updated.'**
  String get centerUpdated;

  /// No description provided for @centerRadiusRange.
  ///
  /// In en, this message translates to:
  /// **'Enter a value from 10 to 500 meters.'**
  String get centerRadiusRange;

  /// No description provided for @centerLatitudeRange.
  ///
  /// In en, this message translates to:
  /// **'Latitude must be between -90 and 90.'**
  String get centerLatitudeRange;

  /// No description provided for @centerLongitudeRange.
  ///
  /// In en, this message translates to:
  /// **'Longitude must be between -180 and 180.'**
  String get centerLongitudeRange;

  /// No description provided for @centerRequestPending.
  ///
  /// In en, this message translates to:
  /// **'Under review'**
  String get centerRequestPending;

  /// No description provided for @centerRequestApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get centerRequestApproved;

  /// No description provided for @centerRequestRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get centerRequestRejected;

  /// No description provided for @centerRequestCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get centerRequestCancelled;

  /// No description provided for @centerResend.
  ///
  /// In en, this message translates to:
  /// **'Resend request'**
  String get centerResend;

  /// No description provided for @centerCancelRequest.
  ///
  /// In en, this message translates to:
  /// **'Cancel request'**
  String get centerCancelRequest;

  /// No description provided for @centerApprove.
  ///
  /// In en, this message translates to:
  /// **'Approve request'**
  String get centerApprove;

  /// No description provided for @centerReject.
  ///
  /// In en, this message translates to:
  /// **'Reject request'**
  String get centerReject;

  /// No description provided for @centerRejectReasonTitle.
  ///
  /// In en, this message translates to:
  /// **'Reason for rejection (optional)'**
  String get centerRejectReasonTitle;

  /// No description provided for @centerRejectReasonHint.
  ///
  /// In en, this message translates to:
  /// **'Add a short reason, up to 300 characters.'**
  String get centerRejectReasonHint;

  /// No description provided for @centerResendSuccess.
  ///
  /// In en, this message translates to:
  /// **'The request was sent again.'**
  String get centerResendSuccess;

  /// No description provided for @centerCancelSuccess.
  ///
  /// In en, this message translates to:
  /// **'The request was cancelled.'**
  String get centerCancelSuccess;

  /// No description provided for @centerApproveSuccess.
  ///
  /// In en, this message translates to:
  /// **'The join request was approved.'**
  String get centerApproveSuccess;

  /// No description provided for @centerRejectSuccess.
  ///
  /// In en, this message translates to:
  /// **'The join request was rejected.'**
  String get centerRejectSuccess;

  /// No description provided for @centerConfirmApprove.
  ///
  /// In en, this message translates to:
  /// **'Approve this teacher\'s request to join?'**
  String get centerConfirmApprove;

  /// No description provided for @centerConfirmCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel this join request?'**
  String get centerConfirmCancel;

  /// No description provided for @centerTeacherSubject.
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get centerTeacherSubject;

  /// No description provided for @adminWorkspaceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage teachers, centers, and requests in one place.'**
  String get adminWorkspaceSubtitle;

  /// No description provided for @adminCreateTeacher.
  ///
  /// In en, this message translates to:
  /// **'Add teacher'**
  String get adminCreateTeacher;

  /// No description provided for @adminCreateCenter.
  ///
  /// In en, this message translates to:
  /// **'Create center'**
  String get adminCreateCenter;

  /// No description provided for @adminLinkTeacher.
  ///
  /// In en, this message translates to:
  /// **'Link teacher to center'**
  String get adminLinkTeacher;

  /// No description provided for @adminTeacherFullName.
  ///
  /// In en, this message translates to:
  /// **'Teacher full name'**
  String get adminTeacherFullName;

  /// No description provided for @adminTeacherEmail.
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get adminTeacherEmail;

  /// No description provided for @adminTeacherTimeZone.
  ///
  /// In en, this message translates to:
  /// **'Time zone (optional)'**
  String get adminTeacherTimeZone;

  /// No description provided for @adminCenterName.
  ///
  /// In en, this message translates to:
  /// **'Center name'**
  String get adminCenterName;

  /// No description provided for @adminOwnerTeacher.
  ///
  /// In en, this message translates to:
  /// **'Center owner'**
  String get adminOwnerTeacher;

  /// No description provided for @adminCenterAddress.
  ///
  /// In en, this message translates to:
  /// **'Address (optional)'**
  String get adminCenterAddress;

  /// No description provided for @adminCenterRadius.
  ///
  /// In en, this message translates to:
  /// **'Attendance radius in meters'**
  String get adminCenterRadius;

  /// No description provided for @adminSelectLocation.
  ///
  /// In en, this message translates to:
  /// **'Choose location on map'**
  String get adminSelectLocation;

  /// No description provided for @adminLocationRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose the center location on the map.'**
  String get adminLocationRequired;

  /// No description provided for @adminSearchDirectory.
  ///
  /// In en, this message translates to:
  /// **'Search teachers or centers'**
  String get adminSearchDirectory;

  /// No description provided for @adminDirectoryHint.
  ///
  /// In en, this message translates to:
  /// **'Search for a teacher or center by name (at least two characters).'**
  String get adminDirectoryHint;

  /// No description provided for @adminDirectoryVisibilityNote.
  ///
  /// In en, this message translates to:
  /// **'Lists include all teachers and centers registered on the platform.'**
  String get adminDirectoryVisibilityNote;

  /// No description provided for @adminNoDirectoryResults.
  ///
  /// In en, this message translates to:
  /// **'No matching results.'**
  String get adminNoDirectoryResults;

  /// No description provided for @adminNoRequests.
  ///
  /// In en, this message translates to:
  /// **'No requests in this status.'**
  String get adminNoRequests;

  /// No description provided for @adminRequestsAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get adminRequestsAll;

  /// No description provided for @adminRequestsPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get adminRequestsPending;

  /// No description provided for @adminRequestsApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get adminRequestsApproved;

  /// No description provided for @adminRequestsRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get adminRequestsRejected;

  /// No description provided for @adminRequestsExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get adminRequestsExpired;

  /// No description provided for @adminRequestSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Submitted'**
  String get adminRequestSubmitted;

  /// No description provided for @adminRequestNote.
  ///
  /// In en, this message translates to:
  /// **'Teacher note'**
  String get adminRequestNote;

  /// No description provided for @adminApproveTeacher.
  ///
  /// In en, this message translates to:
  /// **'Approve teacher'**
  String get adminApproveTeacher;

  /// No description provided for @adminRejectTeacher.
  ///
  /// In en, this message translates to:
  /// **'Reject request'**
  String get adminRejectTeacher;

  /// No description provided for @adminConfirmApprove.
  ///
  /// In en, this message translates to:
  /// **'This creates the teacher account and emails activation details. Continue?'**
  String get adminConfirmApprove;

  /// No description provided for @adminRejectReason.
  ///
  /// In en, this message translates to:
  /// **'Reason for rejection (optional)'**
  String get adminRejectReason;

  /// No description provided for @adminRejectReasonHint.
  ///
  /// In en, this message translates to:
  /// **'Add a short reason for the teacher.'**
  String get adminRejectReasonHint;

  /// No description provided for @adminTeacherCreated.
  ///
  /// In en, this message translates to:
  /// **'Teacher account created.'**
  String get adminTeacherCreated;

  /// No description provided for @adminCenterCreated.
  ///
  /// In en, this message translates to:
  /// **'Center created and linked to the teacher.'**
  String get adminCenterCreated;

  /// No description provided for @adminTeacherApproved.
  ///
  /// In en, this message translates to:
  /// **'Request approved and teacher account created.'**
  String get adminTeacherApproved;

  /// No description provided for @adminTeacherRejected.
  ///
  /// In en, this message translates to:
  /// **'Request rejected.'**
  String get adminTeacherRejected;

  /// No description provided for @adminTeacherLinked.
  ///
  /// In en, this message translates to:
  /// **'Teacher linked to center.'**
  String get adminTeacherLinked;

  /// No description provided for @adminChooseTeacher.
  ///
  /// In en, this message translates to:
  /// **'Choose a teacher from directory results'**
  String get adminChooseTeacher;

  /// No description provided for @adminChooseCenter.
  ///
  /// In en, this message translates to:
  /// **'Choose a center'**
  String get adminChooseCenter;

  /// No description provided for @adminRadiusDefault.
  ///
  /// In en, this message translates to:
  /// **'Default radius is 50 meters'**
  String get adminRadiusDefault;

  /// No description provided for @adminTeacherPickerSearch.
  ///
  /// In en, this message translates to:
  /// **'Search by teacher or center name'**
  String get adminTeacherPickerSearch;

  /// No description provided for @adminTeacherAlreadyLinked.
  ///
  /// In en, this message translates to:
  /// **'This teacher appears in the center directory.'**
  String get adminTeacherAlreadyLinked;

  /// No description provided for @adminReviewAction.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get adminReviewAction;

  /// No description provided for @adminCreateCenterForTeacher.
  ///
  /// In en, this message translates to:
  /// **'Would you like to create a center for this teacher now?'**
  String get adminCreateCenterForTeacher;

  /// No description provided for @adminTeacherNameRange.
  ///
  /// In en, this message translates to:
  /// **'Enter a name between 2 and 100 characters.'**
  String get adminTeacherNameRange;

  /// No description provided for @adminCenterNameRange.
  ///
  /// In en, this message translates to:
  /// **'Enter a center name between 2 and 100 characters.'**
  String get adminCenterNameRange;

  /// No description provided for @adminTeacherTimeZoneHint.
  ///
  /// In en, this message translates to:
  /// **'Example: Africa/Cairo'**
  String get adminTeacherTimeZoneHint;

  /// No description provided for @adminAccountActivated.
  ///
  /// In en, this message translates to:
  /// **'Account activated'**
  String get adminAccountActivated;

  /// No description provided for @adminAccountNeedsActivation.
  ///
  /// In en, this message translates to:
  /// **'Awaiting account activation'**
  String get adminAccountNeedsActivation;

  /// No description provided for @adminTenantActive.
  ///
  /// In en, this message translates to:
  /// **'Workspace active'**
  String get adminTenantActive;

  /// No description provided for @adminTenantSuspended.
  ///
  /// In en, this message translates to:
  /// **'Workspace suspended'**
  String get adminTenantSuspended;

  /// No description provided for @adminCenterOwnerAndTeachers.
  ///
  /// In en, this message translates to:
  /// **'Owner: {owner} · Active teachers: {count}'**
  String adminCenterOwnerAndTeachers(Object owner, int count);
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
