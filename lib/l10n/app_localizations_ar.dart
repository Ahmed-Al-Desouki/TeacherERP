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
  String get workspaceSwitch => 'تبديل مساحة العمل';

  @override
  String get teacherSpaces => 'مساحات المدرسين';

  @override
  String get centersSection => 'السناتر';

  @override
  String get activeWorkspace => 'المساحة الحالية';

  @override
  String get activeStatus => 'نشط';

  @override
  String get suspendedStatus => 'موقوف';

  @override
  String get ownerRole => 'مالك';

  @override
  String get assistantRole => 'مساعد';

  @override
  String get studentRole => 'طالب';

  @override
  String get centerDetails => 'تفاصيل السنتر';

  @override
  String get notifications => 'الإشعارات';

  @override
  String get notificationsUnavailable =>
      'لا تتوفر بيانات عدد الإشعارات حاليًا.';

  @override
  String get workspaceSelectBeforeDashboard =>
      'اختر مساحة نشطة لعرض بياناتها ومتابعة العمل.';

  @override
  String get dashboardGreeting => 'أهلًا بك';

  @override
  String get teacherDashboardTitle => 'ملخص مساحة المدرس';

  @override
  String get assistantDashboardTitle => 'مساحة عمل المساعد';

  @override
  String get studentDashboardTitle => 'مساحة الطالب';

  @override
  String get administratorDashboardTitle => 'نبض المنصة';

  @override
  String get openAttendanceQr => 'فتح سجل الحضور والـ QR';

  @override
  String get scanQr => 'مسح QR';

  @override
  String get attendance => 'الحضور';

  @override
  String get qrNavigationBadge => 'الحضور';

  @override
  String get liveSession => 'جلسة مباشرة';

  @override
  String get noLiveSession => 'لا توجد جلسة مباشرة الآن';

  @override
  String get activeGroups => 'المجموعات النشطة';

  @override
  String get activeStudents => 'الطلاب النشطون';

  @override
  String get students => 'الطلاب';

  @override
  String get pendingEnrollments => 'طلبات الالتحاق المعلقة';

  @override
  String get pendingPayments => 'مراجعات الدفع المعلقة';

  @override
  String get sessionsToday => 'حصص اليوم';

  @override
  String get collectedThisMonth => 'المحصل هذا الشهر';

  @override
  String get pendingAmount => 'مبالغ قيد المراجعة';

  @override
  String get outstandingDebt => 'الديون المستحقة';

  @override
  String get platformCommission => 'عمولة المنصة المستحقة';

  @override
  String get upcomingSessions => 'الحصص القادمة';

  @override
  String get noUpcomingSessions => 'لا توجد حصص قادمة.';

  @override
  String get pendingTeacherRequests => 'طلبات المدرسين المعلقة';

  @override
  String get pendingCenterRequests => 'طلبات انضمام السناتر';

  @override
  String get pendingReceiptReviews => 'إيصالات بانتظار المراجعة';

  @override
  String get pendingPaymobReviews => 'مراجعات Paymob المعلقة';

  @override
  String get workspaceRetry => 'إعادة المحاولة';

  @override
  String get noTeacherSpaces => 'لا توجد مساحات مدرسين مرتبطة بحسابك.';

  @override
  String get noCenters => 'لا توجد سناتر مرتبطة بحسابك.';

  @override
  String get assistantDashboardUnavailable =>
      'سيظهر ملخص العمل عند توفر بياناته في الخدمة.';

  @override
  String get studentDashboardUnavailable =>
      'سيظهر ملخص الطالب عند توفر بياناته في الخدمة.';

  @override
  String get roleMore => 'المزيد';

  @override
  String get onboardingFallbackTitle => 'تعذر فتح خطوة الإعداد';

  @override
  String get onboardingFallbackDescription =>
      'يمكنك تسجيل الخروج ثم تسجيل الدخول مجددًا للمتابعة.';

  @override
  String get authLogout => 'تسجيل الخروج';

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
  String get dashboardBrand => 'سمارت تيتشر';

  @override
  String get teacherRequestCancel => 'إلغاء';

  @override
  String get teacherRequestToggleTorch => 'تشغيل أو إيقاف الفلاش';

  @override
  String get outstandingDebtCount => 'عدد الديون المستحقة';

  @override
  String get moreWorkspaceSettings => 'إعدادات مساحة المدرس';

  @override
  String get moreWorkspaceSection => 'إدارة المساحة التعليمية';

  @override
  String get moreAccountSection => 'الحساب';

  @override
  String get moreSecuritySection => 'الأمان والأجهزة';

  @override
  String get moreWorkspaceSettingsSubtitle =>
      'الظهور وطلبات الانضمام وإدارة المجموعات';

  @override
  String get moreWorkspaceSwitchSubtitle => 'تبديل مساحة التدريس النشطة';

  @override
  String get morePasswordSubtitle => 'تغيير كلمة المرور وتأمين حسابك';

  @override
  String get moreAssistantTeam => 'فريق المساعدين';

  @override
  String get moreAssistantTeamSubtitle => 'إضافة المساعدين وإدارة صلاحياتهم';

  @override
  String get moreAttendanceSettings => 'إعدادات الحضور';

  @override
  String get moreAttendanceSettingsSubtitle =>
      'طريقة تسجيل الحضور وخيارات المسح';

  @override
  String get moreCenters => 'السناتر';

  @override
  String get moreCentersSubtitle => 'المساحات التعليمية المرتبطة بحسابك';

  @override
  String get moreDeviceSecurity => 'الأجهزة والأمان';

  @override
  String get moreDeviceSecuritySubtitle => 'الجلسات النشطة وأمان الحساب';

  @override
  String get moreLogout => 'تسجيل الخروج';

  @override
  String get workspaceSettingsTitle => 'إعدادات مساحة المدرس';

  @override
  String get workspaceListedInSearch => 'إظهار مساحة المدرس في البحث';

  @override
  String get workspaceAutoApproveJoins =>
      'الموافقة تلقائيًا على طلبات الانضمام';

  @override
  String get workspaceAutoApproveGroupAdmins =>
      'الموافقة تلقائيًا على تغييرات مشرفي المجموعات';

  @override
  String get workspaceSave => 'حفظ التغييرات';

  @override
  String get workspaceSaved => 'تم حفظ إعدادات المساحة.';

  @override
  String get teacherProfileTitle => 'الملف الشخصي للمدرس';

  @override
  String get teacherProfileDescription =>
      'حدّث اسمك والمادة التي تدرّسها في مساحة المدرس.';

  @override
  String get teacherProfileName => 'اسم المدرس';

  @override
  String get teacherProfileSubject => 'المادة الدراسية';

  @override
  String get teacherProfileSaved => 'تم تحديث الملف الشخصي.';

  @override
  String get teacherProfileNameRequired => 'اكتب اسم المدرس.';

  @override
  String get teacherProfileNameLimit => 'يجب ألا يزيد الاسم عن 150 حرفًا.';

  @override
  String get teacherProfileSubjectRequired => 'اكتب المادة الدراسية.';

  @override
  String get teacherProfileSubjectLimit => 'يجب ألا تزيد المادة عن 100 حرف.';

  @override
  String get teamTitle => 'فريق المساعدين';

  @override
  String get teamAddAssistant => 'إضافة مساعد';

  @override
  String get teamEmpty => 'لا يوجد مساعدون في هذه المساحة بعد.';

  @override
  String get teamFullName => 'اسم المساعد';

  @override
  String get teamEmail => 'البريد الإلكتروني للمساعد';

  @override
  String get teamCreate => 'إرسال الدعوة';

  @override
  String get teamCreated => 'تم إرسال الدعوة للمساعد.';

  @override
  String get teamExistingAccount => 'الحساب موجود بالفعل، وتم ربطه بالمساحة.';

  @override
  String get teamPendingActivation => 'بانتظار تفعيل الحساب';

  @override
  String get teamActive => 'نشط';

  @override
  String get teamSuspended => 'موقوف';

  @override
  String get teamFinancialDelegation => 'تفويض مالي';

  @override
  String get teamNotDelegated => 'غير مفوض';

  @override
  String get teamResendWelcome => 'إعادة إرسال رسالة التفعيل';

  @override
  String get teamSuspend => 'إيقاف المساعد';

  @override
  String get teamActivate => 'تفعيل المساعد';

  @override
  String get teamRemove => 'حذف المساعد';

  @override
  String get teamRemoveConfirm => 'هل تريد حذف هذا المساعد من مساحة المدرس؟';

  @override
  String get teamActionSuccess => 'تم تحديث بيانات المساعد.';

  @override
  String get teamManageCenters => 'إدارة السناتر';

  @override
  String get teamNoAssignedCenters => 'لا يوجد سنتر معيّن';

  @override
  String teamAdditionalCenters(int count) {
    return '+$count سناتر أخرى';
  }

  @override
  String get assistantCentersTitle => 'سناتر وصول المساعد';

  @override
  String get assistantCentersDescription =>
      'حدد السناتر التي يستطيع هذا المساعد العمل فيها.';

  @override
  String assistantSelectedCentersCount(int count) {
    return '$count سناتر محددة';
  }

  @override
  String get assistantCentersEmpty => 'لا توجد سناتر مرتبطة بمساحة المدرس.';

  @override
  String get assistantCentersSave => 'حفظ التغييرات';

  @override
  String get assistantCentersSaved => 'تم تحديث سناتر المساعد.';

  @override
  String get centerDashboardFilter => 'عرض بيانات لوحة المدرس حسب السنتر';

  @override
  String get allCenters => 'كل السناتر';

  @override
  String get teamCancel => 'إلغاء';

  @override
  String get attendanceSettingsTitle => 'إعدادات الحضور';

  @override
  String get attendanceMode => 'طريقة تسجيل الحضور';

  @override
  String get attendanceStaticQr => 'رمز QR ثابت';

  @override
  String get attendanceDynamicQr => 'رمز QR على الشاشة';

  @override
  String get attendanceAdminOnly => 'بواسطة المشرف فقط';

  @override
  String get attendanceRejectMock => 'رفض الموقع الوهمي';

  @override
  String get attendanceAutoRegister => 'تسجيل الحضور تلقائيًا عند المسح';

  @override
  String get attendanceAutoApproveAdmin =>
      'اعتماد تسجيل مشرف المجموعة تلقائيًا';

  @override
  String get attendanceSave => 'حفظ إعدادات الحضور';

  @override
  String get attendanceSaved => 'تم حفظ إعدادات الحضور.';

  @override
  String get attendanceStaticCode => 'رمز الحضور الثابت';

  @override
  String get attendanceRevealCode => 'إظهار الرمز';

  @override
  String get attendanceHideCode => 'إخفاء الرمز';

  @override
  String get attendanceRegenerateCode => 'تجديد رمز الحضور';

  @override
  String get attendanceRegenerateConfirm =>
      'سيصبح الرمز الحالي غير صالح. هل تريد إصدار رمز جديد؟';

  @override
  String get attendanceCodeRegenerated => 'تم إصدار رمز حضور جديد.';

  @override
  String get centersTitle => 'السناتر المرتبطة';

  @override
  String get centersEmpty => 'لا توجد سناتر مرتبطة بحسابك حاليًا.';

  @override
  String get centerOwner => 'مالك السنتر';

  @override
  String get centerTeacher => 'مساحة تعليمية';

  @override
  String get centerGeofenceRadius => 'نطاق الحضور';

  @override
  String get logoutConfirmTitle => 'تسجيل الخروج';

  @override
  String get logoutConfirmBody => 'هل تريد تسجيل الخروج من هذا الجهاز؟';

  @override
  String get logoutConfirmAction => 'تسجيل الخروج';

  @override
  String get centerHubDescription =>
      'أدر مساحاتك التعليمية وطلبات التعاون مع السناتر.';

  @override
  String get centerCreate => 'إنشاء سنتر';

  @override
  String get centerAcceptInvite => 'قبول دعوة';

  @override
  String get centerMyCenters => 'سناتري';

  @override
  String get centerRequests => 'طلبات الانضمام';

  @override
  String get centerDiscover => 'اكتشف سنتر';

  @override
  String get centerSearchHint => 'ابحث باسم السنتر أو المادة';

  @override
  String get centerSearchNeedTwoChars => 'اكتب حرفين على الأقل لبدء البحث.';

  @override
  String get centerSearchEmpty => 'لا توجد نتائج مطابقة لبحثك.';

  @override
  String get centerJoin => 'إرسال طلب انضمام';

  @override
  String get centerJoinSuccess => 'تم إرسال طلب الانضمام للسنتر.';

  @override
  String get centerSentRequests => 'طلباتي';

  @override
  String get centerReceivedRequests => 'الطلبات الواردة';

  @override
  String get centerNoCenters => 'لا توجد سناتر مرتبطة بحسابك بعد.';

  @override
  String get centerNoSentRequests => 'لم ترسل طلبات انضمام حتى الآن.';

  @override
  String get centerNoReceivedRequests => 'لا توجد طلبات انضمام واردة.';

  @override
  String get centerLoadMore => 'عرض المزيد';

  @override
  String get centerEdit => 'تعديل بيانات السنتر';

  @override
  String get centerIssueInvite => 'إصدار دعوة للسنتر';

  @override
  String get centerInvitationCreated => 'تم إصدار دعوة جديدة.';

  @override
  String get centerInvitationToken => 'رمز الدعوة';

  @override
  String get centerInvitationExpires => 'تنتهي صلاحية الدعوة في';

  @override
  String get centerCopyToken => 'نسخ الرمز';

  @override
  String get centerTokenCopied => 'تم نسخ رمز الدعوة.';

  @override
  String get centerCopyFailed =>
      'تعذر نسخ الرمز. اضغط مطولًا على الرمز لنسخه يدويًا.';

  @override
  String get centerInvitationAcceptTitle => 'قبول دعوة سنتر';

  @override
  String get centerInvitationTokenLabel => 'رمز الدعوة';

  @override
  String get centerInvitationAccepted => 'تم ربط السنتر بحسابك.';

  @override
  String get centerCreateTitle => 'بيانات السنتر';

  @override
  String get centerEditTitle => 'تعديل بيانات السنتر';

  @override
  String get centerName => 'اسم السنتر';

  @override
  String get centerAddressLabel => 'العنوان';

  @override
  String get centerLatitude => 'خط العرض';

  @override
  String get centerLongitude => 'خط الطول';

  @override
  String get centerRadius => 'نطاق الحضور بالمتر';

  @override
  String get centerUseCurrentLocation => 'استخدام موقعي الحالي';

  @override
  String get centerChooseMap => 'اختيار من الخريطة';

  @override
  String get centerMapTitle => 'تحديد موقع السنتر';

  @override
  String get centerMapInstructions => 'حرّك الخريطة واضغط على الموقع المطلوب.';

  @override
  String get centerMapTapToSelect => 'اضغط على الخريطة لتحديد الموقع';

  @override
  String get centerMapChooseFirst =>
      'حدد موقع السنتر من الخريطة أو استخدم موقعك الحالي أولًا.';

  @override
  String get centerMapConfirm => 'اعتماد الموقع';

  @override
  String get centerMapAttribution => '© مساهمو OpenStreetMap';

  @override
  String get centerLocationPermission =>
      'يلزم السماح بالموقع لتحديد إحداثيات السنتر.';

  @override
  String get centerLocationUnavailable =>
      'تعذر تحديد الموقع. أدخل الإحداثيات يدويًا.';

  @override
  String get centerSaved => 'تم إنشاء السنتر.';

  @override
  String get centerUpdated => 'تم تحديث بيانات السنتر.';

  @override
  String get centerRadiusRange => 'أدخل قيمة بين 10 و500 متر.';

  @override
  String get centerLatitudeRange => 'خط العرض يجب أن يكون بين -90 و90.';

  @override
  String get centerLongitudeRange => 'خط الطول يجب أن يكون بين -180 و180.';

  @override
  String get centerRequestPending => 'قيد المراجعة';

  @override
  String get centerRequestApproved => 'تمت الموافقة';

  @override
  String get centerRequestRejected => 'مرفوض';

  @override
  String get centerRequestCancelled => 'ملغي';

  @override
  String get centerResend => 'إعادة إرسال الطلب';

  @override
  String get centerCancelRequest => 'إلغاء الطلب';

  @override
  String get centerApprove => 'موافقة على الطلب';

  @override
  String get centerReject => 'رفض الطلب';

  @override
  String get centerRejectReasonTitle => 'سبب الرفض (اختياري)';

  @override
  String get centerRejectReasonHint => 'اكتب سببًا مختصرًا، حتى 300 حرف.';

  @override
  String get centerResendSuccess => 'تمت إعادة إرسال الطلب.';

  @override
  String get centerCancelSuccess => 'تم إلغاء الطلب.';

  @override
  String get centerApproveSuccess => 'تمت الموافقة على طلب الانضمام.';

  @override
  String get centerRejectSuccess => 'تم رفض طلب الانضمام.';

  @override
  String get centerConfirmApprove => 'هل تريد الموافقة على انضمام هذا المدرس؟';

  @override
  String get centerConfirmCancel => 'هل تريد إلغاء طلب الانضمام؟';

  @override
  String get centerTeacherSubject => 'المادة';

  @override
  String get adminWorkspaceSubtitle =>
      'إدارة المدرسين والسناتر والطلبات من مكان واحد.';

  @override
  String get adminCreateTeacher => 'إضافة مدرس';

  @override
  String get adminCreateCenter => 'إنشاء سنتر';

  @override
  String get adminLinkTeacher => 'ربط مدرس بسنتر';

  @override
  String get adminTeacherFullName => 'اسم المدرس بالكامل';

  @override
  String get adminTeacherEmail => 'البريد الإلكتروني';

  @override
  String get adminTeacherTimeZone => 'المنطقة الزمنية (اختياري)';

  @override
  String get adminCenterName => 'اسم السنتر';

  @override
  String get adminOwnerTeacher => 'مدرس السنتر';

  @override
  String get adminCenterAddress => 'العنوان (اختياري)';

  @override
  String get adminCenterRadius => 'نطاق الحضور بالمتر';

  @override
  String get adminSelectLocation => 'تحديد الموقع على الخريطة';

  @override
  String get adminLocationRequired => 'حدد موقع السنتر على الخريطة.';

  @override
  String get adminSearchDirectory => 'ابحث عن مدرس أو سنتر';

  @override
  String get adminDirectoryHint => 'ابحث باسم مدرس أو سنتر، حرفان على الأقل.';

  @override
  String get adminDirectoryVisibilityNote =>
      'القوائم تشمل جميع المدرسين والسناتر المسجلين في المنصة.';

  @override
  String get adminNoDirectoryResults => 'لا توجد نتائج مطابقة.';

  @override
  String get adminNoRequests => 'لا توجد طلبات في هذه الحالة.';

  @override
  String get adminRequestsAll => 'الكل';

  @override
  String get adminRequestsPending => 'قيد المراجعة';

  @override
  String get adminRequestsApproved => 'مقبول';

  @override
  String get adminRequestsRejected => 'مرفوض';

  @override
  String get adminRequestsExpired => 'منتهي';

  @override
  String get adminRequestSubmitted => 'تاريخ الطلب';

  @override
  String get adminRequestNote => 'ملاحظات المدرس';

  @override
  String get adminApproveTeacher => 'اعتماد المدرس';

  @override
  String get adminRejectTeacher => 'رفض الطلب';

  @override
  String get adminConfirmApprove =>
      'سيتم إنشاء حساب للمدرس وإرسال بيانات التفعيل إلى بريده. هل تريد المتابعة؟';

  @override
  String get adminRejectReason => 'سبب الرفض (اختياري)';

  @override
  String get adminRejectReasonHint => 'اكتب سببًا مختصرًا للمدرس.';

  @override
  String get adminTeacherCreated => 'تم إنشاء حساب المدرس.';

  @override
  String get adminCenterCreated => 'تم إنشاء السنتر وربطه بالمدرس.';

  @override
  String get adminTeacherApproved => 'تم اعتماد الطلب وإنشاء حساب المدرس.';

  @override
  String get adminTeacherRejected => 'تم رفض الطلب.';

  @override
  String get adminTeacherLinked => 'تم ربط المدرس بالسنتر.';

  @override
  String get adminChooseTeacher => 'اختر مدرسًا من نتائج الدليل';

  @override
  String get adminChooseCenter => 'اختر السنتر';

  @override
  String get adminRadiusDefault => 'النطاق الافتراضي 50 متر';

  @override
  String get adminTeacherPickerSearch => 'ابحث باسم المدرس أو السنتر';

  @override
  String get adminTeacherAlreadyLinked => 'المدرس مدرج في دليل هذا السنتر.';

  @override
  String get adminReviewAction => 'مراجعة';

  @override
  String get adminCreateCenterForTeacher =>
      'هل تريد إنشاء سنتر لهذا المدرس الآن؟';

  @override
  String get adminTeacherNameRange => 'يجب أن يكون الاسم بين حرفين و100 حرف.';

  @override
  String get adminCenterNameRange =>
      'يجب أن يكون اسم السنتر بين حرفين و100 حرف.';

  @override
  String get adminTeacherTimeZoneHint => 'مثال: Africa/Cairo';

  @override
  String get adminAccountActivated => 'الحساب مفعّل';

  @override
  String get adminAccountNeedsActivation => 'بانتظار تفعيل الحساب';

  @override
  String get adminTenantActive => 'المساحة نشطة';

  @override
  String get adminTenantSuspended => 'المساحة موقوفة';

  @override
  String adminCenterOwnerAndTeachers(Object owner, int count) {
    return 'المالك: $owner · المدرسون النشطون: $count';
  }
}
