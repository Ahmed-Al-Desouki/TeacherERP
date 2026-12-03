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
  String get sessionContentTitle => 'نشر المواد التعليمية';

  @override
  String get sessionContentType => 'نوع المادة';

  @override
  String get sessionContentBoard => 'السبورة';

  @override
  String get sessionContentHomework => 'واجب';

  @override
  String get sessionContentAnswer => 'نموذج إجابة';

  @override
  String get sessionContentExplanation => 'شرح';

  @override
  String get sessionContentOther => 'أخرى';

  @override
  String get sessionContentDropHint =>
      'اختر الصور من جهازك أو التقط صورة جديدة';

  @override
  String get sessionContentFileRules =>
      'حتى 10 صور، بحد أقصى 10 ميجابايت للصورة';

  @override
  String get sessionContentGallery => 'المعرض';

  @override
  String get sessionContentCamera => 'الكاميرا';

  @override
  String get sessionContentPublishOnSelect => 'النشر فور اختيار الصور';

  @override
  String get sessionContentPublishOnSelectHint =>
      'سيتم رفع الصور ونشرها للطلاب مباشرة';

  @override
  String sessionContentQueued(int count) {
    return 'صور جاهزة للرفع: $count';
  }

  @override
  String get sessionContentCaption => 'وصف اختياري';

  @override
  String get sessionContentUploading => 'جارٍ الرفع والنشر...';

  @override
  String get sessionContentUploadPublish => 'رفع ونشر المواد';

  @override
  String get sessionContentLimitReached =>
      'وصلت المجموعة إلى الحد الأقصى وهو 30 مادة';

  @override
  String get sessionContentInvalidImage =>
      'تعذر قبول الصورة: تأكد من نوعها وأن حجمها لا يتجاوز 10 ميجابايت';

  @override
  String get sessionContentPickerFailed => 'تعذر فتح الصور أو الكاميرا';

  @override
  String get sessionContentSession => 'الحصة';

  @override
  String get sessionContentPublished => 'المواد المنشورة';

  @override
  String get sessionContentFilter => 'تصفية حسب النوع';

  @override
  String get sessionContentAll => 'كل المواد';

  @override
  String get sessionContentLoadFailed => 'تعذر تحميل المواد';

  @override
  String get sessionContentEmpty => 'لا توجد مواد منشورة لهذه الحصة بعد';

  @override
  String get sessionContentLoadMore => 'عرض المزيد';

  @override
  String get sessionContentDeleteTitle => 'حذف المادة؟';

  @override
  String get sessionContentDeleteBody => 'سيتم حذف هذا الملف من مواد الحصة.';

  @override
  String get sessionContentDeleteAction => 'حذف';

  @override
  String get sessionContentRemove => 'إزالة من قائمة الرفع';

  @override
  String get sessionContentRetry => 'إعادة المحاولة';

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
  String get noLiveOrSoonSessions =>
      'لا توجد حصة جارية أو ستبدأ خلال الساعة القادمة.';

  @override
  String sessionScheduleTime(Object start, Object end) {
    return 'الوقت: $start – $end';
  }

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
  String get financeReceiptRejectConfirmationTitle => 'رفض إيصال التحويل؟';

  @override
  String get financeReceiptRejectConfirmationBody =>
      'سيُرفض الإيصال ويُزال من قائمة المراجعة.';

  @override
  String get financeReceiptApproved => 'تم اعتماد الإيصال وتسجيل الدفعة.';

  @override
  String get financeReceiptRejected => 'تم رفض الإيصال.';

  @override
  String get financeReceiptsEmptyTitle => 'لا توجد إيصالات معلقة';

  @override
  String get financeReceiptsEmptyDescription =>
      'ستظهر هنا الإيصالات الجديدة التي يرسلها الطلاب.';

  @override
  String get financeInstaPaySettingsTitle => 'إعدادات InstaPay';

  @override
  String get financeInstaPaySettingsDescription =>
      'حدّث رابط التحويل وصورة QR المعروضة للطلاب.';

  @override
  String get financeInstaPayQrImage => 'صورة QR للتحويل';

  @override
  String get financeInstaPayChangeQr => 'اختيار صورة QR';

  @override
  String get financeInstaPayQrUnavailable => 'لم تُرفع صورة QR بعد.';

  @override
  String get financeInstaPayLink => 'رابط InstaPay';

  @override
  String get financeInstaPayLinkRequired => 'أدخل رابط InstaPay.';

  @override
  String get financeInstaPayLinkTooLong => 'يجب ألا يتجاوز الرابط 2048 حرفًا.';

  @override
  String get financeInstaPayLinkInvalid =>
      'أدخل رابط دفع InstaPay الرسمي من ipn.eg (يبدأ الرابط بـ https://ipn.eg/S/...).';

  @override
  String get financeInstaPayFileNameTooLong =>
      'اسم الصورة أطول من الحد المسموح.';

  @override
  String get financeInstaPaySave => 'حفظ الإعدادات';

  @override
  String get financeInstaPaySaved => 'تم حفظ إعدادات InstaPay.';

  @override
  String get teacherFinanceTitle => 'التحصيلات والعمولات';

  @override
  String get teacherFinanceCollectionsTab => 'التحصيل';

  @override
  String get teacherFinanceCommissionsTab => 'العمولات';

  @override
  String get financeSuccessfulPayments => 'المدفوعات الناجحة';

  @override
  String get financeTransactionsCount => 'عدد المعاملات';

  @override
  String get financePendingAmount => 'مبالغ معلقة';

  @override
  String get financeReviewAmount => 'قيد المراجعة';

  @override
  String get financeOutstandingDebtAmount => 'الديون المستحقة';

  @override
  String get financeFailedOrRefunded => 'فاشل أو مسترد';

  @override
  String get financePaymentMethods => 'حسب وسيلة الدفع والنوع';

  @override
  String get financeTransactionsTitle => 'معاملات الشهر';

  @override
  String get financeDebtsTitle => 'المديونيات';

  @override
  String get financeCommissionsTotalAmount => 'إجمالي العمولة';

  @override
  String get financeCommissionsSettledAmount => 'تمت تسويته';

  @override
  String get financeCommissionsOutstandingAmount => 'متبقٍ للتسوية';

  @override
  String get financeCommissionsEmptyTitle => 'لا توجد عمولات لهذه الفترة';

  @override
  String get financeTransactionsEmpty => 'لا توجد معاملات في الفترة المحددة.';

  @override
  String get financeDebtsEmpty => 'لا توجد مديونيات في الفترة المحددة.';

  @override
  String get financePaymentStatusRefunded => 'مستردة';

  @override
  String get financeCommissionStatusSettled => 'تمت التسوية';

  @override
  String get financeCommissionStatusPending => 'غير مسددة';

  @override
  String get financePaymentMethodCash => 'نقدي';

  @override
  String get financePaymentMethodInstaPay => 'InstaPay';

  @override
  String get financePaymentMethodPaymob => 'Paymob';

  @override
  String get financePaymentMethodOther => 'وسيلة أخرى';

  @override
  String get financePreviousMonth => 'الشهر السابق';

  @override
  String get financeNextMonth => 'الشهر التالي';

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
  String get studentWelcomeBack => 'أهلًا بعودتك';

  @override
  String get studentProfileImage => 'الصورة الشخصية للطالب';

  @override
  String get studentTodaySchedule => 'حصص اليوم';

  @override
  String get studentNoSessionsToday => 'لا توجد حصص مجدولة اليوم.';

  @override
  String get studentOfflineData =>
      'تعرض بيانات محفوظة؛ قد لا تشمل آخر التحديثات.';

  @override
  String get studentOfflineCopy => 'نسخة محفوظة';

  @override
  String get studentOfflineActionsDisabled =>
      'أنت غير متصل بالإنترنت. يمكنك عرض بطاقة الطالب المحفوظة، بينما تحتاج باقي الخدمات إلى اتصال.';

  @override
  String get studentOfflineNoSavedCard =>
      'لا توجد نسخة محفوظة من بطاقة الطالب بعد. اتصل بالإنترنت مرة واحدة لعرضها دون اتصال.';

  @override
  String get studentRetryConnection => 'إعادة الاتصال';

  @override
  String get studentSessionRemaining => 'الوقت المتبقي للحصة الحالية';

  @override
  String get studentEnrollments => 'طلباتي ومجموعاتي';

  @override
  String get studentIdCardTitle => 'بطاقة هوية الطالب الذكية';

  @override
  String studentNumber(String id) {
    return 'الرقم التعريفي · $id';
  }

  @override
  String get studentIdCardFlipHint => 'اضغط على البطاقة لعرض رمز الحضور';

  @override
  String get studentAttendanceQrTitle => 'رمز تسجيل الحضور';

  @override
  String get studentAttendanceQrHint => 'اعرض هذا الرمز للمدرس لتسجيل حضورك.';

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
  String get attendanceScannerTitle => 'تسجيل الحضور بالمسح';

  @override
  String get attendanceScannerSubtitle =>
      'امسح رمز QR الموجود على بطاقة الطالب لتسجيل حضوره في الحصة الجارية.';

  @override
  String get attendanceManualFallback => 'أو أدخل رمز بطاقة الطالب يدويًا';

  @override
  String get attendanceStudentCodeLabel => 'رمز الطالب';

  @override
  String get attendanceStudentCodeHint =>
      'اكتب الرمز الموجود داخل QR بطاقة الطالب';

  @override
  String get attendanceSubmitCode => 'تسجيل الحضور';

  @override
  String get attendanceCameraStarting => 'جارٍ تشغيل الكاميرا…';

  @override
  String get attendanceRecorded => 'تم تسجيل حضور الطالب.';

  @override
  String get attendanceAlreadyRecorded => 'حضور الطالب مسجل بالفعل.';

  @override
  String get attendancePendingApproval => 'تم إرسال طلب تسجيل الطالب للمراجعة.';

  @override
  String get attendancePendingCompensation =>
      'تم تسجيل طلب حضور تعويضي للمراجعة.';

  @override
  String get compensationReviewTitle => 'مراجعة طلبات التعويض';

  @override
  String get compensationReviewSubtitle => 'راجع طلبات الحضور التعويضي للطلاب.';

  @override
  String get compensationEmptyTitle => 'لا توجد طلبات معلّقة';

  @override
  String get compensationEmptyDescription =>
      'ستظهر هنا طلبات الحضور التعويضي الجديدة.';

  @override
  String get compensationFor => 'بدل حصة';

  @override
  String get compensationSessionTime => 'موعد الحصة';

  @override
  String get compensationRecordedAt => 'وقت الطلب';

  @override
  String get compensationDecisionSaved => 'تم حفظ قرار المراجعة.';

  @override
  String get studentTimelineTitle => 'سجل الحصص';

  @override
  String get studentTimelineEmpty => 'لا توجد حصص في هذه الفترة.';

  @override
  String get studentTimelineCancelled => 'حصة ملغاة';

  @override
  String get studentTimelineAttachments => 'ملفات الحصة';

  @override
  String get studentWeekTitle => 'جدولي الأسبوعي';

  @override
  String get studentAttendanceStatus => 'حالة الحضور';

  @override
  String get studentAttendanceUnknown => 'غير مسجل';

  @override
  String get studentPaymentsTitle => 'مدفوعات الحصة';

  @override
  String get studentPaymentsOpen => 'خيارات الدفع';

  @override
  String get studentPaymentOutstanding => 'إجمالي المبالغ المستحقة';

  @override
  String get studentPaymentBalance => 'رصيد الحساب';

  @override
  String get studentPaymentWallet => 'رصيد المحفظة';

  @override
  String get studentPaymentDebts => 'الديون المستحقة';

  @override
  String get studentPaymentHistory => 'المدفوعات السابقة';

  @override
  String get studentPaymentType => 'نوع الدفع';

  @override
  String get studentPaymentDebtSettlement => 'سداد الديون';

  @override
  String get studentPaymentPerSession => 'دفع الحصة';

  @override
  String get studentPaymentMonthly => 'اشتراك شهري';

  @override
  String get studentPaymentAmount => 'المبلغ';

  @override
  String get studentPaymentInstaPay => 'التحويل عبر InstaPay';

  @override
  String get studentPaymentMethods => 'طرق الدفع';

  @override
  String get studentPaymentInstaPayLink => 'رابط التحويل';

  @override
  String get studentPaymentInstaPayQr => 'امسح الرمز لبدء التحويل';

  @override
  String get studentPaymentInstaPayMisconfigured =>
      'إعداد InstaPay غير صحيح. اطلب من مالك المدرسة تحديث رابط الدفع الرسمي ورمز QR.';

  @override
  String get studentPaymentOpenInstaPay => 'فتح رابط الدفع في InstaPay';

  @override
  String get studentPaymentOpenInstaPayFailed =>
      'تعذر فتح رابط الدفع في InstaPay.';

  @override
  String get studentPaymentCopyFailed => 'تعذر نسخ الرابط. حاول مرة أخرى.';

  @override
  String get studentPaymentInstaPaySteps =>
      '١) افتح الرابط أو امسح الرمز وحوّل المبلغ الموضح. ٢) تأكد من اسم المستفيد ونجاح التحويل داخل InstaPay. ٣) ارجع هنا وأرفق صورة الإيصال ثم أرسلها للمراجعة. يظل الدين قائمًا حتى تعتمد المدرسة الإيصال.';

  @override
  String get studentPaymentMethodInstaPay => 'InstaPay';

  @override
  String get studentPaymentMethodPaymob => 'بطاقة بنكية عبر Paymob';

  @override
  String get studentPaymentInstaPayStepsTitle => 'خطوات التحويل';

  @override
  String get studentPaymentInstaPayStep1Title => 'افتح InstaPay';

  @override
  String get studentPaymentInstaPayStep1Body =>
      'اضغط على الرابط أو امسح رمز QR لبدء التحويل.';

  @override
  String get studentPaymentInstaPayStep2Title => 'راجع بيانات التحويل';

  @override
  String get studentPaymentInstaPayStep2Body =>
      'حوّل المبلغ المحدد وتأكد من اسم المستفيد ونجاح العملية في InstaPay.';

  @override
  String get studentPaymentInstaPayStep3Title => 'أرسل الإيصال للمراجعة';

  @override
  String get studentPaymentInstaPayStep3Body =>
      'ارفع صورة الإيصال من هنا. يظل الدفع غير معتمد حتى يراجعه مالك المدرسة.';

  @override
  String get studentPaymentQrUnavailable =>
      'تعذر تحميل رمز QR. استخدم رابط التحويل.';

  @override
  String get studentPaymentQrTapToEnlarge => 'اضغط على الرمز لعرضه بحجم أكبر.';

  @override
  String get studentPaymentHistoryEmpty => 'لا توجد مدفوعات مسجلة بعد.';

  @override
  String get studentPaymentHistoryShowAll => 'عرض كل المدفوعات';

  @override
  String get studentPaymentHistoryShowLess => 'عرض آخر 3 مدفوعات';

  @override
  String get studentPaymentNoInstaPay =>
      'لا تتوفر بيانات تحويل InstaPay لهذا الحساب.';

  @override
  String get studentPaymentNoMethods => 'لا تتوفر طرق دفع لهذا الحساب حاليًا.';

  @override
  String get studentPaymentNoPayableOptions =>
      'لا توجد أنواع دفع متاحة لهذه الحصة.';

  @override
  String get studentPaymentReceipt => 'إيصال التحويل';

  @override
  String get studentPaymentPickReceipt => 'اختيار صورة الإيصال';

  @override
  String get studentPaymentReceiptPickHint =>
      'بعد إتمام التحويل، أرفق صورة الإيصال لتفعيل الإرسال للمراجعة.';

  @override
  String get studentPaymentCamera => 'التقاط صورة بالكاميرا';

  @override
  String get studentPaymentGallery => 'اختيار صورة من المعرض';

  @override
  String get studentPaymentReceiptTooLarge => 'حجم الصورة أكبر من 10 ميجابايت.';

  @override
  String get studentPaymentReceiptInvalid =>
      'اختر صورة بصيغة JPG أو PNG أو WebP.';

  @override
  String get studentPaymentSubmitReceipt => 'إرسال الإيصال للمراجعة';

  @override
  String get studentPaymentSubmitted => 'تم إرسال الإيصال لمراجعة المدرس.';

  @override
  String get studentPaymentSubscription => 'الاشتراك الشهري';

  @override
  String get studentPaymentStatusPending => 'قيد المراجعة';

  @override
  String get studentPaymentStatusSuccessful => 'مكتملة';

  @override
  String get studentPaymentStatusFailed => 'فشلت';

  @override
  String get studentPaymentStatusOther => 'حالة الدفع';

  @override
  String get studentPaymentPaymob => 'الدفع عبر Paymob';

  @override
  String get studentPaymentPaymobUnavailable =>
      'خيار Paymob غير مفعّل في هذه النسخة. استخدم InstaPay أو اطلب من المسؤول تفعيله.';

  @override
  String get studentPaymentPaymobCheckout => 'الدفع عبر Paymob داخل التطبيق';

  @override
  String get studentPaymentPaymobCard => 'بطاقة بنكية (VPC)';

  @override
  String get studentPaymentPaymobOnline => 'دفع إلكتروني (UIG)';

  @override
  String get studentPaymentPaymobCash => 'دفع نقدي (Paymob)';

  @override
  String get studentPaymentPaymobSuccessTitle => 'تم الدفع بنجاح';

  @override
  String studentPaymentPaymobSuccessMessage(String amount, String currency) {
    return 'تم تأكيد دفع $amount $currency.';
  }

  @override
  String get studentPaymentPaymobContinue => 'العودة إلى المدفوعات';

  @override
  String get studentPaymentPaymobFailed =>
      'لم تكتمل عملية الدفع. يمكنك المحاولة مرة أخرى.';

  @override
  String get studentPaymentPaymobKeysMissing =>
      'تعذر بدء الدفع. حاول مجددًا أو استخدم InstaPay.';

  @override
  String get studentPaymentPaymobOpenFailed => 'تعذر فتح صفحة الدفع من Paymob.';

  @override
  String get studentPaymentPaymobPending =>
      'ستتحدث حالة الدفع بعد تأكيدها من Paymob.';

  @override
  String get attendanceScanCompleted => 'اكتمل مسح بطاقة الطالب.';

  @override
  String get attendanceReviewCardTitle => 'مراجعة تسجيل الحضور';

  @override
  String get attendanceStudentActive => 'الطالب مسجل ونشط';

  @override
  String get attendanceStudentWalkIn => 'الطالب غير مسجل لدى المدرس';

  @override
  String get attendanceStudentStatus => 'حالة العضوية';

  @override
  String get attendanceCenterContext => 'السنتر الحالي';

  @override
  String get attendanceSessionGroup => 'المجموعة';

  @override
  String get attendanceStudentScanTitle => 'تسجيل حضور الطالب';

  @override
  String get attendanceStudentScanSubtitle =>
      'امسح رمز الحضور المعروض لدى المدرس، ويجب تفعيل الموقع للتحقق من وجودك في السنتر.';

  @override
  String get attendanceStudentManualFallback =>
      'أو أدخل بيانات رمز الحضور يدويًا';

  @override
  String get attendanceStudentPayloadLabel => 'بيانات رمز QR';

  @override
  String get attendanceStudentPayloadHint =>
      'الصق البيانات المنسوخة من رمز الحضور';

  @override
  String get attendanceStudentPayloadInvalid =>
      'بيانات QR غير صالحة. امسح الرمز الرسمي أو الصق قيمته كاملة.';

  @override
  String get attendanceLocationServiceRequired =>
      'فعّل خدمة الموقع لتسجيل الحضور.';

  @override
  String get attendanceLocationPermissionRequired =>
      'اسمح للتطبيق باستخدام موقعك بدقة لتسجيل الحضور.';

  @override
  String get attendanceDisplayQrTitle => 'رمز الحضور المتغير';

  @override
  String get attendanceShowDisplayQr => 'عرض رمز الحضور للطلاب';

  @override
  String get attendanceDisplayQrRefresh => 'تحديث الرمز';

  @override
  String get attendanceDisplayQrUnavailable =>
      'تعذر تحميل رمز الحضور. تحقق من الإعدادات وحاول مجددًا.';

  @override
  String attendanceDisplayQrExpires(int seconds) {
    return 'يتغير الرمز خلال $seconds ثانية';
  }

  @override
  String get attendanceCurrentGroup => 'المجموعة الحالية';

  @override
  String attendanceAbsencesCount(int count) {
    return 'الغياب المتتالي: $count';
  }

  @override
  String get attendancePendingJoinExists =>
      'لدى الطالب طلب انضمام قيد المراجعة.';

  @override
  String get attendanceChooseSession =>
      'اختر المجموعة التي يتم تسجيل الحضور لها';

  @override
  String get attendanceWillBeCompensation =>
      'سيُسجّل الحضور كتعويض عن حصة سابقة.';

  @override
  String get attendanceHasCompensableSession =>
      'لدى الطالب حصة سابقة يمكن تعويضها.';

  @override
  String get attendanceAlreadyRecordedPreview =>
      'الحضور مسجل بالفعل لهذه الحصة.';

  @override
  String get attendanceNoSessionAvailable => 'لا توجد حصة جارية الآن.';

  @override
  String get attendanceConfirmScan => 'قبول الحضور';

  @override
  String get attendanceRejectScan => 'رفض التسجيل';

  @override
  String get attendanceScanRejected => 'تم رفض التسجيل ولم يُحفظ حضور.';

  @override
  String get attendanceScanAccepted => 'تم اعتماد تسجيل الحضور.';

  @override
  String get attendanceReviewUnavailable =>
      'تعذر تأكيد الحضور. أعد مسح البطاقة للمراجعة مرة أخرى.';

  @override
  String get attendanceCompensationDecision => 'قرار الجلسة التعويضية';

  @override
  String get attendanceApproveCompensation => 'اعتماد التعويض';

  @override
  String get attendanceRejectCompensation => 'رفض التعويض';

  @override
  String get attendanceConfirmCompensationDecision =>
      'هل تريد اعتماد الحضور التعويضي لهذا الطالب؟';

  @override
  String get attendanceCompensationResolved => 'تم حفظ قرار الجلسة التعويضية.';

  @override
  String get attendanceSettingsTitle => 'إعدادات الحضور';

  @override
  String get attendanceGeofenceTitle => 'نطاق الموقع للحضور';

  @override
  String get attendanceGeofenceDescription =>
      'يتحقق الحضور الذاتي من موقع السنتر ونطاقه المرتبطين بالحصّة الحالية. نصف القطر يُضبط لكل سنتر.';

  @override
  String get attendanceGeofenceNoCenters => 'لا توجد سناتر مرتبطة لعرض نطاقها.';

  @override
  String get attendanceGeofenceManage => 'إدارة السناتر ونطاق الموقع';

  @override
  String attendanceGeofenceRadius(int meters) {
    return 'نطاق التحقق: $meters م';
  }

  @override
  String get attendanceSessionRecords => 'سجل حضور الحصة';

  @override
  String get attendanceSessionRecordsEmpty =>
      'لا توجد سجلات حضور لهذه الحصة بعد.';

  @override
  String get attendanceManualEntry => 'تسجيل حضور يدوي';

  @override
  String get attendanceManualChooseStudent => 'اختر طالبًا لتسجيل حضوره';

  @override
  String get attendanceManualSearch => 'ابحث عن طالب';

  @override
  String get attendanceManualNoStudents =>
      'لا يوجد طلاب نشطون في هذه المجموعة.';

  @override
  String get attendanceManualConfirmTitle => 'تأكيد تسجيل الحضور يدويًا';

  @override
  String attendanceManualConfirmBody(Object studentName) {
    return 'تسجيل حضور $studentName؟';
  }

  @override
  String get attendanceManualReason => 'سبب تصحيح الحضور';

  @override
  String get attendanceManualReasonRequired =>
      'أدخل سببًا لتصحيح الحضور بعد انتهاء الحصة.';

  @override
  String get attendanceManualRecorded => 'تم تسجيل الحضور يدويًا.';

  @override
  String get attendanceManualAlreadyRecorded =>
      'الحضور مسجل لهذا الطالب بالفعل.';

  @override
  String get attendanceManualFailed => 'تعذر تسجيل الحضور يدويًا.';

  @override
  String get attendanceStatusPresent => 'حاضر';

  @override
  String get attendanceStatusAbsent => 'غائب';

  @override
  String get attendanceStatusPendingCompensation => 'تعويض قيد المراجعة';

  @override
  String get attendanceStatusRejected => 'مرفوض';

  @override
  String get attendanceMethodSelfScan => 'مسح الطالب';

  @override
  String get attendanceMethodAdminScan => 'مسح مسؤول المجموعة';

  @override
  String get attendanceMethodManual => 'إدخال يدوي';

  @override
  String get attendanceMethodSystem => 'النظام';

  @override
  String get groupAdminsTitle => 'مسؤولو المجموعة';

  @override
  String get groupAdminsDescription =>
      'يمكن تعيين طالبين كحد أقصى لإدارة حضور المجموعة أثناء الحصة.';

  @override
  String get groupAdminsEmpty => 'لم يتم تعيين مسؤولين لهذه المجموعة.';

  @override
  String get groupAdminsLimitReached =>
      'وصلت المجموعة إلى الحد الأقصى، وهو طالبان مسؤولان.';

  @override
  String get groupAdminAppoint => 'تعيين طالب مسؤولًا';

  @override
  String get groupAdminRemove => 'إزالة من مسؤولي المجموعة';

  @override
  String groupAdminConfirmRemove(String name) {
    return 'هل تريد إزالة $name من مسؤولي المجموعة؟';
  }

  @override
  String get groupAdminChangeApplied => 'تم تحديث مسؤولي المجموعة.';

  @override
  String get groupAdminChangePending => 'تم إرسال الطلب إلى المدرس للموافقة.';

  @override
  String get groupAdminChooseStudent => 'اختر طالبًا من المجموعة';

  @override
  String get groupAdminLoadMoreStudents =>
      'حمّل المزيد من الطلاب لاختيار المسؤول.';

  @override
  String get groupAdminNoEligibleStudents =>
      'لا يوجد طلاب نشطون متاحون للتعيين.';

  @override
  String get groupAdminRequestsTitle => 'طلبات مسؤولي المجموعات';

  @override
  String get groupAdminRequestsSubtitle =>
      'راجع طلبات المساعدين لتعيين مسؤول أو إزالته من مجموعة.';

  @override
  String get groupAdminRequestFilter => 'حالة الطلبات';

  @override
  String get groupAdminRequestAll => 'كل الحالات';

  @override
  String get groupAdminRequestPending => 'معلّق';

  @override
  String get groupAdminRequestApproved => 'مقبول';

  @override
  String get groupAdminRequestRejected => 'مرفوض';

  @override
  String get groupAdminRequestsEmpty => 'لا توجد طلبات بهذه الحالة.';

  @override
  String get groupAdminApproveRequest => 'موافقة';

  @override
  String groupAdminConfirmApprove(String name) {
    return 'هل توافق على طلب تغيير مسؤولية $name؟';
  }

  @override
  String get groupAdminRejectRequest => 'رفض الطلب';

  @override
  String get groupAdminRejectNote => 'ملاحظة الرفض (اختياري)';

  @override
  String get groupAdminRejectNoteHint => 'اكتب سببًا مختصرًا للرفض';

  @override
  String get groupAdminRequestDecisionSaved => 'تم حفظ قرار الطلب.';

  @override
  String get groupAdminRequestedBy => 'مقدم الطلب';

  @override
  String get groupAdminUnknownRequester => 'غير معروف';

  @override
  String get groupAdminDecisionNote => 'ملاحظة القرار';

  @override
  String get groupAdminRequestAppoint => 'تعيين مسؤول';

  @override
  String get groupAdminRequestRemove => 'إزالة مسؤول';

  @override
  String get groupAdminAttendanceOpen => 'تسجيل حضور المجموعة';

  @override
  String get groupAdminAttendanceTitle => 'حضور المجموعة';

  @override
  String get groupAdminAttendanceSubtitle =>
      'امسح بطاقة الطالب في مجموعتك. يُستخدم موقعك للتحقق من نطاق السنتر.';

  @override
  String get groupAdminSessionActive => 'الحصة الجارية';

  @override
  String get groupAdminSessionAttendance => 'سجلات الحضور المسجلة';

  @override
  String get groupAdminSessionAttendanceEmpty => 'لا توجد سجلات حضور حتى الآن.';

  @override
  String get groupAdminManualQrFallback => 'إدخال رمز بطاقة الطالب يدويًا';

  @override
  String get groupAdminManualQrHint =>
      'اكتب أو الصق الرمز الموجود في بطاقة الطالب';

  @override
  String get groupAdminSubmitScan => 'تسجيل الحضور';

  @override
  String get groupAdminNoGroupAccess => 'لا يوجد لديك تكليف كمسؤول لمجموعة.';

  @override
  String get groupAdminNoActiveSession => 'لا توجد حصة جارية لمجموعتك الآن.';

  @override
  String get groupAdminMyGroup => 'مجموعتي';

  @override
  String get groupAdminStudentScanned => 'تم التحقق من بطاقة الطالب';

  @override
  String groupAdminStudentId(String id) {
    return 'رقم الطالب: $id';
  }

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
  String get centerSearchHint => 'ابحث باسم المدرس أو السنتر أو المادة';

  @override
  String get directoryTitle => 'دليل المدرسين والسناتر';

  @override
  String get directorySubtitle =>
      'اكتشف المدرسين والسناتر والمجموعات ومواعيدها.';

  @override
  String get teacherDirectoryProfile => 'ملف المدرس والمجموعات';

  @override
  String get teacherDirectoryBrowse => 'تصفح الدليل';

  @override
  String get teacherTimezone => 'التوقيت';

  @override
  String get teacherCenters => 'السناتر التي يدرّس بها';

  @override
  String get teacherCentersEmpty => 'لا توجد سناتر معروضة لهذا المدرس.';

  @override
  String get teacherGroups => 'المجموعات والمواعيد';

  @override
  String get teacherGroupsEmpty => 'لا توجد مجموعات مطابقة للبحث.';

  @override
  String get teacherGradeFilter => 'تصفية حسب المرحلة أو الصف';

  @override
  String get teacherGradeFilterHint => 'مثال: الصف الأول الإعدادي';

  @override
  String get teacherGradeFilterClear => 'مسح تصفية الصف';

  @override
  String get teacherSchedule => 'الجدول الأسبوعي';

  @override
  String get teacherGroupRoom => 'الغرفة';

  @override
  String teacherGroupAvailableSeats(int count) {
    return 'المقاعد المتاحة: $count';
  }

  @override
  String teacherGroupDuration(int minutes) {
    return '$minutes دقيقة';
  }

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

  @override
  String get groupsStudentsTitle => 'المجموعات والطلاب';

  @override
  String get groupsStudentsSubtitle => 'إدارة الفصول والجداول وعضويات الطلاب.';

  @override
  String get groupsTab => 'المجموعات';

  @override
  String get studentsTab => 'الطلاب';

  @override
  String get groupCreate => 'إنشاء مجموعة';

  @override
  String get groupEdit => 'تعديل المجموعة';

  @override
  String get groupDetails => 'تفاصيل المجموعة';

  @override
  String get groupLiveSession => 'حصة جارية الآن';

  @override
  String groupSessionUntil(Object time) {
    return 'حتى $time';
  }

  @override
  String get groupSchedule => 'الجدول الأسبوعي';

  @override
  String get groupJoinCodes => 'أكواد الانضمام';

  @override
  String get groupName => 'اسم المجموعة';

  @override
  String get groupNameRequired => 'أدخل اسم المجموعة.';

  @override
  String get groupGrade => 'الصف الدراسي';

  @override
  String get groupGradeRequired => 'اختر المرحلة والصف الدراسي.';

  @override
  String get groupStage => 'المرحلة الدراسية';

  @override
  String get groupGradeNumber => 'رقم الصف';

  @override
  String get groupCenter => 'السنتر';

  @override
  String get groupCenterRequired => 'اختر السنتر.';

  @override
  String get groupNoCenters => 'أنشئ سنترًا أو انضم إلى سنتر قبل إضافة مجموعة.';

  @override
  String get groupOpenCenters => 'إدارة السناتر';

  @override
  String get groupSaved => 'تم حفظ المجموعة.';

  @override
  String get groupRoom => 'الغرفة (اختياري)';

  @override
  String get groupCapacity => 'السعة (اختياري)';

  @override
  String get groupCapacityRange => 'يجب أن تكون السعة بين 1 و500.';

  @override
  String get groupPerSessionPrice => 'سعر الحصة (اختياري)';

  @override
  String get groupMonthlyPrice => 'الاشتراك الشهري (اختياري)';

  @override
  String get groupPriceInvalid =>
      'أدخل مبلغًا غير سالب وبحد أقصى منزلتين عشريتين.';

  @override
  String get groupWhatsapp => 'رابط مجموعة واتساب (اختياري)';

  @override
  String get groupWhatsappInvalid =>
      'أدخل رابطًا صحيحًا يبدأ بـ HTTP أو HTTPS.';

  @override
  String get groupSlotAdd => 'إضافة حصة أسبوعية';

  @override
  String get groupSlotRemove => 'حذف الحصة';

  @override
  String get groupSlotDuration => 'مدة الحصة بالدقائق';

  @override
  String get groupSlotsRequired => 'أضف حصة أسبوعية واحدة على الأقل.';

  @override
  String get groupSlotsLimit => 'يمكن إضافة 14 حصة أسبوعية كحد أقصى.';

  @override
  String get groupSlotDurationRange =>
      'مدة الحصة يجب أن تكون من 15 إلى 480 دقيقة، ويجب أن تنتهي في نفس اليوم.';

  @override
  String get groupSlotOverlap => 'لا يمكن تداخل حصص المجموعة.';

  @override
  String get groupEffectiveFrom => 'بدء الجدول من';

  @override
  String get groupEffectiveFromDefault => 'استخدم تاريخ اليوم';

  @override
  String get groupRoomConflict =>
      'يوجد حصة لمدرس آخر في هذه الغرفة. هل تريد المتابعة؟';

  @override
  String get groupRoomConflictConfirm => 'المتابعة رغم تعارض الغرفة';

  @override
  String get groupActive => 'نشطة';

  @override
  String get groupArchived => 'مؤرشفة';

  @override
  String get groupArchiveToggle => 'الإبقاء على المجموعة نشطة';

  @override
  String get groupNoGroups => 'لا توجد مجموعات حتى الآن.';

  @override
  String get groupNoStudents => 'لا يوجد طلاب مسجلون في هذه المجموعة.';

  @override
  String groupCapacityValue(int count) {
    return 'السعة: $count';
  }

  @override
  String get studentStatusFilter => 'حالة العضوية';

  @override
  String get studentGroupFilter => 'المجموعة';

  @override
  String get allItems => 'الكل';

  @override
  String get studentStatusActive => 'نشط';

  @override
  String get studentStatusSuspended => 'موقوف';

  @override
  String get studentStatusBlacklisted => 'محظور';

  @override
  String studentAbsenceCount(int count) {
    return 'الغياب المتتالي: $count';
  }

  @override
  String get studentNoGroup => 'لا توجد مجموعة نشطة';

  @override
  String get studentsNoStudents => 'لم يتم العثور على طلاب.';

  @override
  String get studentDetails => 'تفاصيل الطالب';

  @override
  String get studentEmail => 'البريد الإلكتروني';

  @override
  String get studentPhone => 'رقم الهاتف';

  @override
  String get studentGuardian => 'ولي الأمر';

  @override
  String get studentGuardianPhone => 'هاتف ولي الأمر';

  @override
  String studentProfileCompletion(int percentage) {
    return 'اكتمال الملف الشخصي: $percentage%';
  }

  @override
  String get studentActiveGroups => 'المجموعات النشطة';

  @override
  String get studentReasonTitle => 'سبب تغيير الحالة';

  @override
  String get studentReasonRequired => 'أدخل السبب.';

  @override
  String get studentReasonLimit => 'يجب ألا يتجاوز السبب 500 حرف.';

  @override
  String get studentUnsuspend => 'إلغاء إيقاف الطالب';

  @override
  String get studentBlacklist => 'حظر الطالب';

  @override
  String get studentUnblacklist => 'إلغاء حظر الطالب';

  @override
  String get studentStatusUpdated => 'تم تحديث حالة الطالب.';

  @override
  String get groupJoinStatic => 'كود الانضمام الثابت';

  @override
  String get groupJoinDynamic => 'كود الانضمام المتغير';

  @override
  String get groupJoinStaticEnabled => 'تفعيل الكود الثابت';

  @override
  String get groupJoinDynamicEnabled => 'تفعيل الكود المتغير';

  @override
  String get groupJoinRotateStatic => 'تغيير الكود الثابت';

  @override
  String get groupJoinRotateDynamic => 'تحديث الكود المتغير';

  @override
  String groupJoinExpires(int seconds) {
    return 'ينتهي خلال $seconds ثانية';
  }

  @override
  String get groupJoinUrl => 'رابط الانضمام';

  @override
  String get groupJoinSave => 'حفظ إعدادات الأكواد';

  @override
  String get groupJoinCopied => 'تم النسخ.';

  @override
  String get groupJoinSaved => 'تم حفظ إعدادات أكواد الانضمام.';

  @override
  String get dayLabel => 'اليوم';

  @override
  String get daySunday => 'الأحد';

  @override
  String get dayMonday => 'الإثنين';

  @override
  String get dayTuesday => 'الثلاثاء';

  @override
  String get dayWednesday => 'الأربعاء';

  @override
  String get dayThursday => 'الخميس';

  @override
  String get dayFriday => 'الجمعة';

  @override
  String get daySaturday => 'السبت';

  @override
  String get stagePrimary => 'ابتدائي';

  @override
  String get stagePreparatory => 'إعدادي';

  @override
  String get stageSecondary => 'ثانوي';

  @override
  String get studentGender => 'النوع';

  @override
  String get studentBirthDate => 'تاريخ الميلاد';

  @override
  String get studentGuardianRelation => 'صلة ولي الأمر';

  @override
  String get cancel => 'إلغاء';

  @override
  String get confirm => 'تأكيد';

  @override
  String get qrOpenActions => 'فتح إجراءات رمز QR';

  @override
  String get qrCopy => 'نسخ الرمز';

  @override
  String get qrShare => 'مشاركة QR';

  @override
  String get qrSave => 'حفظ على الهاتف';

  @override
  String get qrCopied => 'تم نسخ محتوى رمز QR.';

  @override
  String get qrSaved => 'تم حفظ صورة QR في الصور.';

  @override
  String get qrActionFailed => 'تعذر تنفيذ إجراء QR. حاول مرة أخرى.';

  @override
  String get qrScanInstruction => 'امسح الرمز لفتح الرابط أو الانضمام.';

  @override
  String get groupWhatsApp => 'مجموعة واتساب';

  @override
  String get groupNoSchedule => 'لم تتم إضافة حصص أسبوعية بعد.';

  @override
  String get linkCopy => 'نسخ الرابط';

  @override
  String get linkCopied => 'تم نسخ الرابط.';

  @override
  String get linkOpenFailed => 'تعذر فتح الرابط.';

  @override
  String get linkCopyFailed => 'تعذر نسخ الرابط.';

  @override
  String get scheduleManagementTitle => 'الجدول';

  @override
  String get scheduleManagementSubtitle =>
      'إدارة الحصص الإضافية وتعديلات الجدول.';

  @override
  String scheduleDurationSummary(int minutes) {
    return '$minutes دقيقة';
  }

  @override
  String get scheduleDateRange => 'الفترة الزمنية';

  @override
  String get scheduleFilterGroups => 'المجموعة';

  @override
  String get scheduleAllGroups => 'كل المجموعات';

  @override
  String get scheduleNoGroups => 'لا توجد مجموعات متاحة.';

  @override
  String get scheduleExtraSession => 'إضافة حصة إضافية';

  @override
  String get scheduleExtraTitle => 'إضافة حصة لمرة واحدة';

  @override
  String get scheduleRescheduleTitle => 'تعديل موعد الحصة';

  @override
  String get scheduleMoveTitle => 'نقل الحصة';

  @override
  String get scheduleSessionDate => 'تاريخ الحصة';

  @override
  String get scheduleSessionTime => 'وقت البداية';

  @override
  String get scheduleDurationMinutes => 'مدة الحصة بالدقائق';

  @override
  String get scheduleOptionalDuration => 'مدة الحصة بالدقائق (اختياري)';

  @override
  String get scheduleActionReschedule => 'تعديل الموعد';

  @override
  String get scheduleActionMove => 'نقل لمجموعة أخرى';

  @override
  String get scheduleActionCancel => 'إلغاء الحصة';

  @override
  String get scheduleActionRestore => 'استعادة الحصة';

  @override
  String get scheduleSessionExtraBadge => 'حصة إضافية';

  @override
  String get scheduleSessionModifiedBadge => 'معدلة';

  @override
  String get scheduleSessionCancelledBadge => 'ملغاة';

  @override
  String get scheduleSessionCancelledReason => 'السبب';

  @override
  String get scheduleAddSuccess => 'تمت إضافة الحصة الإضافية.';

  @override
  String get scheduleRescheduleSuccess => 'تم تعديل موعد الحصة.';

  @override
  String get scheduleMoveSuccess => 'تم نقل الحصة.';

  @override
  String get scheduleCancelSuccess => 'تم إلغاء الحصة.';

  @override
  String get scheduleRestoreSuccess => 'تمت استعادة الحصة.';

  @override
  String get scheduleNoSessions => 'لا توجد حصص في هذه الفترة.';

  @override
  String get scheduleNoSessionsDescription => 'جرّب فترة زمنية أو مجموعة أخرى.';

  @override
  String get scheduleLoadMore => 'تحميل المزيد';

  @override
  String get scheduleBulkMenu => 'إجراءات جماعية';

  @override
  String get scheduleBulkCancel => 'إلغاء حصص في فترة';

  @override
  String get scheduleBulkShift => 'تقديم أو تأجيل حصص في فترة';

  @override
  String get scheduleBulkRange => 'الفترة المتأثرة';

  @override
  String get scheduleBulkGroups =>
      'المجموعات (عدم اختيار مجموعة يعني كل المجموعات)';

  @override
  String scheduleSelectedGroupCount(int count) {
    return 'تم اختيار $count مجموعة';
  }

  @override
  String get scheduleGroupLimit => 'اختر 100 مجموعة كحد أقصى.';

  @override
  String get scheduleShiftMinutes => 'الإزاحة بالدقائق (السالب يقدّم الحصة)';

  @override
  String get scheduleCancelReason => 'السبب (اختياري)';

  @override
  String get scheduleCancelReasonHint => 'حتى 300 حرف';

  @override
  String get scheduleDurationRequired => 'أدخل مدة الحصة.';

  @override
  String get scheduleDurationRange => 'يجب أن تكون المدة من 15 إلى 480 دقيقة.';

  @override
  String get scheduleDateRangeInvalid => 'اختر فترة صحيحة لا تتجاوز 62 يومًا.';

  @override
  String get scheduleShiftInvalid =>
      'أدخل إزاحة غير صفرية بين -720 و720 دقيقة.';

  @override
  String get scheduleReasonLimit => 'يجب ألا يتجاوز السبب 300 حرف.';

  @override
  String get scheduleConfirmCancelTitle => 'إلغاء هذه الحصة؟';

  @override
  String get scheduleConfirmCancelBody =>
      'سيتم وضع علامة ملغاة على الحصة ويمكن استعادتها لاحقًا.';

  @override
  String get scheduleConfirmRestoreTitle => 'استعادة هذه الحصة؟';

  @override
  String get scheduleConfirmRestoreBody => 'ستعود الحصة إلى الجدول.';

  @override
  String get scheduleConfirmBulkCancelTitle => 'إلغاء الحصص في هذه الفترة؟';

  @override
  String get scheduleConfirmBulkCancelBody =>
      'سيطبق الإجراء على المجموعات المختارة، أو كل المجموعات إذا لم تختر أي مجموعة.';

  @override
  String get scheduleConfirmBulkShiftTitle => 'تطبيق الإزاحة على الجدول؟';

  @override
  String get scheduleConfirmBulkShiftBody =>
      'سيتم تقديم أو تأجيل الحصص القادمة ضمن الفترة المختارة.';

  @override
  String get scheduleRoomConflictBody =>
      'اكتشف الخادم تعارضًا في الغرفة. تابع فقط بعد مراجعته وقبولك له.';

  @override
  String get scheduleBulkSuccess => 'اكتمل تعديل الجدول الجماعي.';

  @override
  String scheduleBulkResult(int affected, int skipped) {
    return 'تم تعديل $affected وتخطي $skipped.';
  }

  @override
  String get enrollmentTitle => 'التسجيلات';

  @override
  String get enrollmentSubtitle => 'إدارة تسجيل المجموعات وطلبات الطلاب.';

  @override
  String get enrollmentStaffRequests => 'طلبات التسجيل';

  @override
  String get enrollmentMyRequests => 'مجموعاتي وطلباتي';

  @override
  String get enrollmentRequestByCode => 'الانضمام بكود المجموعة';

  @override
  String get enrollmentCodeDialogTitle => 'أدخل كود المجموعة';

  @override
  String get enrollmentCodeLabel => 'كود المجموعة';

  @override
  String get enrollmentCodeHint => 'الصق الكود أو اكتبه';

  @override
  String get enrollmentCodeRequired => 'أدخل كود المجموعة.';

  @override
  String get enrollmentCodeLimit => 'يجب ألا يتجاوز الكود 160 حرفًا.';

  @override
  String get enrollmentSendRequest => 'إرسال الطلب';

  @override
  String get enrollmentActiveGroups => 'مجموعاتي الحالية';

  @override
  String get enrollmentPendingRequests => 'طلباتي';

  @override
  String get enrollmentNoActiveGroups => 'أنت غير مسجل في أي مجموعة حتى الآن.';

  @override
  String get enrollmentNoMyRequests => 'لا توجد طلبات تسجيل لديك.';

  @override
  String get enrollmentNoStaffRequests => 'لا توجد طلبات مطابقة لهذا الاختيار.';

  @override
  String get enrollmentRequestTypeJoin => 'انضمام';

  @override
  String get enrollmentRequestTypeTransfer => 'نقل';

  @override
  String get enrollmentRequestStatusPending => 'معلّق';

  @override
  String get enrollmentRequestStatusApproved => 'مقبول';

  @override
  String get enrollmentRequestStatusRejected => 'مرفوض';

  @override
  String get enrollmentRequestStatusCancelled => 'ملغي';

  @override
  String get enrollmentFilterAll => 'الكل';

  @override
  String get enrollmentFilterStatus => 'حالة الطلب';

  @override
  String get enrollmentStudentName => 'الطالب';

  @override
  String get enrollmentTargetGroup => 'المجموعة المطلوبة';

  @override
  String get enrollmentCurrentGroup => 'المجموعة الحالية';

  @override
  String get enrollmentRequestedAt => 'تاريخ الطلب';

  @override
  String get enrollmentApprove => 'قبول';

  @override
  String get enrollmentReject => 'رفض';

  @override
  String get enrollmentCancelRequest => 'إلغاء الطلب';

  @override
  String get enrollmentRejectTitle => 'رفض الطلب';

  @override
  String get enrollmentRejectNote => 'ملاحظة (اختيارية)';

  @override
  String get enrollmentRejectNoteHint => 'حتى 300 حرف';

  @override
  String get enrollmentRejectNoteLimit => 'يجب ألا تتجاوز الملاحظة 300 حرف.';

  @override
  String get enrollmentConfirmApproveTitle => 'قبول هذا الطلب؟';

  @override
  String get enrollmentConfirmApproveBody =>
      'سيتم تسجيل الطالب في المجموعة المطلوبة.';

  @override
  String get enrollmentConfirmCancelTitle => 'إلغاء طلبك؟';

  @override
  String get enrollmentConfirmCancelBody => 'سيتم سحب طلب التسجيل المعلّق.';

  @override
  String get enrollmentRequestSent => 'تم إرسال طلبك.';

  @override
  String get enrollmentRequestCancelled => 'تم إلغاء طلبك.';

  @override
  String get enrollmentRequestApproved => 'تم قبول طلب الطالب.';

  @override
  String get enrollmentRequestRejected => 'تم رفض طلب الطالب.';

  @override
  String get enrollmentStudentMoved => 'تم نقل الطالب إلى المجموعة المختارة.';

  @override
  String get enrollmentLoadMore => 'تحميل طلبات أخرى';

  @override
  String get enrollmentMoveStudent => 'نقل الطالب إلى مجموعة أخرى';

  @override
  String get enrollmentMoveStudentTitle => 'اختر المجموعة الجديدة';

  @override
  String enrollmentMoveStudentBody(String source, String target) {
    return 'نقل هذا الطالب من $source إلى $target؟';
  }

  @override
  String get enrollmentMoveChooseGroup => 'المجموعة الجديدة';

  @override
  String get enrollmentNoCompatibleGroups =>
      'لا توجد مجموعة نشطة مناسبة لصف هذا الطالب.';

  @override
  String get enrollmentConfirmMove => 'نقل الطالب';

  @override
  String get adminFinanceTitle => 'مالية الإدارة';

  @override
  String get adminFinanceCollectionsTab => 'التحصيلات';

  @override
  String get adminFinancePaymobReviewsTab => 'مراجعات Paymob';

  @override
  String get adminFinanceCommissionsTab => 'عمولات المنصة';

  @override
  String get adminDashboardPendingPaymentReviews =>
      'مراجعات إيصالات الدفع المعلقة';

  @override
  String get adminDashboardPaymobReviews => 'تسويات Paymob المعلقة';

  @override
  String get adminDashboardOpenPaymobReviews => 'فتح مراجعات Paymob';

  @override
  String get pendingCenterJoinRequests => 'طلبات انضمام السناتر المعلقة';

  @override
  String get adminFinanceProviderEvent => 'حدث مزود الدفع';

  @override
  String get adminFinanceTransaction => 'المعاملة';

  @override
  String get adminFinanceProviderAmount => 'المبلغ المؤكد من مزود الدفع';

  @override
  String get adminFinancePreviouslyRefunded => 'المبلغ المرتجع سابقًا';

  @override
  String get adminFinanceApproveAdjustment => 'قبول التسوية';

  @override
  String get adminFinanceRejectAdjustment => 'رفض التسوية';

  @override
  String get adminFinanceStudentDebtAdjustment => 'تعديل دين الطالب';

  @override
  String get adminFinanceCommissionReversal => 'عكس العمولة';

  @override
  String get adminFinanceCommissionServerValidation =>
      'يتحقق الخادم من حد العمولة المسجل.';

  @override
  String get adminFinanceDecisionNote => 'ملاحظة القرار';

  @override
  String get adminFinanceDecisionNoteRequired =>
      'أدخل ملاحظة قرار لا تتجاوز 300 حرف.';

  @override
  String get adminFinanceAdjustmentAmountInvalid =>
      'أدخل مبلغًا صحيحًا بحد أقصى منزلتين عشريتين.';

  @override
  String get adminFinanceNoPaymobReviews => 'لا توجد مراجعات Paymob معلقة.';

  @override
  String get adminFinanceCommissionSettings => 'إعدادات العمولة';

  @override
  String get adminFinancePerSession => 'عمولة الحصة (جنيه)';

  @override
  String get adminFinanceMonthlySubscription => 'عمولة الاشتراك الشهري (جنيه)';

  @override
  String get adminFinanceCommissionAmountInvalid =>
      'أدخل مبلغًا من 0 إلى 100,000 وبحد أقصى منزلتين عشريتين.';

  @override
  String get adminFinanceSaveSettings => 'حفظ الإعدادات';

  @override
  String get adminFinanceSettingsSaved => 'تم حفظ إعدادات العمولة.';

  @override
  String get adminFinanceAdjustmentResolved => 'تمت مراجعة تسوية Paymob.';

  @override
  String get adminFinanceTeacherSummaries => 'إجمالي العمولات حسب المدرس';

  @override
  String get notificationsTitle => 'الإشعارات';

  @override
  String get notificationsMarkAllRead => 'قراءة الكل';

  @override
  String get notificationsAll => 'الكل';

  @override
  String get notificationsUnread => 'غير المقروءة';

  @override
  String get notificationsEmpty => 'لا توجد إشعارات حتى الآن.';

  @override
  String get notificationsNoUnread => 'لا توجد إشعارات غير مقروءة.';

  @override
  String get notificationsLoadError =>
      'تعذر تحميل الإشعارات. تحقق من اتصالك ثم أعد المحاولة.';

  @override
  String get notificationsActionError => 'تعذر تنفيذ الإجراء. أعد المحاولة.';

  @override
  String get notificationsMarkedAllRead => 'تم تعليم الإشعارات كمقروءة.';

  @override
  String get notificationsShareWhatsApp => 'مشاركة عبر واتساب';

  @override
  String get notificationsShareError => 'تعذرت مشاركة الإشعار عبر واتساب.';

  @override
  String get notificationsLoadMore => 'تحميل المزيد';

  @override
  String get notificationsRetry => 'إعادة المحاولة';

  @override
  String get auditTitle => 'سجل التدقيق';

  @override
  String get auditSubtitle => 'راجع الإجراءات الإدارية على مساحة المدرس.';

  @override
  String get auditTargetFilter => 'تصفية بالمستخدم المتأثر';

  @override
  String get auditTargetId => 'معرف المستخدم (UUID)';

  @override
  String get auditInvalidTargetId => 'أدخل معرف UUID صحيحًا.';

  @override
  String get auditClearFilter => 'مسح التصفية';

  @override
  String get auditApplyFilter => 'تطبيق';

  @override
  String get auditAllTargets => 'كل المستخدمين المتأثرين';

  @override
  String get auditFilteredTarget => 'تصفية بمستخدم متأثر';

  @override
  String get auditActor => 'الفاعل';

  @override
  String get auditTarget => 'المستهدف';

  @override
  String get auditSystem => 'النظام';

  @override
  String get auditCreatedAt => 'وقت الحدث';

  @override
  String get auditAction => 'الإجراء';

  @override
  String get auditReason => 'السبب';

  @override
  String get auditDetailsTitle => 'تفاصيل الحدث';

  @override
  String get auditEmpty => 'لا توجد أحداث تدقيق.';

  @override
  String get auditLoadError =>
      'تعذر تحميل سجل التدقيق. تحقق من اتصالك ثم أعد المحاولة.';

  @override
  String get auditRetry => 'إعادة المحاولة';

  @override
  String get auditLoadMore => 'تحميل المزيد';

  @override
  String get auditLoadMoreRetry => 'إعادة تحميل المزيد';

  @override
  String get auditLoadMoreError =>
      'تعذر تحميل المزيد من الأحداث. أعد المحاولة.';

  @override
  String get connectivityTitle => 'اتصال الخدمة';

  @override
  String get connectivityChecking => 'جارٍ التحقق من استجابة الخادم';

  @override
  String get connectivityAvailable => 'الخادم يستجيب';

  @override
  String get connectivityUnavailable => 'تعذر التحقق من الاتصال بالخادم';

  @override
  String get connectivityNotChecked => 'لم يتم التحقق بعد';

  @override
  String connectivityLastChecked(String time) {
    return 'آخر تحقق: $time';
  }

  @override
  String get connectivityCheckNow => 'تحقق الآن';

  @override
  String get attendancePaymentFree => 'حصة مجانية';

  @override
  String get attendancePaymentPaid => 'مدفوعة للحصة';

  @override
  String get attendancePaymentMonthly => 'مغطاة بالاشتراك الشهري';

  @override
  String get attendancePaymentWallet => 'مغطاة من رصيد الطالب';

  @override
  String get attendancePaymentPending => 'الدفع قيد المراجعة';

  @override
  String get attendancePaymentPartial => 'الدفع غير مكتمل';

  @override
  String get attendancePaymentUnpaid => 'لم تُدفع بعد';

  @override
  String get attendancePaymentCompensation => 'حصة تعويضية';

  @override
  String get attendanceCollectCash => 'تحصيل كاش';

  @override
  String get attendanceCompleteAttendance => 'تسجيل الحضور';

  @override
  String get attendanceConfirmCashPayment => 'تأكيد استلام المبلغ';

  @override
  String get attendanceCashReceivedConfirm =>
      'تأكد من استلام المبلغ نقدًا من الطالب قبل تسجيله.';

  @override
  String get attendanceCashPerSession => 'دفع الحصة';

  @override
  String get attendanceCashMonthly => 'اشتراك الشهر';

  @override
  String get attendanceCashPaymentSuccess =>
      'تم تسجيل الدفع النقدي. جارٍ تسجيل الحضور.';

  @override
  String get attendancePaymentAmount => 'المبلغ';

  @override
  String get attendanceCashRetry => 'إعادة محاولة تسجيل الدفع بنفس رقم العملية';
}
