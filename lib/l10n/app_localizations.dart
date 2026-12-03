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

  /// No description provided for @sessionContentTitle.
  ///
  /// In en, this message translates to:
  /// **'Publish learning materials'**
  String get sessionContentTitle;

  /// No description provided for @sessionContentType.
  ///
  /// In en, this message translates to:
  /// **'Material type'**
  String get sessionContentType;

  /// No description provided for @sessionContentBoard.
  ///
  /// In en, this message translates to:
  /// **'Board'**
  String get sessionContentBoard;

  /// No description provided for @sessionContentHomework.
  ///
  /// In en, this message translates to:
  /// **'Homework'**
  String get sessionContentHomework;

  /// No description provided for @sessionContentAnswer.
  ///
  /// In en, this message translates to:
  /// **'Answer key'**
  String get sessionContentAnswer;

  /// No description provided for @sessionContentExplanation.
  ///
  /// In en, this message translates to:
  /// **'Explanation'**
  String get sessionContentExplanation;

  /// No description provided for @sessionContentOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get sessionContentOther;

  /// No description provided for @sessionContentDropHint.
  ///
  /// In en, this message translates to:
  /// **'Choose photos from your device or take a new photo'**
  String get sessionContentDropHint;

  /// No description provided for @sessionContentFileRules.
  ///
  /// In en, this message translates to:
  /// **'Up to 10 photos, maximum 10 MB per photo'**
  String get sessionContentFileRules;

  /// No description provided for @sessionContentGallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get sessionContentGallery;

  /// No description provided for @sessionContentCamera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get sessionContentCamera;

  /// No description provided for @sessionContentPublishOnSelect.
  ///
  /// In en, this message translates to:
  /// **'Publish immediately after selection'**
  String get sessionContentPublishOnSelect;

  /// No description provided for @sessionContentPublishOnSelectHint.
  ///
  /// In en, this message translates to:
  /// **'Photos upload and publish to students immediately'**
  String get sessionContentPublishOnSelectHint;

  /// No description provided for @sessionContentQueued.
  ///
  /// In en, this message translates to:
  /// **'Photos ready to upload: {count}'**
  String sessionContentQueued(int count);

  /// No description provided for @sessionContentCaption.
  ///
  /// In en, this message translates to:
  /// **'Optional description'**
  String get sessionContentCaption;

  /// No description provided for @sessionContentUploading.
  ///
  /// In en, this message translates to:
  /// **'Uploading and publishing...'**
  String get sessionContentUploading;

  /// No description provided for @sessionContentUploadPublish.
  ///
  /// In en, this message translates to:
  /// **'Upload and publish materials'**
  String get sessionContentUploadPublish;

  /// No description provided for @sessionContentLimitReached.
  ///
  /// In en, this message translates to:
  /// **'This session has reached the limit of 30 materials'**
  String get sessionContentLimitReached;

  /// No description provided for @sessionContentInvalidImage.
  ///
  /// In en, this message translates to:
  /// **'Image rejected. Check its format and ensure it is no larger than 10 MB'**
  String get sessionContentInvalidImage;

  /// No description provided for @sessionContentPickerFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the gallery or camera'**
  String get sessionContentPickerFailed;

  /// No description provided for @sessionContentSession.
  ///
  /// In en, this message translates to:
  /// **'Session'**
  String get sessionContentSession;

  /// No description provided for @sessionContentPublished.
  ///
  /// In en, this message translates to:
  /// **'Published materials'**
  String get sessionContentPublished;

  /// No description provided for @sessionContentFilter.
  ///
  /// In en, this message translates to:
  /// **'Filter by type'**
  String get sessionContentFilter;

  /// No description provided for @sessionContentAll.
  ///
  /// In en, this message translates to:
  /// **'All materials'**
  String get sessionContentAll;

  /// No description provided for @sessionContentLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load materials'**
  String get sessionContentLoadFailed;

  /// No description provided for @sessionContentEmpty.
  ///
  /// In en, this message translates to:
  /// **'No materials have been published for this session yet'**
  String get sessionContentEmpty;

  /// No description provided for @sessionContentLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get sessionContentLoadMore;

  /// No description provided for @sessionContentDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete material?'**
  String get sessionContentDeleteTitle;

  /// No description provided for @sessionContentDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'This file will be removed from the session materials.'**
  String get sessionContentDeleteBody;

  /// No description provided for @sessionContentDeleteAction.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get sessionContentDeleteAction;

  /// No description provided for @sessionContentRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove from upload queue'**
  String get sessionContentRemove;

  /// No description provided for @sessionContentRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get sessionContentRetry;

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

  /// No description provided for @noLiveOrSoonSessions.
  ///
  /// In en, this message translates to:
  /// **'No session is running or starting within the next hour.'**
  String get noLiveOrSoonSessions;

  /// No description provided for @sessionScheduleTime.
  ///
  /// In en, this message translates to:
  /// **'Time: {start} – {end}'**
  String sessionScheduleTime(Object start, Object end);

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

  /// No description provided for @financeReceiptRejectConfirmationTitle.
  ///
  /// In en, this message translates to:
  /// **'Reject this transfer receipt?'**
  String get financeReceiptRejectConfirmationTitle;

  /// No description provided for @financeReceiptRejectConfirmationBody.
  ///
  /// In en, this message translates to:
  /// **'The receipt will be rejected and removed from the review queue.'**
  String get financeReceiptRejectConfirmationBody;

  /// No description provided for @financeReceiptApproved.
  ///
  /// In en, this message translates to:
  /// **'Receipt approved and payment recorded.'**
  String get financeReceiptApproved;

  /// No description provided for @financeReceiptRejected.
  ///
  /// In en, this message translates to:
  /// **'Receipt rejected.'**
  String get financeReceiptRejected;

  /// No description provided for @financeReceiptsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No receipts waiting'**
  String get financeReceiptsEmptyTitle;

  /// No description provided for @financeReceiptsEmptyDescription.
  ///
  /// In en, this message translates to:
  /// **'New receipts submitted by students will appear here.'**
  String get financeReceiptsEmptyDescription;

  /// No description provided for @financeInstaPaySettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'InstaPay settings'**
  String get financeInstaPaySettingsTitle;

  /// No description provided for @financeInstaPaySettingsDescription.
  ///
  /// In en, this message translates to:
  /// **'Update the transfer link and QR image shown to students.'**
  String get financeInstaPaySettingsDescription;

  /// No description provided for @financeInstaPayQrImage.
  ///
  /// In en, this message translates to:
  /// **'Transfer QR image'**
  String get financeInstaPayQrImage;

  /// No description provided for @financeInstaPayChangeQr.
  ///
  /// In en, this message translates to:
  /// **'Choose QR image'**
  String get financeInstaPayChangeQr;

  /// No description provided for @financeInstaPayQrUnavailable.
  ///
  /// In en, this message translates to:
  /// **'No QR image has been uploaded yet.'**
  String get financeInstaPayQrUnavailable;

  /// No description provided for @financeInstaPayLink.
  ///
  /// In en, this message translates to:
  /// **'InstaPay link'**
  String get financeInstaPayLink;

  /// No description provided for @financeInstaPayLinkRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter an InstaPay link.'**
  String get financeInstaPayLinkRequired;

  /// No description provided for @financeInstaPayLinkTooLong.
  ///
  /// In en, this message translates to:
  /// **'The link must be 2048 characters or fewer.'**
  String get financeInstaPayLinkTooLong;

  /// No description provided for @financeInstaPayLinkInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter an InstaPay payment link from ipn.eg (the link should start with https://ipn.eg/S/...).'**
  String get financeInstaPayLinkInvalid;

  /// No description provided for @financeInstaPayFileNameTooLong.
  ///
  /// In en, this message translates to:
  /// **'The image file name is too long.'**
  String get financeInstaPayFileNameTooLong;

  /// No description provided for @financeInstaPaySave.
  ///
  /// In en, this message translates to:
  /// **'Save settings'**
  String get financeInstaPaySave;

  /// No description provided for @financeInstaPaySaved.
  ///
  /// In en, this message translates to:
  /// **'InstaPay settings saved.'**
  String get financeInstaPaySaved;

  /// No description provided for @teacherFinanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Collections and commissions'**
  String get teacherFinanceTitle;

  /// No description provided for @teacherFinanceCollectionsTab.
  ///
  /// In en, this message translates to:
  /// **'Collections'**
  String get teacherFinanceCollectionsTab;

  /// No description provided for @teacherFinanceCommissionsTab.
  ///
  /// In en, this message translates to:
  /// **'Commissions'**
  String get teacherFinanceCommissionsTab;

  /// No description provided for @financeSuccessfulPayments.
  ///
  /// In en, this message translates to:
  /// **'Successful payments'**
  String get financeSuccessfulPayments;

  /// No description provided for @financeTransactionsCount.
  ///
  /// In en, this message translates to:
  /// **'Transaction count'**
  String get financeTransactionsCount;

  /// No description provided for @financePendingAmount.
  ///
  /// In en, this message translates to:
  /// **'Pending amount'**
  String get financePendingAmount;

  /// No description provided for @financeReviewAmount.
  ///
  /// In en, this message translates to:
  /// **'Under review'**
  String get financeReviewAmount;

  /// No description provided for @financeOutstandingDebtAmount.
  ///
  /// In en, this message translates to:
  /// **'Outstanding debts'**
  String get financeOutstandingDebtAmount;

  /// No description provided for @financeFailedOrRefunded.
  ///
  /// In en, this message translates to:
  /// **'Failed or refunded'**
  String get financeFailedOrRefunded;

  /// No description provided for @financePaymentMethods.
  ///
  /// In en, this message translates to:
  /// **'By payment method and type'**
  String get financePaymentMethods;

  /// No description provided for @financeTransactionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Monthly transactions'**
  String get financeTransactionsTitle;

  /// No description provided for @financeDebtsTitle.
  ///
  /// In en, this message translates to:
  /// **'Outstanding debts'**
  String get financeDebtsTitle;

  /// No description provided for @financeCommissionsTotalAmount.
  ///
  /// In en, this message translates to:
  /// **'Total commission'**
  String get financeCommissionsTotalAmount;

  /// No description provided for @financeCommissionsSettledAmount.
  ///
  /// In en, this message translates to:
  /// **'Settled'**
  String get financeCommissionsSettledAmount;

  /// No description provided for @financeCommissionsOutstandingAmount.
  ///
  /// In en, this message translates to:
  /// **'Remaining to settle'**
  String get financeCommissionsOutstandingAmount;

  /// No description provided for @financeCommissionsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No commissions for this period'**
  String get financeCommissionsEmptyTitle;

  /// No description provided for @financeTransactionsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No transactions for the selected period.'**
  String get financeTransactionsEmpty;

  /// No description provided for @financeDebtsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No debts for the selected period.'**
  String get financeDebtsEmpty;

  /// No description provided for @financePaymentStatusRefunded.
  ///
  /// In en, this message translates to:
  /// **'Refunded'**
  String get financePaymentStatusRefunded;

  /// No description provided for @financeCommissionStatusSettled.
  ///
  /// In en, this message translates to:
  /// **'Settled'**
  String get financeCommissionStatusSettled;

  /// No description provided for @financeCommissionStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Unsettled'**
  String get financeCommissionStatusPending;

  /// No description provided for @financePaymentMethodCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get financePaymentMethodCash;

  /// No description provided for @financePaymentMethodInstaPay.
  ///
  /// In en, this message translates to:
  /// **'InstaPay'**
  String get financePaymentMethodInstaPay;

  /// No description provided for @financePaymentMethodPaymob.
  ///
  /// In en, this message translates to:
  /// **'Paymob'**
  String get financePaymentMethodPaymob;

  /// No description provided for @financePaymentMethodOther.
  ///
  /// In en, this message translates to:
  /// **'Other method'**
  String get financePaymentMethodOther;

  /// No description provided for @financePreviousMonth.
  ///
  /// In en, this message translates to:
  /// **'Previous month'**
  String get financePreviousMonth;

  /// No description provided for @financeNextMonth.
  ///
  /// In en, this message translates to:
  /// **'Next month'**
  String get financeNextMonth;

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

  /// No description provided for @studentWelcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get studentWelcomeBack;

  /// No description provided for @studentProfileImage.
  ///
  /// In en, this message translates to:
  /// **'Student profile image'**
  String get studentProfileImage;

  /// No description provided for @studentTodaySchedule.
  ///
  /// In en, this message translates to:
  /// **'Today\'s sessions'**
  String get studentTodaySchedule;

  /// No description provided for @studentNoSessionsToday.
  ///
  /// In en, this message translates to:
  /// **'There are no sessions scheduled today.'**
  String get studentNoSessionsToday;

  /// No description provided for @studentOfflineData.
  ///
  /// In en, this message translates to:
  /// **'Showing saved data; it may not include the latest updates.'**
  String get studentOfflineData;

  /// No description provided for @studentOfflineCopy.
  ///
  /// In en, this message translates to:
  /// **'Saved copy'**
  String get studentOfflineCopy;

  /// No description provided for @studentOfflineActionsDisabled.
  ///
  /// In en, this message translates to:
  /// **'You’re offline. Your saved student card is available; other services need an internet connection.'**
  String get studentOfflineActionsDisabled;

  /// No description provided for @studentOfflineNoSavedCard.
  ///
  /// In en, this message translates to:
  /// **'There is no saved student card yet. Connect to the internet once to make it available offline.'**
  String get studentOfflineNoSavedCard;

  /// No description provided for @studentRetryConnection.
  ///
  /// In en, this message translates to:
  /// **'Reconnect'**
  String get studentRetryConnection;

  /// No description provided for @studentSessionRemaining.
  ///
  /// In en, this message translates to:
  /// **'Time remaining in the current session'**
  String get studentSessionRemaining;

  /// No description provided for @studentEnrollments.
  ///
  /// In en, this message translates to:
  /// **'My requests and groups'**
  String get studentEnrollments;

  /// No description provided for @studentIdCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Smart Student\nID Pass Card'**
  String get studentIdCardTitle;

  /// No description provided for @studentNumber.
  ///
  /// In en, this message translates to:
  /// **'Student ID · {id}'**
  String studentNumber(String id);

  /// No description provided for @studentIdCardFlipHint.
  ///
  /// In en, this message translates to:
  /// **'Tap the card to show your attendance QR'**
  String get studentIdCardFlipHint;

  /// No description provided for @studentAttendanceQrTitle.
  ///
  /// In en, this message translates to:
  /// **'Attendance QR code'**
  String get studentAttendanceQrTitle;

  /// No description provided for @studentAttendanceQrHint.
  ///
  /// In en, this message translates to:
  /// **'Show this code to your teacher to record attendance.'**
  String get studentAttendanceQrHint;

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

  /// No description provided for @attendanceScannerTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan student attendance'**
  String get attendanceScannerTitle;

  /// No description provided for @attendanceScannerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Scan the QR code on a student card to record attendance for a current session.'**
  String get attendanceScannerSubtitle;

  /// No description provided for @attendanceManualFallback.
  ///
  /// In en, this message translates to:
  /// **'Or enter the student card code manually'**
  String get attendanceManualFallback;

  /// No description provided for @attendanceStudentCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'Student code'**
  String get attendanceStudentCodeLabel;

  /// No description provided for @attendanceStudentCodeHint.
  ///
  /// In en, this message translates to:
  /// **'Enter the code contained in the student card QR'**
  String get attendanceStudentCodeHint;

  /// No description provided for @attendanceSubmitCode.
  ///
  /// In en, this message translates to:
  /// **'Record attendance'**
  String get attendanceSubmitCode;

  /// No description provided for @attendanceCameraStarting.
  ///
  /// In en, this message translates to:
  /// **'Starting camera…'**
  String get attendanceCameraStarting;

  /// No description provided for @attendanceRecorded.
  ///
  /// In en, this message translates to:
  /// **'Student attendance recorded.'**
  String get attendanceRecorded;

  /// No description provided for @attendanceAlreadyRecorded.
  ///
  /// In en, this message translates to:
  /// **'Student attendance is already recorded.'**
  String get attendanceAlreadyRecorded;

  /// No description provided for @attendancePendingApproval.
  ///
  /// In en, this message translates to:
  /// **'The student request was sent for review.'**
  String get attendancePendingApproval;

  /// No description provided for @attendancePendingCompensation.
  ///
  /// In en, this message translates to:
  /// **'A compensation attendance request was sent for review.'**
  String get attendancePendingCompensation;

  /// No description provided for @compensationReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Compensation reviews'**
  String get compensationReviewTitle;

  /// No description provided for @compensationReviewSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Review student compensation attendance requests.'**
  String get compensationReviewSubtitle;

  /// No description provided for @compensationEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No pending requests'**
  String get compensationEmptyTitle;

  /// No description provided for @compensationEmptyDescription.
  ///
  /// In en, this message translates to:
  /// **'New compensation attendance requests will appear here.'**
  String get compensationEmptyDescription;

  /// No description provided for @compensationFor.
  ///
  /// In en, this message translates to:
  /// **'for'**
  String get compensationFor;

  /// No description provided for @compensationSessionTime.
  ///
  /// In en, this message translates to:
  /// **'Session time'**
  String get compensationSessionTime;

  /// No description provided for @compensationRecordedAt.
  ///
  /// In en, this message translates to:
  /// **'Requested at'**
  String get compensationRecordedAt;

  /// No description provided for @compensationDecisionSaved.
  ///
  /// In en, this message translates to:
  /// **'The review decision was saved.'**
  String get compensationDecisionSaved;

  /// No description provided for @studentTimelineTitle.
  ///
  /// In en, this message translates to:
  /// **'Session history'**
  String get studentTimelineTitle;

  /// No description provided for @studentTimelineEmpty.
  ///
  /// In en, this message translates to:
  /// **'There are no sessions in this period.'**
  String get studentTimelineEmpty;

  /// No description provided for @studentTimelineCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled session'**
  String get studentTimelineCancelled;

  /// No description provided for @studentTimelineAttachments.
  ///
  /// In en, this message translates to:
  /// **'Session files'**
  String get studentTimelineAttachments;

  /// No description provided for @studentWeekTitle.
  ///
  /// In en, this message translates to:
  /// **'My weekly schedule'**
  String get studentWeekTitle;

  /// No description provided for @studentAttendanceStatus.
  ///
  /// In en, this message translates to:
  /// **'Attendance'**
  String get studentAttendanceStatus;

  /// No description provided for @studentAttendanceUnknown.
  ///
  /// In en, this message translates to:
  /// **'Not recorded'**
  String get studentAttendanceUnknown;

  /// No description provided for @studentPaymentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Session payments'**
  String get studentPaymentsTitle;

  /// No description provided for @studentPaymentsOpen.
  ///
  /// In en, this message translates to:
  /// **'Payment options'**
  String get studentPaymentsOpen;

  /// No description provided for @studentPaymentOutstanding.
  ///
  /// In en, this message translates to:
  /// **'Total outstanding'**
  String get studentPaymentOutstanding;

  /// No description provided for @studentPaymentBalance.
  ///
  /// In en, this message translates to:
  /// **'Account balance'**
  String get studentPaymentBalance;

  /// No description provided for @studentPaymentWallet.
  ///
  /// In en, this message translates to:
  /// **'Wallet credit'**
  String get studentPaymentWallet;

  /// No description provided for @studentPaymentDebts.
  ///
  /// In en, this message translates to:
  /// **'Outstanding debts'**
  String get studentPaymentDebts;

  /// No description provided for @studentPaymentHistory.
  ///
  /// In en, this message translates to:
  /// **'Recent payments'**
  String get studentPaymentHistory;

  /// No description provided for @studentPaymentType.
  ///
  /// In en, this message translates to:
  /// **'Payment type'**
  String get studentPaymentType;

  /// No description provided for @studentPaymentDebtSettlement.
  ///
  /// In en, this message translates to:
  /// **'Settle debts'**
  String get studentPaymentDebtSettlement;

  /// No description provided for @studentPaymentPerSession.
  ///
  /// In en, this message translates to:
  /// **'Session payment'**
  String get studentPaymentPerSession;

  /// No description provided for @studentPaymentMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly subscription'**
  String get studentPaymentMonthly;

  /// No description provided for @studentPaymentAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get studentPaymentAmount;

  /// No description provided for @studentPaymentInstaPay.
  ///
  /// In en, this message translates to:
  /// **'Pay by InstaPay'**
  String get studentPaymentInstaPay;

  /// No description provided for @studentPaymentMethods.
  ///
  /// In en, this message translates to:
  /// **'Payment methods'**
  String get studentPaymentMethods;

  /// No description provided for @studentPaymentInstaPayLink.
  ///
  /// In en, this message translates to:
  /// **'Transfer link'**
  String get studentPaymentInstaPayLink;

  /// No description provided for @studentPaymentInstaPayQr.
  ///
  /// In en, this message translates to:
  /// **'Scan to start the transfer'**
  String get studentPaymentInstaPayQr;

  /// No description provided for @studentPaymentInstaPayMisconfigured.
  ///
  /// In en, this message translates to:
  /// **'InstaPay is not set up correctly. Ask the school owner to update the official payment link and QR code.'**
  String get studentPaymentInstaPayMisconfigured;

  /// No description provided for @studentPaymentOpenInstaPay.
  ///
  /// In en, this message translates to:
  /// **'Open InstaPay payment link'**
  String get studentPaymentOpenInstaPay;

  /// No description provided for @studentPaymentOpenInstaPayFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the InstaPay payment link.'**
  String get studentPaymentOpenInstaPayFailed;

  /// No description provided for @studentPaymentCopyFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not copy the link. Try again.'**
  String get studentPaymentCopyFailed;

  /// No description provided for @studentPaymentInstaPaySteps.
  ///
  /// In en, this message translates to:
  /// **'1. Open the link or scan the QR code and transfer the amount shown. 2. Check the recipient name and confirm the successful transfer in InstaPay. 3. Return here, attach the transfer receipt, and submit it for review. The debt stays pending until the school approves the receipt.'**
  String get studentPaymentInstaPaySteps;

  /// No description provided for @studentPaymentMethodInstaPay.
  ///
  /// In en, this message translates to:
  /// **'InstaPay'**
  String get studentPaymentMethodInstaPay;

  /// No description provided for @studentPaymentMethodPaymob.
  ///
  /// In en, this message translates to:
  /// **'Bank card via Paymob'**
  String get studentPaymentMethodPaymob;

  /// No description provided for @studentPaymentInstaPayStepsTitle.
  ///
  /// In en, this message translates to:
  /// **'Transfer steps'**
  String get studentPaymentInstaPayStepsTitle;

  /// No description provided for @studentPaymentInstaPayStep1Title.
  ///
  /// In en, this message translates to:
  /// **'Open InstaPay'**
  String get studentPaymentInstaPayStep1Title;

  /// No description provided for @studentPaymentInstaPayStep1Body.
  ///
  /// In en, this message translates to:
  /// **'Tap the link or scan the QR code to start the transfer.'**
  String get studentPaymentInstaPayStep1Body;

  /// No description provided for @studentPaymentInstaPayStep2Title.
  ///
  /// In en, this message translates to:
  /// **'Check the transfer details'**
  String get studentPaymentInstaPayStep2Title;

  /// No description provided for @studentPaymentInstaPayStep2Body.
  ///
  /// In en, this message translates to:
  /// **'Send the selected amount and confirm the recipient and successful transfer in InstaPay.'**
  String get studentPaymentInstaPayStep2Body;

  /// No description provided for @studentPaymentInstaPayStep3Title.
  ///
  /// In en, this message translates to:
  /// **'Submit the receipt for review'**
  String get studentPaymentInstaPayStep3Title;

  /// No description provided for @studentPaymentInstaPayStep3Body.
  ///
  /// In en, this message translates to:
  /// **'Upload the receipt image here. The payment remains unapproved until the school owner reviews it.'**
  String get studentPaymentInstaPayStep3Body;

  /// No description provided for @studentPaymentQrUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Could not load the QR code. Use the transfer link instead.'**
  String get studentPaymentQrUnavailable;

  /// No description provided for @studentPaymentQrTapToEnlarge.
  ///
  /// In en, this message translates to:
  /// **'Tap the code to view it larger.'**
  String get studentPaymentQrTapToEnlarge;

  /// No description provided for @studentPaymentHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No payments have been recorded yet.'**
  String get studentPaymentHistoryEmpty;

  /// No description provided for @studentPaymentHistoryShowAll.
  ///
  /// In en, this message translates to:
  /// **'Show all payments'**
  String get studentPaymentHistoryShowAll;

  /// No description provided for @studentPaymentHistoryShowLess.
  ///
  /// In en, this message translates to:
  /// **'Show the latest 3 payments'**
  String get studentPaymentHistoryShowLess;

  /// No description provided for @studentPaymentNoInstaPay.
  ///
  /// In en, this message translates to:
  /// **'InstaPay transfer details are unavailable for this account.'**
  String get studentPaymentNoInstaPay;

  /// No description provided for @studentPaymentNoMethods.
  ///
  /// In en, this message translates to:
  /// **'No payment methods are available for this account right now.'**
  String get studentPaymentNoMethods;

  /// No description provided for @studentPaymentNoPayableOptions.
  ///
  /// In en, this message translates to:
  /// **'No payment types are available for this session.'**
  String get studentPaymentNoPayableOptions;

  /// No description provided for @studentPaymentReceipt.
  ///
  /// In en, this message translates to:
  /// **'Transfer receipt'**
  String get studentPaymentReceipt;

  /// No description provided for @studentPaymentPickReceipt.
  ///
  /// In en, this message translates to:
  /// **'Choose receipt image'**
  String get studentPaymentPickReceipt;

  /// No description provided for @studentPaymentReceiptPickHint.
  ///
  /// In en, this message translates to:
  /// **'After completing the transfer, attach its receipt image to enable submission.'**
  String get studentPaymentReceiptPickHint;

  /// No description provided for @studentPaymentCamera.
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get studentPaymentCamera;

  /// No description provided for @studentPaymentGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get studentPaymentGallery;

  /// No description provided for @studentPaymentReceiptTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The image is larger than 10 MiB.'**
  String get studentPaymentReceiptTooLarge;

  /// No description provided for @studentPaymentReceiptInvalid.
  ///
  /// In en, this message translates to:
  /// **'Choose a JPG, PNG, or WebP image.'**
  String get studentPaymentReceiptInvalid;

  /// No description provided for @studentPaymentSubmitReceipt.
  ///
  /// In en, this message translates to:
  /// **'Submit receipt for review'**
  String get studentPaymentSubmitReceipt;

  /// No description provided for @studentPaymentSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Receipt submitted for teacher review.'**
  String get studentPaymentSubmitted;

  /// No description provided for @studentPaymentSubscription.
  ///
  /// In en, this message translates to:
  /// **'Monthly subscription'**
  String get studentPaymentSubscription;

  /// No description provided for @studentPaymentStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending review'**
  String get studentPaymentStatusPending;

  /// No description provided for @studentPaymentStatusSuccessful.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get studentPaymentStatusSuccessful;

  /// No description provided for @studentPaymentStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get studentPaymentStatusFailed;

  /// No description provided for @studentPaymentStatusOther.
  ///
  /// In en, this message translates to:
  /// **'Payment status'**
  String get studentPaymentStatusOther;

  /// No description provided for @studentPaymentPaymob.
  ///
  /// In en, this message translates to:
  /// **'Pay by Paymob'**
  String get studentPaymentPaymob;

  /// No description provided for @studentPaymentPaymobUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Paymob is not enabled in this app build. Use InstaPay or ask the administrator to enable Paymob.'**
  String get studentPaymentPaymobUnavailable;

  /// No description provided for @studentPaymentPaymobCheckout.
  ///
  /// In en, this message translates to:
  /// **'Pay with Paymob in the app'**
  String get studentPaymentPaymobCheckout;

  /// No description provided for @studentPaymentPaymobCard.
  ///
  /// In en, this message translates to:
  /// **'Bank card (VPC)'**
  String get studentPaymentPaymobCard;

  /// No description provided for @studentPaymentPaymobOnline.
  ///
  /// In en, this message translates to:
  /// **'Online payment (UIG)'**
  String get studentPaymentPaymobOnline;

  /// No description provided for @studentPaymentPaymobCash.
  ///
  /// In en, this message translates to:
  /// **'Cash payment (Paymob)'**
  String get studentPaymentPaymobCash;

  /// No description provided for @studentPaymentPaymobSuccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment successful'**
  String get studentPaymentPaymobSuccessTitle;

  /// No description provided for @studentPaymentPaymobSuccessMessage.
  ///
  /// In en, this message translates to:
  /// **'Your payment of {amount} {currency} is confirmed.'**
  String studentPaymentPaymobSuccessMessage(String amount, String currency);

  /// No description provided for @studentPaymentPaymobContinue.
  ///
  /// In en, this message translates to:
  /// **'Back to payments'**
  String get studentPaymentPaymobContinue;

  /// No description provided for @studentPaymentPaymobFailed.
  ///
  /// In en, this message translates to:
  /// **'The payment did not complete. You can try again.'**
  String get studentPaymentPaymobFailed;

  /// No description provided for @studentPaymentPaymobKeysMissing.
  ///
  /// In en, this message translates to:
  /// **'Checkout could not be started. Try again or use InstaPay.'**
  String get studentPaymentPaymobKeysMissing;

  /// No description provided for @studentPaymentPaymobOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open Paymob checkout.'**
  String get studentPaymentPaymobOpenFailed;

  /// No description provided for @studentPaymentPaymobPending.
  ///
  /// In en, this message translates to:
  /// **'Payment status will update after Paymob confirms it.'**
  String get studentPaymentPaymobPending;

  /// No description provided for @attendanceScanCompleted.
  ///
  /// In en, this message translates to:
  /// **'Student card scanned.'**
  String get attendanceScanCompleted;

  /// No description provided for @attendanceReviewCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Review attendance'**
  String get attendanceReviewCardTitle;

  /// No description provided for @attendanceStudentActive.
  ///
  /// In en, this message translates to:
  /// **'Student is active'**
  String get attendanceStudentActive;

  /// No description provided for @attendanceStudentWalkIn.
  ///
  /// In en, this message translates to:
  /// **'Student is not enrolled with this teacher'**
  String get attendanceStudentWalkIn;

  /// No description provided for @attendanceStudentStatus.
  ///
  /// In en, this message translates to:
  /// **'Membership status'**
  String get attendanceStudentStatus;

  /// No description provided for @attendanceCenterContext.
  ///
  /// In en, this message translates to:
  /// **'Current center'**
  String get attendanceCenterContext;

  /// No description provided for @attendanceSessionGroup.
  ///
  /// In en, this message translates to:
  /// **'Group'**
  String get attendanceSessionGroup;

  /// No description provided for @attendanceStudentScanTitle.
  ///
  /// In en, this message translates to:
  /// **'Record student attendance'**
  String get attendanceStudentScanTitle;

  /// No description provided for @attendanceStudentScanSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Scan the attendance QR shown by the teacher. Location must be enabled to verify you are at the center.'**
  String get attendanceStudentScanSubtitle;

  /// No description provided for @attendanceStudentManualFallback.
  ///
  /// In en, this message translates to:
  /// **'Or enter attendance QR data manually'**
  String get attendanceStudentManualFallback;

  /// No description provided for @attendanceStudentPayloadLabel.
  ///
  /// In en, this message translates to:
  /// **'QR payload'**
  String get attendanceStudentPayloadLabel;

  /// No description provided for @attendanceStudentPayloadHint.
  ///
  /// In en, this message translates to:
  /// **'Paste the copied attendance QR payload'**
  String get attendanceStudentPayloadHint;

  /// No description provided for @attendanceStudentPayloadInvalid.
  ///
  /// In en, this message translates to:
  /// **'QR data is invalid. Scan the official code or paste its full value.'**
  String get attendanceStudentPayloadInvalid;

  /// No description provided for @attendanceLocationServiceRequired.
  ///
  /// In en, this message translates to:
  /// **'Enable location services to record attendance.'**
  String get attendanceLocationServiceRequired;

  /// No description provided for @attendanceLocationPermissionRequired.
  ///
  /// In en, this message translates to:
  /// **'Allow precise location access to record attendance.'**
  String get attendanceLocationPermissionRequired;

  /// No description provided for @attendanceDisplayQrTitle.
  ///
  /// In en, this message translates to:
  /// **'Rotating attendance QR'**
  String get attendanceDisplayQrTitle;

  /// No description provided for @attendanceShowDisplayQr.
  ///
  /// In en, this message translates to:
  /// **'Show attendance QR to students'**
  String get attendanceShowDisplayQr;

  /// No description provided for @attendanceDisplayQrRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh code'**
  String get attendanceDisplayQrRefresh;

  /// No description provided for @attendanceDisplayQrUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Attendance code could not be loaded. Check the settings and retry.'**
  String get attendanceDisplayQrUnavailable;

  /// No description provided for @attendanceDisplayQrExpires.
  ///
  /// In en, this message translates to:
  /// **'Code refreshes in {seconds} seconds'**
  String attendanceDisplayQrExpires(int seconds);

  /// No description provided for @attendanceCurrentGroup.
  ///
  /// In en, this message translates to:
  /// **'Current group'**
  String get attendanceCurrentGroup;

  /// No description provided for @attendanceAbsencesCount.
  ///
  /// In en, this message translates to:
  /// **'Consecutive absences: {count}'**
  String attendanceAbsencesCount(int count);

  /// No description provided for @attendancePendingJoinExists.
  ///
  /// In en, this message translates to:
  /// **'The student already has a join request under review.'**
  String get attendancePendingJoinExists;

  /// No description provided for @attendanceChooseSession.
  ///
  /// In en, this message translates to:
  /// **'Choose the group to record attendance for'**
  String get attendanceChooseSession;

  /// No description provided for @attendanceWillBeCompensation.
  ///
  /// In en, this message translates to:
  /// **'This attendance will be recorded as compensation for an earlier session.'**
  String get attendanceWillBeCompensation;

  /// No description provided for @attendanceHasCompensableSession.
  ///
  /// In en, this message translates to:
  /// **'The student has an earlier session eligible for compensation.'**
  String get attendanceHasCompensableSession;

  /// No description provided for @attendanceAlreadyRecordedPreview.
  ///
  /// In en, this message translates to:
  /// **'Attendance is already recorded for this session.'**
  String get attendanceAlreadyRecordedPreview;

  /// No description provided for @attendanceNoSessionAvailable.
  ///
  /// In en, this message translates to:
  /// **'There is no session in progress right now.'**
  String get attendanceNoSessionAvailable;

  /// No description provided for @attendanceConfirmScan.
  ///
  /// In en, this message translates to:
  /// **'Accept attendance'**
  String get attendanceConfirmScan;

  /// No description provided for @attendanceRejectScan.
  ///
  /// In en, this message translates to:
  /// **'Reject scan'**
  String get attendanceRejectScan;

  /// No description provided for @attendanceScanRejected.
  ///
  /// In en, this message translates to:
  /// **'Scan rejected. No attendance was recorded.'**
  String get attendanceScanRejected;

  /// No description provided for @attendanceScanAccepted.
  ///
  /// In en, this message translates to:
  /// **'Attendance recording approved.'**
  String get attendanceScanAccepted;

  /// No description provided for @attendanceReviewUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Attendance could not be confirmed. Scan the card again to review it.'**
  String get attendanceReviewUnavailable;

  /// No description provided for @attendanceCompensationDecision.
  ///
  /// In en, this message translates to:
  /// **'Compensation session decision'**
  String get attendanceCompensationDecision;

  /// No description provided for @attendanceApproveCompensation.
  ///
  /// In en, this message translates to:
  /// **'Approve compensation'**
  String get attendanceApproveCompensation;

  /// No description provided for @attendanceRejectCompensation.
  ///
  /// In en, this message translates to:
  /// **'Reject compensation'**
  String get attendanceRejectCompensation;

  /// No description provided for @attendanceConfirmCompensationDecision.
  ///
  /// In en, this message translates to:
  /// **'Approve this student\'s compensation attendance?'**
  String get attendanceConfirmCompensationDecision;

  /// No description provided for @attendanceCompensationResolved.
  ///
  /// In en, this message translates to:
  /// **'Compensation decision saved.'**
  String get attendanceCompensationResolved;

  /// No description provided for @attendanceSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Attendance settings'**
  String get attendanceSettingsTitle;

  /// No description provided for @attendanceGeofenceTitle.
  ///
  /// In en, this message translates to:
  /// **'Attendance location range'**
  String get attendanceGeofenceTitle;

  /// No description provided for @attendanceGeofenceDescription.
  ///
  /// In en, this message translates to:
  /// **'Self-scan checks the center location and range linked to the active session. Set the radius for each center.'**
  String get attendanceGeofenceDescription;

  /// No description provided for @attendanceGeofenceNoCenters.
  ///
  /// In en, this message translates to:
  /// **'There are no linked centers to show a location range for.'**
  String get attendanceGeofenceNoCenters;

  /// No description provided for @attendanceGeofenceManage.
  ///
  /// In en, this message translates to:
  /// **'Manage centers and location ranges'**
  String get attendanceGeofenceManage;

  /// No description provided for @attendanceGeofenceRadius.
  ///
  /// In en, this message translates to:
  /// **'Check-in range: {meters} m'**
  String attendanceGeofenceRadius(int meters);

  /// No description provided for @attendanceSessionRecords.
  ///
  /// In en, this message translates to:
  /// **'Session attendance'**
  String get attendanceSessionRecords;

  /// No description provided for @attendanceSessionRecordsEmpty.
  ///
  /// In en, this message translates to:
  /// **'There are no attendance records for this session yet.'**
  String get attendanceSessionRecordsEmpty;

  /// No description provided for @attendanceManualEntry.
  ///
  /// In en, this message translates to:
  /// **'Record manually'**
  String get attendanceManualEntry;

  /// No description provided for @attendanceManualChooseStudent.
  ///
  /// In en, this message translates to:
  /// **'Choose a student to record attendance'**
  String get attendanceManualChooseStudent;

  /// No description provided for @attendanceManualSearch.
  ///
  /// In en, this message translates to:
  /// **'Search students'**
  String get attendanceManualSearch;

  /// No description provided for @attendanceManualNoStudents.
  ///
  /// In en, this message translates to:
  /// **'No active students found in this group.'**
  String get attendanceManualNoStudents;

  /// No description provided for @attendanceManualConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm manual attendance'**
  String get attendanceManualConfirmTitle;

  /// No description provided for @attendanceManualConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Record attendance for {studentName}?'**
  String attendanceManualConfirmBody(Object studentName);

  /// No description provided for @attendanceManualReason.
  ///
  /// In en, this message translates to:
  /// **'Correction reason'**
  String get attendanceManualReason;

  /// No description provided for @attendanceManualReasonRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a reason to correct attendance after the session.'**
  String get attendanceManualReasonRequired;

  /// No description provided for @attendanceManualRecorded.
  ///
  /// In en, this message translates to:
  /// **'Manual attendance was recorded.'**
  String get attendanceManualRecorded;

  /// No description provided for @attendanceManualAlreadyRecorded.
  ///
  /// In en, this message translates to:
  /// **'Attendance was already recorded for this student.'**
  String get attendanceManualAlreadyRecorded;

  /// No description provided for @attendanceManualFailed.
  ///
  /// In en, this message translates to:
  /// **'Manual attendance could not be recorded.'**
  String get attendanceManualFailed;

  /// No description provided for @attendanceStatusPresent.
  ///
  /// In en, this message translates to:
  /// **'Present'**
  String get attendanceStatusPresent;

  /// No description provided for @attendanceStatusAbsent.
  ///
  /// In en, this message translates to:
  /// **'Absent'**
  String get attendanceStatusAbsent;

  /// No description provided for @attendanceStatusPendingCompensation.
  ///
  /// In en, this message translates to:
  /// **'Compensation pending review'**
  String get attendanceStatusPendingCompensation;

  /// No description provided for @attendanceStatusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get attendanceStatusRejected;

  /// No description provided for @attendanceMethodSelfScan.
  ///
  /// In en, this message translates to:
  /// **'Student scan'**
  String get attendanceMethodSelfScan;

  /// No description provided for @attendanceMethodAdminScan.
  ///
  /// In en, this message translates to:
  /// **'Group-admin scan'**
  String get attendanceMethodAdminScan;

  /// No description provided for @attendanceMethodManual.
  ///
  /// In en, this message translates to:
  /// **'Manual entry'**
  String get attendanceMethodManual;

  /// No description provided for @attendanceMethodSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get attendanceMethodSystem;

  /// No description provided for @groupAdminsTitle.
  ///
  /// In en, this message translates to:
  /// **'Group admins'**
  String get groupAdminsTitle;

  /// No description provided for @groupAdminsDescription.
  ///
  /// In en, this message translates to:
  /// **'A group can have up to two students assigned to manage attendance during a session.'**
  String get groupAdminsDescription;

  /// No description provided for @groupAdminsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No admins are assigned to this group.'**
  String get groupAdminsEmpty;

  /// No description provided for @groupAdminsLimitReached.
  ///
  /// In en, this message translates to:
  /// **'This group has reached its limit of two student admins.'**
  String get groupAdminsLimitReached;

  /// No description provided for @groupAdminAppoint.
  ///
  /// In en, this message translates to:
  /// **'Appoint a student admin'**
  String get groupAdminAppoint;

  /// No description provided for @groupAdminRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove group admin'**
  String get groupAdminRemove;

  /// No description provided for @groupAdminConfirmRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove {name} from this group\'s admins?'**
  String groupAdminConfirmRemove(String name);

  /// No description provided for @groupAdminChangeApplied.
  ///
  /// In en, this message translates to:
  /// **'Group admins were updated.'**
  String get groupAdminChangeApplied;

  /// No description provided for @groupAdminChangePending.
  ///
  /// In en, this message translates to:
  /// **'The request was sent to the teacher for approval.'**
  String get groupAdminChangePending;

  /// No description provided for @groupAdminChooseStudent.
  ///
  /// In en, this message translates to:
  /// **'Choose a student from this group'**
  String get groupAdminChooseStudent;

  /// No description provided for @groupAdminLoadMoreStudents.
  ///
  /// In en, this message translates to:
  /// **'Load more students to choose an admin.'**
  String get groupAdminLoadMoreStudents;

  /// No description provided for @groupAdminNoEligibleStudents.
  ///
  /// In en, this message translates to:
  /// **'There are no active students available to appoint.'**
  String get groupAdminNoEligibleStudents;

  /// No description provided for @groupAdminRequestsTitle.
  ///
  /// In en, this message translates to:
  /// **'Group-admin requests'**
  String get groupAdminRequestsTitle;

  /// No description provided for @groupAdminRequestsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Review assistant requests to appoint or remove a group admin.'**
  String get groupAdminRequestsSubtitle;

  /// No description provided for @groupAdminRequestFilter.
  ///
  /// In en, this message translates to:
  /// **'Request status'**
  String get groupAdminRequestFilter;

  /// No description provided for @groupAdminRequestAll.
  ///
  /// In en, this message translates to:
  /// **'All statuses'**
  String get groupAdminRequestAll;

  /// No description provided for @groupAdminRequestPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get groupAdminRequestPending;

  /// No description provided for @groupAdminRequestApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get groupAdminRequestApproved;

  /// No description provided for @groupAdminRequestRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get groupAdminRequestRejected;

  /// No description provided for @groupAdminRequestsEmpty.
  ///
  /// In en, this message translates to:
  /// **'There are no requests with this status.'**
  String get groupAdminRequestsEmpty;

  /// No description provided for @groupAdminApproveRequest.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get groupAdminApproveRequest;

  /// No description provided for @groupAdminConfirmApprove.
  ///
  /// In en, this message translates to:
  /// **'Approve the request affecting {name}?'**
  String groupAdminConfirmApprove(String name);

  /// No description provided for @groupAdminRejectRequest.
  ///
  /// In en, this message translates to:
  /// **'Reject request'**
  String get groupAdminRejectRequest;

  /// No description provided for @groupAdminRejectNote.
  ///
  /// In en, this message translates to:
  /// **'Rejection note (optional)'**
  String get groupAdminRejectNote;

  /// No description provided for @groupAdminRejectNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Enter a short reason for rejection'**
  String get groupAdminRejectNoteHint;

  /// No description provided for @groupAdminRequestDecisionSaved.
  ///
  /// In en, this message translates to:
  /// **'The request decision was saved.'**
  String get groupAdminRequestDecisionSaved;

  /// No description provided for @groupAdminRequestedBy.
  ///
  /// In en, this message translates to:
  /// **'Requested by'**
  String get groupAdminRequestedBy;

  /// No description provided for @groupAdminUnknownRequester.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get groupAdminUnknownRequester;

  /// No description provided for @groupAdminDecisionNote.
  ///
  /// In en, this message translates to:
  /// **'Decision note'**
  String get groupAdminDecisionNote;

  /// No description provided for @groupAdminRequestAppoint.
  ///
  /// In en, this message translates to:
  /// **'Appoint admin'**
  String get groupAdminRequestAppoint;

  /// No description provided for @groupAdminRequestRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove admin'**
  String get groupAdminRequestRemove;

  /// No description provided for @groupAdminAttendanceOpen.
  ///
  /// In en, this message translates to:
  /// **'Record group attendance'**
  String get groupAdminAttendanceOpen;

  /// No description provided for @groupAdminAttendanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Group attendance'**
  String get groupAdminAttendanceTitle;

  /// No description provided for @groupAdminAttendanceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Scan a student card in your group. Your location is used to check the center range.'**
  String get groupAdminAttendanceSubtitle;

  /// No description provided for @groupAdminSessionActive.
  ///
  /// In en, this message translates to:
  /// **'Current session'**
  String get groupAdminSessionActive;

  /// No description provided for @groupAdminSessionAttendance.
  ///
  /// In en, this message translates to:
  /// **'Recorded attendance'**
  String get groupAdminSessionAttendance;

  /// No description provided for @groupAdminSessionAttendanceEmpty.
  ///
  /// In en, this message translates to:
  /// **'No attendance records yet.'**
  String get groupAdminSessionAttendanceEmpty;

  /// No description provided for @groupAdminManualQrFallback.
  ///
  /// In en, this message translates to:
  /// **'Enter a student card code manually'**
  String get groupAdminManualQrFallback;

  /// No description provided for @groupAdminManualQrHint.
  ///
  /// In en, this message translates to:
  /// **'Type or paste the code from the student card'**
  String get groupAdminManualQrHint;

  /// No description provided for @groupAdminSubmitScan.
  ///
  /// In en, this message translates to:
  /// **'Record attendance'**
  String get groupAdminSubmitScan;

  /// No description provided for @groupAdminNoGroupAccess.
  ///
  /// In en, this message translates to:
  /// **'You are not assigned as a group admin.'**
  String get groupAdminNoGroupAccess;

  /// No description provided for @groupAdminNoActiveSession.
  ///
  /// In en, this message translates to:
  /// **'There is no active session for your group right now.'**
  String get groupAdminNoActiveSession;

  /// No description provided for @groupAdminMyGroup.
  ///
  /// In en, this message translates to:
  /// **'My group'**
  String get groupAdminMyGroup;

  /// No description provided for @groupAdminStudentScanned.
  ///
  /// In en, this message translates to:
  /// **'Student card verified'**
  String get groupAdminStudentScanned;

  /// No description provided for @groupAdminStudentId.
  ///
  /// In en, this message translates to:
  /// **'Student ID: {id}'**
  String groupAdminStudentId(String id);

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
  /// **'Search by teacher, center, or subject'**
  String get centerSearchHint;

  /// No description provided for @directoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Teacher and center directory'**
  String get directoryTitle;

  /// No description provided for @directorySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Explore teachers, centers, groups, and their schedules.'**
  String get directorySubtitle;

  /// No description provided for @teacherDirectoryProfile.
  ///
  /// In en, this message translates to:
  /// **'Teacher profile and groups'**
  String get teacherDirectoryProfile;

  /// No description provided for @teacherDirectoryBrowse.
  ///
  /// In en, this message translates to:
  /// **'Browse directory'**
  String get teacherDirectoryBrowse;

  /// No description provided for @teacherTimezone.
  ///
  /// In en, this message translates to:
  /// **'Time zone'**
  String get teacherTimezone;

  /// No description provided for @teacherCenters.
  ///
  /// In en, this message translates to:
  /// **'Teaching centers'**
  String get teacherCenters;

  /// No description provided for @teacherCentersEmpty.
  ///
  /// In en, this message translates to:
  /// **'No centers are listed for this teacher.'**
  String get teacherCentersEmpty;

  /// No description provided for @teacherGroups.
  ///
  /// In en, this message translates to:
  /// **'Groups and schedules'**
  String get teacherGroups;

  /// No description provided for @teacherGroupsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No groups match this search.'**
  String get teacherGroupsEmpty;

  /// No description provided for @teacherGradeFilter.
  ///
  /// In en, this message translates to:
  /// **'Filter by grade or stage'**
  String get teacherGradeFilter;

  /// No description provided for @teacherGradeFilterHint.
  ///
  /// In en, this message translates to:
  /// **'For example: Preparatory 1'**
  String get teacherGradeFilterHint;

  /// No description provided for @teacherGradeFilterClear.
  ///
  /// In en, this message translates to:
  /// **'Clear grade filter'**
  String get teacherGradeFilterClear;

  /// No description provided for @teacherSchedule.
  ///
  /// In en, this message translates to:
  /// **'Weekly schedule'**
  String get teacherSchedule;

  /// No description provided for @teacherGroupRoom.
  ///
  /// In en, this message translates to:
  /// **'Room'**
  String get teacherGroupRoom;

  /// No description provided for @teacherGroupAvailableSeats.
  ///
  /// In en, this message translates to:
  /// **'Available seats: {count}'**
  String teacherGroupAvailableSeats(int count);

  /// No description provided for @teacherGroupDuration.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String teacherGroupDuration(int minutes);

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

  /// No description provided for @groupsStudentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Groups and students'**
  String get groupsStudentsTitle;

  /// No description provided for @groupsStudentsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage classes, schedules, and student membership.'**
  String get groupsStudentsSubtitle;

  /// No description provided for @groupsTab.
  ///
  /// In en, this message translates to:
  /// **'Groups'**
  String get groupsTab;

  /// No description provided for @studentsTab.
  ///
  /// In en, this message translates to:
  /// **'Students'**
  String get studentsTab;

  /// No description provided for @groupCreate.
  ///
  /// In en, this message translates to:
  /// **'Create group'**
  String get groupCreate;

  /// No description provided for @groupEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit group'**
  String get groupEdit;

  /// No description provided for @groupDetails.
  ///
  /// In en, this message translates to:
  /// **'Group details'**
  String get groupDetails;

  /// No description provided for @groupLiveSession.
  ///
  /// In en, this message translates to:
  /// **'In progress now'**
  String get groupLiveSession;

  /// No description provided for @groupSessionUntil.
  ///
  /// In en, this message translates to:
  /// **'Until {time}'**
  String groupSessionUntil(Object time);

  /// No description provided for @groupSchedule.
  ///
  /// In en, this message translates to:
  /// **'Weekly schedule'**
  String get groupSchedule;

  /// No description provided for @groupJoinCodes.
  ///
  /// In en, this message translates to:
  /// **'Join codes'**
  String get groupJoinCodes;

  /// No description provided for @groupName.
  ///
  /// In en, this message translates to:
  /// **'Group name'**
  String get groupName;

  /// No description provided for @groupNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a group name.'**
  String get groupNameRequired;

  /// No description provided for @groupGrade.
  ///
  /// In en, this message translates to:
  /// **'School grade'**
  String get groupGrade;

  /// No description provided for @groupGradeRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose a school stage and grade.'**
  String get groupGradeRequired;

  /// No description provided for @groupStage.
  ///
  /// In en, this message translates to:
  /// **'School stage'**
  String get groupStage;

  /// No description provided for @groupGradeNumber.
  ///
  /// In en, this message translates to:
  /// **'Grade number'**
  String get groupGradeNumber;

  /// No description provided for @groupCenter.
  ///
  /// In en, this message translates to:
  /// **'Center'**
  String get groupCenter;

  /// No description provided for @groupCenterRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose a center.'**
  String get groupCenterRequired;

  /// No description provided for @groupNoCenters.
  ///
  /// In en, this message translates to:
  /// **'Create or join a center before adding a group.'**
  String get groupNoCenters;

  /// No description provided for @groupOpenCenters.
  ///
  /// In en, this message translates to:
  /// **'Manage centers'**
  String get groupOpenCenters;

  /// No description provided for @groupSaved.
  ///
  /// In en, this message translates to:
  /// **'Group saved.'**
  String get groupSaved;

  /// No description provided for @groupRoom.
  ///
  /// In en, this message translates to:
  /// **'Room (optional)'**
  String get groupRoom;

  /// No description provided for @groupCapacity.
  ///
  /// In en, this message translates to:
  /// **'Capacity (optional)'**
  String get groupCapacity;

  /// No description provided for @groupCapacityRange.
  ///
  /// In en, this message translates to:
  /// **'Capacity must be between 1 and 500.'**
  String get groupCapacityRange;

  /// No description provided for @groupPerSessionPrice.
  ///
  /// In en, this message translates to:
  /// **'Per-session price (optional)'**
  String get groupPerSessionPrice;

  /// No description provided for @groupMonthlyPrice.
  ///
  /// In en, this message translates to:
  /// **'Monthly price (optional)'**
  String get groupMonthlyPrice;

  /// No description provided for @groupPriceInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a non-negative amount with up to 2 decimal places.'**
  String get groupPriceInvalid;

  /// No description provided for @groupWhatsapp.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp group link (optional)'**
  String get groupWhatsapp;

  /// No description provided for @groupWhatsappInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid HTTP or HTTPS link.'**
  String get groupWhatsappInvalid;

  /// No description provided for @groupSlotAdd.
  ///
  /// In en, this message translates to:
  /// **'Add weekly session'**
  String get groupSlotAdd;

  /// No description provided for @groupSlotRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove session'**
  String get groupSlotRemove;

  /// No description provided for @groupSlotDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration in minutes'**
  String get groupSlotDuration;

  /// No description provided for @groupSlotsRequired.
  ///
  /// In en, this message translates to:
  /// **'Add at least one weekly session.'**
  String get groupSlotsRequired;

  /// No description provided for @groupSlotsLimit.
  ///
  /// In en, this message translates to:
  /// **'A group can have up to 14 weekly sessions.'**
  String get groupSlotsLimit;

  /// No description provided for @groupSlotDurationRange.
  ///
  /// In en, this message translates to:
  /// **'Duration must be 15–480 minutes, and the session must end on the same day.'**
  String get groupSlotDurationRange;

  /// No description provided for @groupSlotOverlap.
  ///
  /// In en, this message translates to:
  /// **'Sessions in this group cannot overlap.'**
  String get groupSlotOverlap;

  /// No description provided for @groupEffectiveFrom.
  ///
  /// In en, this message translates to:
  /// **'Schedule starts from'**
  String get groupEffectiveFrom;

  /// No description provided for @groupEffectiveFromDefault.
  ///
  /// In en, this message translates to:
  /// **'Use today'**
  String get groupEffectiveFromDefault;

  /// No description provided for @groupRoomConflict.
  ///
  /// In en, this message translates to:
  /// **'Another teacher has a session in this room. Continue anyway?'**
  String get groupRoomConflict;

  /// No description provided for @groupRoomConflictConfirm.
  ///
  /// In en, this message translates to:
  /// **'Continue with room conflict'**
  String get groupRoomConflictConfirm;

  /// No description provided for @groupActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get groupActive;

  /// No description provided for @groupArchived.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get groupArchived;

  /// No description provided for @groupArchiveToggle.
  ///
  /// In en, this message translates to:
  /// **'Keep this group active'**
  String get groupArchiveToggle;

  /// No description provided for @groupNoGroups.
  ///
  /// In en, this message translates to:
  /// **'No groups yet.'**
  String get groupNoGroups;

  /// No description provided for @groupNoStudents.
  ///
  /// In en, this message translates to:
  /// **'No students are enrolled in this group.'**
  String get groupNoStudents;

  /// No description provided for @groupCapacityValue.
  ///
  /// In en, this message translates to:
  /// **'Capacity: {count}'**
  String groupCapacityValue(int count);

  /// No description provided for @studentStatusFilter.
  ///
  /// In en, this message translates to:
  /// **'Membership status'**
  String get studentStatusFilter;

  /// No description provided for @studentGroupFilter.
  ///
  /// In en, this message translates to:
  /// **'Group'**
  String get studentGroupFilter;

  /// No description provided for @allItems.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get allItems;

  /// No description provided for @studentStatusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get studentStatusActive;

  /// No description provided for @studentStatusSuspended.
  ///
  /// In en, this message translates to:
  /// **'Suspended'**
  String get studentStatusSuspended;

  /// No description provided for @studentStatusBlacklisted.
  ///
  /// In en, this message translates to:
  /// **'Blacklisted'**
  String get studentStatusBlacklisted;

  /// No description provided for @studentAbsenceCount.
  ///
  /// In en, this message translates to:
  /// **'Consecutive absences: {count}'**
  String studentAbsenceCount(int count);

  /// No description provided for @studentNoGroup.
  ///
  /// In en, this message translates to:
  /// **'No active group'**
  String get studentNoGroup;

  /// No description provided for @studentsNoStudents.
  ///
  /// In en, this message translates to:
  /// **'No students found.'**
  String get studentsNoStudents;

  /// No description provided for @studentDetails.
  ///
  /// In en, this message translates to:
  /// **'Student details'**
  String get studentDetails;

  /// No description provided for @studentEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get studentEmail;

  /// No description provided for @studentPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get studentPhone;

  /// No description provided for @studentGuardian.
  ///
  /// In en, this message translates to:
  /// **'Guardian'**
  String get studentGuardian;

  /// No description provided for @studentGuardianPhone.
  ///
  /// In en, this message translates to:
  /// **'Guardian phone'**
  String get studentGuardianPhone;

  /// No description provided for @studentProfileCompletion.
  ///
  /// In en, this message translates to:
  /// **'Profile completion: {percentage}%'**
  String studentProfileCompletion(int percentage);

  /// No description provided for @studentActiveGroups.
  ///
  /// In en, this message translates to:
  /// **'Active groups'**
  String get studentActiveGroups;

  /// No description provided for @studentReasonTitle.
  ///
  /// In en, this message translates to:
  /// **'Reason for status change'**
  String get studentReasonTitle;

  /// No description provided for @studentReasonRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a reason.'**
  String get studentReasonRequired;

  /// No description provided for @studentReasonLimit.
  ///
  /// In en, this message translates to:
  /// **'The reason must be no more than 500 characters.'**
  String get studentReasonLimit;

  /// No description provided for @studentUnsuspend.
  ///
  /// In en, this message translates to:
  /// **'Remove suspension'**
  String get studentUnsuspend;

  /// No description provided for @studentBlacklist.
  ///
  /// In en, this message translates to:
  /// **'Blacklist student'**
  String get studentBlacklist;

  /// No description provided for @studentUnblacklist.
  ///
  /// In en, this message translates to:
  /// **'Remove blacklist'**
  String get studentUnblacklist;

  /// No description provided for @studentStatusUpdated.
  ///
  /// In en, this message translates to:
  /// **'Student status updated.'**
  String get studentStatusUpdated;

  /// No description provided for @groupJoinStatic.
  ///
  /// In en, this message translates to:
  /// **'Static join code'**
  String get groupJoinStatic;

  /// No description provided for @groupJoinDynamic.
  ///
  /// In en, this message translates to:
  /// **'Dynamic join code'**
  String get groupJoinDynamic;

  /// No description provided for @groupJoinStaticEnabled.
  ///
  /// In en, this message translates to:
  /// **'Enable static code'**
  String get groupJoinStaticEnabled;

  /// No description provided for @groupJoinDynamicEnabled.
  ///
  /// In en, this message translates to:
  /// **'Enable dynamic code'**
  String get groupJoinDynamicEnabled;

  /// No description provided for @groupJoinRotateStatic.
  ///
  /// In en, this message translates to:
  /// **'Rotate static code'**
  String get groupJoinRotateStatic;

  /// No description provided for @groupJoinRotateDynamic.
  ///
  /// In en, this message translates to:
  /// **'Refresh dynamic code'**
  String get groupJoinRotateDynamic;

  /// No description provided for @groupJoinExpires.
  ///
  /// In en, this message translates to:
  /// **'Expires in {seconds} seconds'**
  String groupJoinExpires(int seconds);

  /// No description provided for @groupJoinUrl.
  ///
  /// In en, this message translates to:
  /// **'Join link'**
  String get groupJoinUrl;

  /// No description provided for @groupJoinSave.
  ///
  /// In en, this message translates to:
  /// **'Save join code settings'**
  String get groupJoinSave;

  /// No description provided for @groupJoinCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard.'**
  String get groupJoinCopied;

  /// No description provided for @groupJoinSaved.
  ///
  /// In en, this message translates to:
  /// **'Join code settings saved.'**
  String get groupJoinSaved;

  /// No description provided for @dayLabel.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get dayLabel;

  /// No description provided for @daySunday.
  ///
  /// In en, this message translates to:
  /// **'Sunday'**
  String get daySunday;

  /// No description provided for @dayMonday.
  ///
  /// In en, this message translates to:
  /// **'Monday'**
  String get dayMonday;

  /// No description provided for @dayTuesday.
  ///
  /// In en, this message translates to:
  /// **'Tuesday'**
  String get dayTuesday;

  /// No description provided for @dayWednesday.
  ///
  /// In en, this message translates to:
  /// **'Wednesday'**
  String get dayWednesday;

  /// No description provided for @dayThursday.
  ///
  /// In en, this message translates to:
  /// **'Thursday'**
  String get dayThursday;

  /// No description provided for @dayFriday.
  ///
  /// In en, this message translates to:
  /// **'Friday'**
  String get dayFriday;

  /// No description provided for @daySaturday.
  ///
  /// In en, this message translates to:
  /// **'Saturday'**
  String get daySaturday;

  /// No description provided for @stagePrimary.
  ///
  /// In en, this message translates to:
  /// **'Primary'**
  String get stagePrimary;

  /// No description provided for @stagePreparatory.
  ///
  /// In en, this message translates to:
  /// **'Preparatory'**
  String get stagePreparatory;

  /// No description provided for @stageSecondary.
  ///
  /// In en, this message translates to:
  /// **'Secondary'**
  String get stageSecondary;

  /// No description provided for @studentGender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get studentGender;

  /// No description provided for @studentBirthDate.
  ///
  /// In en, this message translates to:
  /// **'Date of birth'**
  String get studentBirthDate;

  /// No description provided for @studentGuardianRelation.
  ///
  /// In en, this message translates to:
  /// **'Relationship to guardian'**
  String get studentGuardianRelation;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @qrOpenActions.
  ///
  /// In en, this message translates to:
  /// **'Open QR code actions'**
  String get qrOpenActions;

  /// No description provided for @qrCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy code'**
  String get qrCopy;

  /// No description provided for @qrShare.
  ///
  /// In en, this message translates to:
  /// **'Share QR'**
  String get qrShare;

  /// No description provided for @qrSave.
  ///
  /// In en, this message translates to:
  /// **'Save to phone'**
  String get qrSave;

  /// No description provided for @qrCopied.
  ///
  /// In en, this message translates to:
  /// **'QR payload copied.'**
  String get qrCopied;

  /// No description provided for @qrSaved.
  ///
  /// In en, this message translates to:
  /// **'QR image saved to your photos.'**
  String get qrSaved;

  /// No description provided for @qrActionFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not complete this QR action. Please try again.'**
  String get qrActionFailed;

  /// No description provided for @qrScanInstruction.
  ///
  /// In en, this message translates to:
  /// **'Scan to open or join.'**
  String get qrScanInstruction;

  /// No description provided for @groupWhatsApp.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp group'**
  String get groupWhatsApp;

  /// No description provided for @groupNoSchedule.
  ///
  /// In en, this message translates to:
  /// **'No weekly sessions have been added yet.'**
  String get groupNoSchedule;

  /// No description provided for @linkCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get linkCopy;

  /// No description provided for @linkCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied.'**
  String get linkCopied;

  /// No description provided for @linkOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open this link.'**
  String get linkOpenFailed;

  /// No description provided for @linkCopyFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not copy this link.'**
  String get linkCopyFailed;

  /// No description provided for @scheduleManagementTitle.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get scheduleManagementTitle;

  /// No description provided for @scheduleManagementSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage one-off sessions and schedule changes.'**
  String get scheduleManagementSubtitle;

  /// No description provided for @scheduleDurationSummary.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String scheduleDurationSummary(int minutes);

  /// No description provided for @scheduleDateRange.
  ///
  /// In en, this message translates to:
  /// **'Date range'**
  String get scheduleDateRange;

  /// No description provided for @scheduleFilterGroups.
  ///
  /// In en, this message translates to:
  /// **'Group'**
  String get scheduleFilterGroups;

  /// No description provided for @scheduleAllGroups.
  ///
  /// In en, this message translates to:
  /// **'All groups'**
  String get scheduleAllGroups;

  /// No description provided for @scheduleNoGroups.
  ///
  /// In en, this message translates to:
  /// **'No groups are available.'**
  String get scheduleNoGroups;

  /// No description provided for @scheduleExtraSession.
  ///
  /// In en, this message translates to:
  /// **'Add extra session'**
  String get scheduleExtraSession;

  /// No description provided for @scheduleExtraTitle.
  ///
  /// In en, this message translates to:
  /// **'Add a one-off session'**
  String get scheduleExtraTitle;

  /// No description provided for @scheduleRescheduleTitle.
  ///
  /// In en, this message translates to:
  /// **'Reschedule session'**
  String get scheduleRescheduleTitle;

  /// No description provided for @scheduleMoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Move session'**
  String get scheduleMoveTitle;

  /// No description provided for @scheduleSessionDate.
  ///
  /// In en, this message translates to:
  /// **'Session date'**
  String get scheduleSessionDate;

  /// No description provided for @scheduleSessionTime.
  ///
  /// In en, this message translates to:
  /// **'Start time'**
  String get scheduleSessionTime;

  /// No description provided for @scheduleDurationMinutes.
  ///
  /// In en, this message translates to:
  /// **'Duration in minutes'**
  String get scheduleDurationMinutes;

  /// No description provided for @scheduleOptionalDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration in minutes (optional)'**
  String get scheduleOptionalDuration;

  /// No description provided for @scheduleActionReschedule.
  ///
  /// In en, this message translates to:
  /// **'Change time'**
  String get scheduleActionReschedule;

  /// No description provided for @scheduleActionMove.
  ///
  /// In en, this message translates to:
  /// **'Move to another group'**
  String get scheduleActionMove;

  /// No description provided for @scheduleActionCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel session'**
  String get scheduleActionCancel;

  /// No description provided for @scheduleActionRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore session'**
  String get scheduleActionRestore;

  /// No description provided for @scheduleSessionExtraBadge.
  ///
  /// In en, this message translates to:
  /// **'Extra session'**
  String get scheduleSessionExtraBadge;

  /// No description provided for @scheduleSessionModifiedBadge.
  ///
  /// In en, this message translates to:
  /// **'Modified'**
  String get scheduleSessionModifiedBadge;

  /// No description provided for @scheduleSessionCancelledBadge.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get scheduleSessionCancelledBadge;

  /// No description provided for @scheduleSessionCancelledReason.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get scheduleSessionCancelledReason;

  /// No description provided for @scheduleAddSuccess.
  ///
  /// In en, this message translates to:
  /// **'Extra session added.'**
  String get scheduleAddSuccess;

  /// No description provided for @scheduleRescheduleSuccess.
  ///
  /// In en, this message translates to:
  /// **'Session time updated.'**
  String get scheduleRescheduleSuccess;

  /// No description provided for @scheduleMoveSuccess.
  ///
  /// In en, this message translates to:
  /// **'Session moved.'**
  String get scheduleMoveSuccess;

  /// No description provided for @scheduleCancelSuccess.
  ///
  /// In en, this message translates to:
  /// **'Session cancelled.'**
  String get scheduleCancelSuccess;

  /// No description provided for @scheduleRestoreSuccess.
  ///
  /// In en, this message translates to:
  /// **'Session restored.'**
  String get scheduleRestoreSuccess;

  /// No description provided for @scheduleNoSessions.
  ///
  /// In en, this message translates to:
  /// **'No sessions in this date range.'**
  String get scheduleNoSessions;

  /// No description provided for @scheduleNoSessionsDescription.
  ///
  /// In en, this message translates to:
  /// **'Try another date range or group.'**
  String get scheduleNoSessionsDescription;

  /// No description provided for @scheduleLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get scheduleLoadMore;

  /// No description provided for @scheduleBulkMenu.
  ///
  /// In en, this message translates to:
  /// **'Bulk actions'**
  String get scheduleBulkMenu;

  /// No description provided for @scheduleBulkCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel sessions in range'**
  String get scheduleBulkCancel;

  /// No description provided for @scheduleBulkShift.
  ///
  /// In en, this message translates to:
  /// **'Shift sessions in range'**
  String get scheduleBulkShift;

  /// No description provided for @scheduleBulkRange.
  ///
  /// In en, this message translates to:
  /// **'Affected date range'**
  String get scheduleBulkRange;

  /// No description provided for @scheduleBulkGroups.
  ///
  /// In en, this message translates to:
  /// **'Groups (none selected means all groups)'**
  String get scheduleBulkGroups;

  /// No description provided for @scheduleSelectedGroupCount.
  ///
  /// In en, this message translates to:
  /// **'{count} groups selected'**
  String scheduleSelectedGroupCount(int count);

  /// No description provided for @scheduleGroupLimit.
  ///
  /// In en, this message translates to:
  /// **'Select no more than 100 groups.'**
  String get scheduleGroupLimit;

  /// No description provided for @scheduleShiftMinutes.
  ///
  /// In en, this message translates to:
  /// **'Shift in minutes (negative brings sessions earlier)'**
  String get scheduleShiftMinutes;

  /// No description provided for @scheduleCancelReason.
  ///
  /// In en, this message translates to:
  /// **'Reason (optional)'**
  String get scheduleCancelReason;

  /// No description provided for @scheduleCancelReasonHint.
  ///
  /// In en, this message translates to:
  /// **'Up to 300 characters'**
  String get scheduleCancelReasonHint;

  /// No description provided for @scheduleDurationRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a duration.'**
  String get scheduleDurationRequired;

  /// No description provided for @scheduleDurationRange.
  ///
  /// In en, this message translates to:
  /// **'Duration must be 15–480 minutes.'**
  String get scheduleDurationRange;

  /// No description provided for @scheduleDateRangeInvalid.
  ///
  /// In en, this message translates to:
  /// **'Choose a valid range of no more than 62 days.'**
  String get scheduleDateRangeInvalid;

  /// No description provided for @scheduleShiftInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a non-zero shift between -720 and 720 minutes.'**
  String get scheduleShiftInvalid;

  /// No description provided for @scheduleReasonLimit.
  ///
  /// In en, this message translates to:
  /// **'Reason must be 300 characters or fewer.'**
  String get scheduleReasonLimit;

  /// No description provided for @scheduleConfirmCancelTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel this session?'**
  String get scheduleConfirmCancelTitle;

  /// No description provided for @scheduleConfirmCancelBody.
  ///
  /// In en, this message translates to:
  /// **'The session will be marked cancelled. You can restore it later.'**
  String get scheduleConfirmCancelBody;

  /// No description provided for @scheduleConfirmRestoreTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore this session?'**
  String get scheduleConfirmRestoreTitle;

  /// No description provided for @scheduleConfirmRestoreBody.
  ///
  /// In en, this message translates to:
  /// **'This session will return to the schedule.'**
  String get scheduleConfirmRestoreBody;

  /// No description provided for @scheduleConfirmBulkCancelTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel sessions in this range?'**
  String get scheduleConfirmBulkCancelTitle;

  /// No description provided for @scheduleConfirmBulkCancelBody.
  ///
  /// In en, this message translates to:
  /// **'This applies to the selected groups, or all groups when none are selected.'**
  String get scheduleConfirmBulkCancelBody;

  /// No description provided for @scheduleConfirmBulkShiftTitle.
  ///
  /// In en, this message translates to:
  /// **'Apply this schedule shift?'**
  String get scheduleConfirmBulkShiftTitle;

  /// No description provided for @scheduleConfirmBulkShiftBody.
  ///
  /// In en, this message translates to:
  /// **'This shifts upcoming sessions in the selected date range.'**
  String get scheduleConfirmBulkShiftBody;

  /// No description provided for @scheduleRoomConflictBody.
  ///
  /// In en, this message translates to:
  /// **'The server found a room conflict. Continue only if you have checked and accept it.'**
  String get scheduleRoomConflictBody;

  /// No description provided for @scheduleBulkSuccess.
  ///
  /// In en, this message translates to:
  /// **'Bulk schedule change completed.'**
  String get scheduleBulkSuccess;

  /// No description provided for @scheduleBulkResult.
  ///
  /// In en, this message translates to:
  /// **'Affected: {affected}; skipped: {skipped}.'**
  String scheduleBulkResult(int affected, int skipped);

  /// No description provided for @enrollmentTitle.
  ///
  /// In en, this message translates to:
  /// **'Enrollments'**
  String get enrollmentTitle;

  /// No description provided for @enrollmentSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage group enrollment and student requests.'**
  String get enrollmentSubtitle;

  /// No description provided for @enrollmentStaffRequests.
  ///
  /// In en, this message translates to:
  /// **'Enrollment requests'**
  String get enrollmentStaffRequests;

  /// No description provided for @enrollmentMyRequests.
  ///
  /// In en, this message translates to:
  /// **'My enrollments and requests'**
  String get enrollmentMyRequests;

  /// No description provided for @enrollmentRequestByCode.
  ///
  /// In en, this message translates to:
  /// **'Join with a group code'**
  String get enrollmentRequestByCode;

  /// No description provided for @enrollmentCodeDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter group code'**
  String get enrollmentCodeDialogTitle;

  /// No description provided for @enrollmentCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'Group code'**
  String get enrollmentCodeLabel;

  /// No description provided for @enrollmentCodeHint.
  ///
  /// In en, this message translates to:
  /// **'Paste or type the code'**
  String get enrollmentCodeHint;

  /// No description provided for @enrollmentCodeRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a group code.'**
  String get enrollmentCodeRequired;

  /// No description provided for @enrollmentCodeLimit.
  ///
  /// In en, this message translates to:
  /// **'The code must be 160 characters or fewer.'**
  String get enrollmentCodeLimit;

  /// No description provided for @enrollmentSendRequest.
  ///
  /// In en, this message translates to:
  /// **'Send request'**
  String get enrollmentSendRequest;

  /// No description provided for @enrollmentActiveGroups.
  ///
  /// In en, this message translates to:
  /// **'Current groups'**
  String get enrollmentActiveGroups;

  /// No description provided for @enrollmentPendingRequests.
  ///
  /// In en, this message translates to:
  /// **'Your requests'**
  String get enrollmentPendingRequests;

  /// No description provided for @enrollmentNoActiveGroups.
  ///
  /// In en, this message translates to:
  /// **'You are not enrolled in a group yet.'**
  String get enrollmentNoActiveGroups;

  /// No description provided for @enrollmentNoMyRequests.
  ///
  /// In en, this message translates to:
  /// **'You have no enrollment requests.'**
  String get enrollmentNoMyRequests;

  /// No description provided for @enrollmentNoStaffRequests.
  ///
  /// In en, this message translates to:
  /// **'No requests match this filter.'**
  String get enrollmentNoStaffRequests;

  /// No description provided for @enrollmentRequestTypeJoin.
  ///
  /// In en, this message translates to:
  /// **'Join'**
  String get enrollmentRequestTypeJoin;

  /// No description provided for @enrollmentRequestTypeTransfer.
  ///
  /// In en, this message translates to:
  /// **'Transfer'**
  String get enrollmentRequestTypeTransfer;

  /// No description provided for @enrollmentRequestStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get enrollmentRequestStatusPending;

  /// No description provided for @enrollmentRequestStatusApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get enrollmentRequestStatusApproved;

  /// No description provided for @enrollmentRequestStatusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get enrollmentRequestStatusRejected;

  /// No description provided for @enrollmentRequestStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get enrollmentRequestStatusCancelled;

  /// No description provided for @enrollmentFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get enrollmentFilterAll;

  /// No description provided for @enrollmentFilterStatus.
  ///
  /// In en, this message translates to:
  /// **'Request status'**
  String get enrollmentFilterStatus;

  /// No description provided for @enrollmentStudentName.
  ///
  /// In en, this message translates to:
  /// **'Student'**
  String get enrollmentStudentName;

  /// No description provided for @enrollmentTargetGroup.
  ///
  /// In en, this message translates to:
  /// **'Requested group'**
  String get enrollmentTargetGroup;

  /// No description provided for @enrollmentCurrentGroup.
  ///
  /// In en, this message translates to:
  /// **'Current group'**
  String get enrollmentCurrentGroup;

  /// No description provided for @enrollmentRequestedAt.
  ///
  /// In en, this message translates to:
  /// **'Requested'**
  String get enrollmentRequestedAt;

  /// No description provided for @enrollmentApprove.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get enrollmentApprove;

  /// No description provided for @enrollmentReject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get enrollmentReject;

  /// No description provided for @enrollmentCancelRequest.
  ///
  /// In en, this message translates to:
  /// **'Cancel request'**
  String get enrollmentCancelRequest;

  /// No description provided for @enrollmentRejectTitle.
  ///
  /// In en, this message translates to:
  /// **'Reject request'**
  String get enrollmentRejectTitle;

  /// No description provided for @enrollmentRejectNote.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get enrollmentRejectNote;

  /// No description provided for @enrollmentRejectNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Up to 300 characters'**
  String get enrollmentRejectNoteHint;

  /// No description provided for @enrollmentRejectNoteLimit.
  ///
  /// In en, this message translates to:
  /// **'The note must be 300 characters or fewer.'**
  String get enrollmentRejectNoteLimit;

  /// No description provided for @enrollmentConfirmApproveTitle.
  ///
  /// In en, this message translates to:
  /// **'Approve this request?'**
  String get enrollmentConfirmApproveTitle;

  /// No description provided for @enrollmentConfirmApproveBody.
  ///
  /// In en, this message translates to:
  /// **'The student will be enrolled in the requested group.'**
  String get enrollmentConfirmApproveBody;

  /// No description provided for @enrollmentConfirmCancelTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel your request?'**
  String get enrollmentConfirmCancelTitle;

  /// No description provided for @enrollmentConfirmCancelBody.
  ///
  /// In en, this message translates to:
  /// **'This pending request will be withdrawn.'**
  String get enrollmentConfirmCancelBody;

  /// No description provided for @enrollmentRequestSent.
  ///
  /// In en, this message translates to:
  /// **'Your request was sent.'**
  String get enrollmentRequestSent;

  /// No description provided for @enrollmentRequestCancelled.
  ///
  /// In en, this message translates to:
  /// **'Your request was cancelled.'**
  String get enrollmentRequestCancelled;

  /// No description provided for @enrollmentRequestApproved.
  ///
  /// In en, this message translates to:
  /// **'The student request was approved.'**
  String get enrollmentRequestApproved;

  /// No description provided for @enrollmentRequestRejected.
  ///
  /// In en, this message translates to:
  /// **'The student request was rejected.'**
  String get enrollmentRequestRejected;

  /// No description provided for @enrollmentStudentMoved.
  ///
  /// In en, this message translates to:
  /// **'The student was moved to the selected group.'**
  String get enrollmentStudentMoved;

  /// No description provided for @enrollmentLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more requests'**
  String get enrollmentLoadMore;

  /// No description provided for @enrollmentMoveStudent.
  ///
  /// In en, this message translates to:
  /// **'Move student to another group'**
  String get enrollmentMoveStudent;

  /// No description provided for @enrollmentMoveStudentTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a destination group'**
  String get enrollmentMoveStudentTitle;

  /// No description provided for @enrollmentMoveStudentBody.
  ///
  /// In en, this message translates to:
  /// **'Move this student from {source} to {target}?'**
  String enrollmentMoveStudentBody(String source, String target);

  /// No description provided for @enrollmentMoveChooseGroup.
  ///
  /// In en, this message translates to:
  /// **'Destination group'**
  String get enrollmentMoveChooseGroup;

  /// No description provided for @enrollmentNoCompatibleGroups.
  ///
  /// In en, this message translates to:
  /// **'No active group is available for this student\'s grade.'**
  String get enrollmentNoCompatibleGroups;

  /// No description provided for @enrollmentConfirmMove.
  ///
  /// In en, this message translates to:
  /// **'Move student'**
  String get enrollmentConfirmMove;

  /// No description provided for @adminFinanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Administration finance'**
  String get adminFinanceTitle;

  /// No description provided for @adminFinanceCollectionsTab.
  ///
  /// In en, this message translates to:
  /// **'Collections'**
  String get adminFinanceCollectionsTab;

  /// No description provided for @adminFinancePaymobReviewsTab.
  ///
  /// In en, this message translates to:
  /// **'Paymob reviews'**
  String get adminFinancePaymobReviewsTab;

  /// No description provided for @adminFinanceCommissionsTab.
  ///
  /// In en, this message translates to:
  /// **'Platform commissions'**
  String get adminFinanceCommissionsTab;

  /// No description provided for @adminDashboardPendingPaymentReviews.
  ///
  /// In en, this message translates to:
  /// **'Pending payment receipt reviews'**
  String get adminDashboardPendingPaymentReviews;

  /// No description provided for @adminDashboardPaymobReviews.
  ///
  /// In en, this message translates to:
  /// **'Pending Paymob adjustments'**
  String get adminDashboardPaymobReviews;

  /// No description provided for @adminDashboardOpenPaymobReviews.
  ///
  /// In en, this message translates to:
  /// **'Open Paymob reviews'**
  String get adminDashboardOpenPaymobReviews;

  /// No description provided for @pendingCenterJoinRequests.
  ///
  /// In en, this message translates to:
  /// **'Pending center join requests'**
  String get pendingCenterJoinRequests;

  /// No description provided for @adminFinanceProviderEvent.
  ///
  /// In en, this message translates to:
  /// **'Provider event'**
  String get adminFinanceProviderEvent;

  /// No description provided for @adminFinanceTransaction.
  ///
  /// In en, this message translates to:
  /// **'Transaction'**
  String get adminFinanceTransaction;

  /// No description provided for @adminFinanceProviderAmount.
  ///
  /// In en, this message translates to:
  /// **'Provider confirmed amount'**
  String get adminFinanceProviderAmount;

  /// No description provided for @adminFinancePreviouslyRefunded.
  ///
  /// In en, this message translates to:
  /// **'Previously refunded'**
  String get adminFinancePreviouslyRefunded;

  /// No description provided for @adminFinanceApproveAdjustment.
  ///
  /// In en, this message translates to:
  /// **'Approve adjustment'**
  String get adminFinanceApproveAdjustment;

  /// No description provided for @adminFinanceRejectAdjustment.
  ///
  /// In en, this message translates to:
  /// **'Reject adjustment'**
  String get adminFinanceRejectAdjustment;

  /// No description provided for @adminFinanceStudentDebtAdjustment.
  ///
  /// In en, this message translates to:
  /// **'Student debt adjustment'**
  String get adminFinanceStudentDebtAdjustment;

  /// No description provided for @adminFinanceCommissionReversal.
  ///
  /// In en, this message translates to:
  /// **'Commission reversal'**
  String get adminFinanceCommissionReversal;

  /// No description provided for @adminFinanceCommissionServerValidation.
  ///
  /// In en, this message translates to:
  /// **'The server checks the recorded commission limit.'**
  String get adminFinanceCommissionServerValidation;

  /// No description provided for @adminFinanceDecisionNote.
  ///
  /// In en, this message translates to:
  /// **'Decision note'**
  String get adminFinanceDecisionNote;

  /// No description provided for @adminFinanceDecisionNoteRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a decision note of up to 300 characters.'**
  String get adminFinanceDecisionNoteRequired;

  /// No description provided for @adminFinanceAdjustmentAmountInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid amount with at most two decimal places.'**
  String get adminFinanceAdjustmentAmountInvalid;

  /// No description provided for @adminFinanceNoPaymobReviews.
  ///
  /// In en, this message translates to:
  /// **'There are no pending Paymob reviews.'**
  String get adminFinanceNoPaymobReviews;

  /// No description provided for @adminFinanceCommissionSettings.
  ///
  /// In en, this message translates to:
  /// **'Commission settings'**
  String get adminFinanceCommissionSettings;

  /// No description provided for @adminFinancePerSession.
  ///
  /// In en, this message translates to:
  /// **'Per-session commission (EGP)'**
  String get adminFinancePerSession;

  /// No description provided for @adminFinanceMonthlySubscription.
  ///
  /// In en, this message translates to:
  /// **'Monthly subscription commission (EGP)'**
  String get adminFinanceMonthlySubscription;

  /// No description provided for @adminFinanceCommissionAmountInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount from 0 to 100,000 with at most two decimal places.'**
  String get adminFinanceCommissionAmountInvalid;

  /// No description provided for @adminFinanceSaveSettings.
  ///
  /// In en, this message translates to:
  /// **'Save settings'**
  String get adminFinanceSaveSettings;

  /// No description provided for @adminFinanceSettingsSaved.
  ///
  /// In en, this message translates to:
  /// **'Commission settings saved.'**
  String get adminFinanceSettingsSaved;

  /// No description provided for @adminFinanceAdjustmentResolved.
  ///
  /// In en, this message translates to:
  /// **'Paymob review resolved.'**
  String get adminFinanceAdjustmentResolved;

  /// No description provided for @adminFinanceTeacherSummaries.
  ///
  /// In en, this message translates to:
  /// **'Commission totals by teacher'**
  String get adminFinanceTeacherSummaries;

  /// No description provided for @notificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTitle;

  /// No description provided for @notificationsMarkAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all read'**
  String get notificationsMarkAllRead;

  /// No description provided for @notificationsAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get notificationsAll;

  /// No description provided for @notificationsUnread.
  ///
  /// In en, this message translates to:
  /// **'Unread'**
  String get notificationsUnread;

  /// No description provided for @notificationsEmpty.
  ///
  /// In en, this message translates to:
  /// **'There are no notifications yet.'**
  String get notificationsEmpty;

  /// No description provided for @notificationsNoUnread.
  ///
  /// In en, this message translates to:
  /// **'There are no unread notifications.'**
  String get notificationsNoUnread;

  /// No description provided for @notificationsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load notifications. Check your connection and try again.'**
  String get notificationsLoadError;

  /// No description provided for @notificationsActionError.
  ///
  /// In en, this message translates to:
  /// **'The action could not be completed. Please try again.'**
  String get notificationsActionError;

  /// No description provided for @notificationsMarkedAllRead.
  ///
  /// In en, this message translates to:
  /// **'Notifications marked as read.'**
  String get notificationsMarkedAllRead;

  /// No description provided for @notificationsShareWhatsApp.
  ///
  /// In en, this message translates to:
  /// **'Share on WhatsApp'**
  String get notificationsShareWhatsApp;

  /// No description provided for @notificationsShareError.
  ///
  /// In en, this message translates to:
  /// **'Could not share this notification on WhatsApp.'**
  String get notificationsShareError;

  /// No description provided for @notificationsLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get notificationsLoadMore;

  /// No description provided for @notificationsRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get notificationsRetry;

  /// No description provided for @auditTitle.
  ///
  /// In en, this message translates to:
  /// **'Audit log'**
  String get auditTitle;

  /// No description provided for @auditSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Review administrative actions in the teacher workspace.'**
  String get auditSubtitle;

  /// No description provided for @auditTargetFilter.
  ///
  /// In en, this message translates to:
  /// **'Filter by affected user'**
  String get auditTargetFilter;

  /// No description provided for @auditTargetId.
  ///
  /// In en, this message translates to:
  /// **'User ID (UUID)'**
  String get auditTargetId;

  /// No description provided for @auditInvalidTargetId.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid UUID.'**
  String get auditInvalidTargetId;

  /// No description provided for @auditClearFilter.
  ///
  /// In en, this message translates to:
  /// **'Clear filter'**
  String get auditClearFilter;

  /// No description provided for @auditApplyFilter.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get auditApplyFilter;

  /// No description provided for @auditAllTargets.
  ///
  /// In en, this message translates to:
  /// **'All affected users'**
  String get auditAllTargets;

  /// No description provided for @auditFilteredTarget.
  ///
  /// In en, this message translates to:
  /// **'Filtered by affected user'**
  String get auditFilteredTarget;

  /// No description provided for @auditActor.
  ///
  /// In en, this message translates to:
  /// **'Actor'**
  String get auditActor;

  /// No description provided for @auditTarget.
  ///
  /// In en, this message translates to:
  /// **'Target'**
  String get auditTarget;

  /// No description provided for @auditSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get auditSystem;

  /// No description provided for @auditCreatedAt.
  ///
  /// In en, this message translates to:
  /// **'Event time'**
  String get auditCreatedAt;

  /// No description provided for @auditAction.
  ///
  /// In en, this message translates to:
  /// **'Action'**
  String get auditAction;

  /// No description provided for @auditReason.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get auditReason;

  /// No description provided for @auditDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Event details'**
  String get auditDetailsTitle;

  /// No description provided for @auditEmpty.
  ///
  /// In en, this message translates to:
  /// **'There are no audit events.'**
  String get auditEmpty;

  /// No description provided for @auditLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load the audit log. Check your connection and try again.'**
  String get auditLoadError;

  /// No description provided for @auditRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get auditRetry;

  /// No description provided for @auditLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get auditLoadMore;

  /// No description provided for @auditLoadMoreRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry loading more'**
  String get auditLoadMoreRetry;

  /// No description provided for @auditLoadMoreError.
  ///
  /// In en, this message translates to:
  /// **'Could not load more events. Please try again.'**
  String get auditLoadMoreError;

  /// No description provided for @connectivityTitle.
  ///
  /// In en, this message translates to:
  /// **'Service connection'**
  String get connectivityTitle;

  /// No description provided for @connectivityChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking server response'**
  String get connectivityChecking;

  /// No description provided for @connectivityAvailable.
  ///
  /// In en, this message translates to:
  /// **'Server is responding'**
  String get connectivityAvailable;

  /// No description provided for @connectivityUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Could not verify the server connection'**
  String get connectivityUnavailable;

  /// No description provided for @connectivityNotChecked.
  ///
  /// In en, this message translates to:
  /// **'Not checked yet'**
  String get connectivityNotChecked;

  /// No description provided for @connectivityLastChecked.
  ///
  /// In en, this message translates to:
  /// **'Last checked: {time}'**
  String connectivityLastChecked(String time);

  /// No description provided for @connectivityCheckNow.
  ///
  /// In en, this message translates to:
  /// **'Check now'**
  String get connectivityCheckNow;

  /// No description provided for @attendancePaymentFree.
  ///
  /// In en, this message translates to:
  /// **'Free session'**
  String get attendancePaymentFree;

  /// No description provided for @attendancePaymentPaid.
  ///
  /// In en, this message translates to:
  /// **'Session paid'**
  String get attendancePaymentPaid;

  /// No description provided for @attendancePaymentMonthly.
  ///
  /// In en, this message translates to:
  /// **'Covered by monthly subscription'**
  String get attendancePaymentMonthly;

  /// No description provided for @attendancePaymentWallet.
  ///
  /// In en, this message translates to:
  /// **'Covered by student balance'**
  String get attendancePaymentWallet;

  /// No description provided for @attendancePaymentPending.
  ///
  /// In en, this message translates to:
  /// **'Payment under review'**
  String get attendancePaymentPending;

  /// No description provided for @attendancePaymentPartial.
  ///
  /// In en, this message translates to:
  /// **'Payment incomplete'**
  String get attendancePaymentPartial;

  /// No description provided for @attendancePaymentUnpaid.
  ///
  /// In en, this message translates to:
  /// **'Not paid yet'**
  String get attendancePaymentUnpaid;

  /// No description provided for @attendancePaymentCompensation.
  ///
  /// In en, this message translates to:
  /// **'Compensation session'**
  String get attendancePaymentCompensation;

  /// No description provided for @attendanceCollectCash.
  ///
  /// In en, this message translates to:
  /// **'Collect cash'**
  String get attendanceCollectCash;

  /// No description provided for @attendanceCompleteAttendance.
  ///
  /// In en, this message translates to:
  /// **'Record attendance'**
  String get attendanceCompleteAttendance;

  /// No description provided for @attendanceConfirmCashPayment.
  ///
  /// In en, this message translates to:
  /// **'Confirm cash received'**
  String get attendanceConfirmCashPayment;

  /// No description provided for @attendanceCashReceivedConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm that you received the cash from the student before recording it.'**
  String get attendanceCashReceivedConfirm;

  /// No description provided for @attendanceCashPerSession.
  ///
  /// In en, this message translates to:
  /// **'Pay for this session'**
  String get attendanceCashPerSession;

  /// No description provided for @attendanceCashMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly subscription'**
  String get attendanceCashMonthly;

  /// No description provided for @attendanceCashPaymentSuccess.
  ///
  /// In en, this message translates to:
  /// **'Cash payment recorded. Recording attendance now.'**
  String get attendanceCashPaymentSuccess;

  /// No description provided for @attendancePaymentAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get attendancePaymentAmount;

  /// No description provided for @attendanceCashRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry payment recording with the same request ID'**
  String get attendanceCashRetry;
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
