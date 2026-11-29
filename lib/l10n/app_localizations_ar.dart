// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get authFooterPrivacy => 'خصوصيتك تهمنا';

  @override
  String get authFooterSecure => 'دخول آمن';

  @override
  String get authFooterLearning => 'تعلم بثقة';

  @override
  String get appName => 'Smart Teacher ERP';

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get register => 'إنشاء حساب طالب';

  @override
  String get fullName => 'الاسم ثلاثي';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get phoneNumber => 'رقم الهاتف';

  @override
  String get password => 'كلمة المرور';

  @override
  String get confirmPassword => 'تأكيد كلمة المرور';

  @override
  String get verifyOtp => 'تأكيد الرمز';

  @override
  String get enterOtpCode => 'أدخل رمز التحقق المرسل لبريدك';

  @override
  String get dontHaveAccount => 'ليس لديك حساب؟';

  @override
  String get alreadyHaveAccount => 'لديك حساب بالفعل؟';

  @override
  String get fieldRequired => 'هذا الحقل مطلوب';

  @override
  String get invalidEmail => 'البريد الإلكتروني غير صالح';

  @override
  String get invalidPhone => 'رقم الهاتف غير صالح';

  @override
  String get authWelcomeBack => 'أهلًا بعودتك';

  @override
  String get authLoginSubtitle =>
      'سجّل الدخول للمتابعة إلى مساحة التعلّم الخاصة بك.';

  @override
  String get authContinueWithGoogle => 'المتابعة باستخدام Google';

  @override
  String get authOrContinueWith => 'أو تابع باستخدام';

  @override
  String get authNoAccount => 'أول مرة تستخدم Smart Teacher؟';

  @override
  String get authHaveAccount => 'لديك حساب بالفعل؟';

  @override
  String get authCreateAccount => 'إنشاء حساب';

  @override
  String get authRegisterSubtitle =>
      'أنشئ حساب طالب باستخدام اسمك وبريدك الإلكتروني.';

  @override
  String get takePhoto => 'التقاط صورة';

  @override
  String get chooseFromGallery => 'اختيار من المعرض';

  @override
  String get profileImageTooLarge =>
      'حجم الصورة أكبر من 5 ميجابايت. اختر صورة أصغر.';

  @override
  String get profileImagePickFailed =>
      'تعذر فتح الكاميرا أو معرض الصور. تحقق من الأذونات وحاول مرة أخرى.';

  @override
  String get profileCompletionTitle => 'أكمل بياناتك';

  @override
  String get profileCompletionSubtitle =>
      'أكمل البيانات الأساسية للمتابعة إلى حسابك.';

  @override
  String get profileCompletionProgress => 'نسبة اكتمال الملف';

  @override
  String get profilePhoneLabel => 'رقم هاتفك المحمول';

  @override
  String get profileGuardianName => 'اسم ولي الأمر';

  @override
  String get profileGuardianPhone => 'رقم هاتف ولي الأمر';

  @override
  String get profileGuardianRelation => 'صلة القرابة';

  @override
  String get profileGender => 'النوع (اختياري)';

  @override
  String get profileDateOfBirth => 'تاريخ الميلاد (اختياري)';

  @override
  String get profileSelectOption => 'اختر';

  @override
  String get profileMale => 'ذكر';

  @override
  String get profileFemale => 'أنثى';

  @override
  String get profileRelationFather => 'الأب';

  @override
  String get profileRelationMother => 'الأم';

  @override
  String get profileRelationBrother => 'الأخ';

  @override
  String get profileRelationSister => 'الأخت';

  @override
  String get profileRelationUncle => 'العم أو الخال';

  @override
  String get profileRelationAunt => 'العمة أو الخالة';

  @override
  String get profileRelationGrandfather => 'الجد';

  @override
  String get profileRelationGrandmother => 'الجدة';

  @override
  String get profileRelationOther => 'أخرى';

  @override
  String get profileInvalidPhone =>
      'أدخل 11 رقمًا يبدأ بـ010 أو 011 أو 012 أو 015.';

  @override
  String get profileGuardianPhoneMustDiffer =>
      'يجب أن يختلف هاتف ولي الأمر عن رقم هاتفك.';

  @override
  String get profileDateInvalid => 'اختر تاريخًا صحيحًا لا يتجاوز 100 سنة.';

  @override
  String get profileSaveContinue => 'حفظ ومتابعة';

  @override
  String get profileLoadRetry => 'إعادة المحاولة';

  @override
  String get roleDiscoveryTitle => 'مساحات حسابك';

  @override
  String get roleDiscoverySubtitle =>
      'اختر إحدى المساحات الممنوحة لحسابك للمتابعة.';

  @override
  String get roleDiscoveryContinue => 'متابعة';

  @override
  String get roleDiscoveryNoRoles =>
      'لم يتم العثور على أدوار مرتبطة بهذا الحساب.';

  @override
  String get roleDiscoveryUnsupported =>
      'لا تتوفر مساحة مدعومة لهذا الدور حاليًا.';

  @override
  String get authAssistantAccount => 'هل أنت مساعد؟';

  @override
  String get authActivateAssistant => 'تفعيل الحساب';

  @override
  String get authActivationSubtitle =>
      'أدخل البريد والرمز المكوّن من 6 أرقام الذي يصلك بعد أول محاولة تسجيل دخول.';

  @override
  String get authOtpSent => 'أرسلنا رمز التحقق إلى بريدك الإلكتروني.';

  @override
  String get authStudentVerified => 'تم تأكيد حسابك. يمكنك تسجيل الدخول الآن.';

  @override
  String get authInvalidName => 'أدخل اسمًا لا يزيد على 100 حرف.';

  @override
  String get authEmailTooLong =>
      'يجب ألا يزيد البريد الإلكتروني على 256 حرفًا.';

  @override
  String get authPasswordRequired => 'أدخل كلمة المرور.';

  @override
  String get authPasswordTooShort => 'يجب ألا تقل كلمة المرور عن 6 أحرف.';

  @override
  String get authPasswordNeedsDigit =>
      'يجب أن تحتوي كلمة المرور على رقم واحد على الأقل.';

  @override
  String get authOtpInvalid =>
      'أدخل الأرقام الستة كاملةً باستخدام الأرقام فقط.';

  @override
  String get authRequestInvalid => 'راجع البيانات وحاول مرة أخرى.';

  @override
  String get authGenericErrorTitle => 'تعذر إكمال العملية';

  @override
  String get authLoginErrorTitle => 'تعذر تسجيل الدخول';

  @override
  String get authRegisterErrorTitle => 'تعذر إنشاء الحساب';

  @override
  String get authVerifyErrorTitle => 'تعذر التحقق من الرمز';

  @override
  String get authActivationErrorTitle => 'تعذر تفعيل الحساب';

  @override
  String get authGoogleErrorTitle => 'تعذر تسجيل الدخول عبر Google';

  @override
  String get authInvalidCredentials =>
      'البريد أو كلمة المرور أو رمز التحقق غير صحيح.';

  @override
  String get authConflict =>
      'لا يمكن تنفيذ هذا الإجراء على حالة الحساب الحالية.';

  @override
  String get authUnavailable => 'الخدمة غير متاحة مؤقتًا. حاول لاحقًا.';

  @override
  String get authNetworkError => 'تعذر الاتصال. تحقق من الشبكة وحاول مرة أخرى.';

  @override
  String get authGenericError => 'حدث خطأ. حاول مرة أخرى.';

  @override
  String get authGoogleConfigMissing =>
      'تسجيل الدخول عبر Google غير مهيأ لهذا الإصدار.';

  @override
  String get authGoogleSignInFailed =>
      'تعذر إكمال تسجيل الدخول عبر Google. حاول مرة أخرى.';

  @override
  String get designPreview => 'معاينة نظام التصميم';

  @override
  String get designPreviewDescription =>
      'عرض تجريبي للمكوّنات في الثيمين الفاتح والداكن.';

  @override
  String get designPreviewTheme => 'المظهر';

  @override
  String get lightTheme => 'فاتح';

  @override
  String get darkTheme => 'داكن';

  @override
  String get typography => 'الخطوط والعناوين';

  @override
  String get displayStyle => 'عنوان عرض';

  @override
  String get headlineStyle => 'عنوان رئيسي';

  @override
  String get titleStyle => 'عنوان بطاقة';

  @override
  String get bodyStyle => 'نص أساسي';

  @override
  String get components => 'المكوّنات';

  @override
  String get fields => 'الحقول';

  @override
  String get previewCardTitle => 'بطاقة معاينة';

  @override
  String get previewCardBody => 'مساحة هادئة لعرض المعلومات المهمة بوضوح.';

  @override
  String get previewNameHint => 'اكتب اسمًا للتجربة';

  @override
  String get buttons => 'الأزرار';

  @override
  String get primaryAction => 'إجراء أساسي';

  @override
  String get secondaryAction => 'إجراء ثانوي';

  @override
  String get textAction => 'إجراء نصي';

  @override
  String get destructiveAction => 'إجراء خطر';

  @override
  String get disabledAction => 'معطّل';

  @override
  String get toggleLoading => 'تبديل حالة التحميل';

  @override
  String get successStatus => 'مكتمل';

  @override
  String get pendingStatus => 'قيد الانتظار';

  @override
  String get errorStatus => 'يحتاج إلى مراجعة';

  @override
  String get infoStatus => 'معلومة';

  @override
  String get showPassword => 'إظهار كلمة المرور';

  @override
  String get hidePassword => 'إخفاء كلمة المرور';

  @override
  String get language => 'اللغة';

  @override
  String get teacherWorkspace => 'مساحة المعلم';

  @override
  String get assistantWorkspace => 'مساحة المساعد';

  @override
  String get studentWorkspace => 'مساحة الطالب';

  @override
  String get administratorWorkspace => 'مساحة الإدارة';

  @override
  String get home => 'الرئيسية';

  @override
  String get groups => 'المجموعات';

  @override
  String get schedule => 'الجدول';

  @override
  String get more => 'المزيد';

  @override
  String get studentSchedule => 'جدولي';

  @override
  String get studentCard => 'بطاقتي';

  @override
  String get profile => 'حسابي';

  @override
  String get teachers => 'المعلمون';

  @override
  String get centers => 'المراكز';

  @override
  String get requests => 'الطلبات';

  @override
  String get sectionComingSoon => 'سيظهر محتوى هذا القسم عند ربطه بخدماته.';

  @override
  String get sessionsTitle => 'الأجهزة والجلسات';

  @override
  String get sessionsRefresh => 'تحديث الجلسات';

  @override
  String get sessionsCurrentDevice => 'هذا الجهاز';

  @override
  String get sessionsOtherDevice => 'جهاز آخر';

  @override
  String get sessionsCreatedAt => 'تاريخ تسجيل الدخول';

  @override
  String get sessionsLastActive => 'آخر نشاط';

  @override
  String get sessionsLogoutCurrent => 'تسجيل الخروج من هذا الجهاز';

  @override
  String get sessionsLogoutAll => 'تسجيل الخروج من كل الأجهزة';

  @override
  String get sessionsRevoke => 'تسجيل خروج هذا الجهاز';

  @override
  String get sessionsEmpty => 'لا توجد جلسات نشطة.';

  @override
  String get sessionsLogoutCurrentTitle => 'تسجيل الخروج من هذا الجهاز؟';

  @override
  String get sessionsLogoutCurrentBody =>
      'ستحتاج إلى تسجيل الدخول مرة أخرى لاستخدام هذا الجهاز.';

  @override
  String get sessionsLogoutAllTitle => 'تسجيل الخروج من كل الأجهزة؟';

  @override
  String get sessionsLogoutAllBody =>
      'سيُنهي هذا الإجراء جلسات حسابك على كل الأجهزة.';

  @override
  String get sessionsRevokeTitle => 'تسجيل خروج هذا الجهاز؟';

  @override
  String get sessionsRevokeBody =>
      'سيحتاج هذا الجهاز إلى تسجيل الدخول مرة أخرى.';

  @override
  String get sessionsConfirm => 'تسجيل الخروج';

  @override
  String get sessionsCancel => 'إلغاء';

  @override
  String get authForgotPassword => 'نسيت كلمة المرور؟';

  @override
  String get passwordResetTitle => 'استعادة كلمة المرور';

  @override
  String get passwordResetSubtitle =>
      'أدخل بريد حسابك لإرسال رمز تحقق لمرة واحدة.';

  @override
  String get passwordResetSendCode => 'إرسال رمز التحقق';

  @override
  String get passwordResetCodeSent => 'أرسلنا رمز التحقق إلى بريدك الإلكتروني.';

  @override
  String get passwordResetVerifyCode => 'تحقق من الرمز';

  @override
  String get passwordResetNewPassword => 'أنشئ كلمة مرور جديدة';

  @override
  String get passwordResetSave => 'حفظ كلمة المرور الجديدة';

  @override
  String get passwordChangeTitle => 'تغيير كلمة المرور';

  @override
  String get passwordSetTitle => 'تعيين كلمة المرور';

  @override
  String get passwordCurrentPassword => 'كلمة المرور الحالية';

  @override
  String get passwordConfirmNew => 'تأكيد كلمة المرور الجديدة';

  @override
  String get passwordMissingDigit => 'أضف رقمًا واحدًا على الأقل.';

  @override
  String get passwordTooShort => 'استخدم 6 أحرف على الأقل.';

  @override
  String get passwordMismatch => 'كلمتا المرور غير متطابقتين.';

  @override
  String get passwordMustDiffer => 'اختر كلمة مرور مختلفة عن الحالية.';

  @override
  String get passwordResetSuccess =>
      'تم تحديث كلمة المرور. سجّل الدخول باستخدامها.';

  @override
  String get passwordUpdateSuccess => 'تم تحديث كلمة المرور.';

  @override
  String get passwordResetBackToLogin => 'العودة لتسجيل الدخول';

  @override
  String get passwordCodeExpires => 'تنتهي صلاحية الرمز خلال';

  @override
  String get passwordResendIn => 'يمكنك طلب رمز آخر بعد';

  @override
  String get passwordResend => 'إرسال رمز آخر';

  @override
  String get passwordOtp => 'رمز تحقق من 6 أرقام';

  @override
  String get passwordDone => 'تم';

  @override
  String get teacherRequestTitle => 'الانضمام كمعلم';

  @override
  String get teacherRequestSubtitle =>
      'أكد بريدك الإلكتروني وشارك رمز الطلب مع أحد المعلمين لمراجعته.';

  @override
  String get teacherRequestSubject => 'المادة التي تدرسها';

  @override
  String get teacherRequestNote => 'ملاحظة إضافية';

  @override
  String get teacherRequestNoteOptional => 'اختياري — حتى 300 حرف';

  @override
  String get teacherRequestSubmit => 'إرسال رمز التحقق';

  @override
  String get teacherRequestOtpTitle => 'تأكيد البريد الإلكتروني';

  @override
  String get teacherRequestOtpSubtitle =>
      'أدخل الرمز المكوّن من 6 أرقام المرسل إلى بريدك.';

  @override
  String get teacherRequestVerify => 'تأكيد وإنشاء رمز الطلب';

  @override
  String get teacherRequestResend => 'إرسال رمز آخر';

  @override
  String get teacherRequestCodeExpired =>
      'انتهت صلاحية الرمز. اطلب رمزًا جديدًا للمتابعة.';

  @override
  String get teacherRequestQrTitle => 'رمز طلبك';

  @override
  String get teacherRequestQrSubtitle =>
      'اعرض هذا الرمز على أحد المعلمين. يُستخدم مرة واحدة وتنتهي صلاحيته قريبًا.';

  @override
  String get teacherRequestQrExpires => 'تنتهي صلاحية الرمز خلال';

  @override
  String get teacherRequestRefreshStatus => 'تحديث حالة الطلب';

  @override
  String get teacherRequestStatusUnknown => 'لم يتم التحقق من الحالة بعد';

  @override
  String get teacherRequestStatusPending => 'الطلب قيد المراجعة';

  @override
  String get teacherRequestStatusApproved => 'تمت الموافقة على الطلب';

  @override
  String get teacherRequestStatusRejected => 'تم رفض الطلب';

  @override
  String get teacherRequestStatusExpired => 'انتهت صلاحية الطلب';

  @override
  String get teacherRequestDecisionNote => 'ملاحظة المراجعة';

  @override
  String get teacherRequestScannerTitle => 'مراجعة طلب معلم';

  @override
  String get teacherRequestScannerSubtitle =>
      'امسح رمز الطلب لعرض بياناته قبل اتخاذ القرار.';

  @override
  String get teacherRequestScannerHint => 'ضع الرمز داخل الإطار';

  @override
  String get teacherRequestScanAgain => 'مسح رمز آخر';

  @override
  String get teacherRequestPreviewTitle => 'بيانات الطلب';

  @override
  String get teacherRequestApprove => 'موافقة';

  @override
  String get teacherRequestReject => 'رفض';

  @override
  String get teacherRequestReason => 'السبب (اختياري)';

  @override
  String get teacherRequestReasonHint => 'أضف ملاحظة قصيرة لصاحب الطلب';

  @override
  String get teacherRequestApproveSuccess => 'تمت الموافقة على طلب المعلم.';

  @override
  String get teacherRequestRejectSuccess => 'تم رفض طلب المعلم.';

  @override
  String get teacherRequestInvalidQr => 'رمز QR هذا لا يخص طلب معلم صالحًا.';

  @override
  String get teacherRequestCameraUnavailable =>
      'الكاميرا غير متاحة. تحقق من إذن استخدامها ثم حاول مجددًا.';

  @override
  String get teacherRequestScanEntry => 'مراجعة طلب عبر QR';

  @override
  String get teacherRequestBackToLogin => 'العودة لتسجيل الدخول';

  @override
  String get teacherRequestEditDetails => 'تعديل بيانات الطلب';

  @override
  String get teacherRequestCheckingStatus => 'جارٍ التحقق من حالة الطلب…';

  @override
  String get teacherRequestLoginPrompt => 'هل ترغب في الانضمام كمعلم؟';

  @override
  String get teacherRequestEntry => 'طلب تفعيل معلم';

  @override
  String get teacherRequestHomeDescription =>
      'امسح رمز QR الخاص بالمتقدم لمراجعة طلب انضمامه كمعلم.';

  @override
  String get teacherRequestCancel => 'إلغاء';

  @override
  String get teacherRequestToggleTorch => 'تشغيل أو إيقاف الفلاش';
}
