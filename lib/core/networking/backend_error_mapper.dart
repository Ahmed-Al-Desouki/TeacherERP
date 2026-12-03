/// Converts API domain errors into consistent, user-facing Arabic messages.
/// Unknown codes keep the API's own message; HTTP status text is the last resort.
abstract final class BackendErrorMapper {
  static const Map<String, String> _messages = {
    // Rate limits, authentication, profile and OTP.
    'RateLimit.Exceeded':
        'لقد تجاوزت الحد المسموح من المحاولات. يرجى الانتظار قليلاً ثم المحاولة مرة أخرى.',
    'Auth.Unauthorized': 'بيانات الدخول غير صحيحة أو انتهت الجلسة.',
    'Auth.InvalidCredentials': 'البريد الإلكتروني أو كلمة المرور غير صحيحة.',
    'Auth.InvalidRefreshToken':
        'انتهت صلاحية الجلسة. يرجى تسجيل الدخول مرة أخرى.',
    'Auth.AccountSuspended': 'تم إيقاف هذا الحساب. يرجى التواصل مع الإدارة.',
    'Auth.AccountLocked':
        'تم إيقاف المحاولات مؤقتًا لكثرة المحاولات غير الصحيحة. يرجى الانتظار ثم المحاولة مجددًا.',
    'Auth.ActivationRequired': 'يجب تفعيل الحساب أولًا قبل تسجيل الدخول.',
    'Auth.InvalidResetToken':
        'رابط أو رمز إعادة تعيين كلمة المرور غير صالح أو منتهي الصلاحية.',
    'Auth.InvalidCurrentPassword': 'كلمة المرور الحالية غير صحيحة.',
    'Auth.PasswordAlreadySet':
        'تم تعيين كلمة مرور لهذا الحساب بالفعل. استخدم خيار تغيير كلمة المرور.',
    'Auth.GoogleLoginRequired':
        'يجب تسجيل الدخول باستخدام Google لتعيين كلمة مرور أولى لهذا الحساب.',
    'Auth.PasswordResetFail':
        'تعذر إعادة تعيين كلمة المرور. راجع المتطلبات ثم حاول مرة أخرى.',
    'Auth.PasswordSetFail':
        'تعذر تعيين كلمة المرور. راجع المتطلبات ثم حاول مرة أخرى.',
    'Auth.PasswordChangeFail': 'تعذر تغيير كلمة المرور. حاول مرة أخرى.',
    'Auth.GoogleNotConfigured': 'تسجيل الدخول باستخدام Google غير متاح حاليًا.',
    'Auth.GoogleEmailNotVerified':
        'يرجى تأكيد البريد الإلكتروني في حساب Google ثم المحاولة مرة أخرى.',
    'Auth.InvalidGoogleToken':
        'تعذر التحقق من حساب Google. سجّل الدخول مجددًا.',
    'GOOGLE_SIGN_IN_CONFIGURATION':
        'تسجيل الدخول باستخدام Google غير مكتمل الإعداد. يرجى المحاولة لاحقًا.',
    'Otp.Invalid': 'رمز التحقق غير صحيح. يرجى التأكد والمحاولة مرة أخرى.',
    'Otp.Expired': 'انتهت صلاحية رمز التحقق. يرجى طلب رمز جديد.',
    'Otp.TooManyAttempts':
        'تجاوزت عدد محاولات التحقق المسموح بها. اطلب رمزًا جديدًا وحاول مرة أخرى.',
    'Otp.Locked': 'تم إيقاف التحقق مؤقتًا لكثرة المحاولات. حاول لاحقًا.',
    'Otp.HourlyLimit':
        'تجاوزت الحد المسموح لطلبات التحقق خلال الساعة. حاول لاحقًا.',
    'Otp.ResendTooSoon': 'انتظر قليلًا قبل طلب رمز تحقق جديد.',
    'User.NotFound': 'المستخدم غير موجود.',
    'User.ActivationFail': 'تعذر تفعيل الحساب. يرجى المحاولة مرة أخرى.',
    'User.CreationFail':
        'تعذر إنشاء الحساب. يرجى مراجعة البيانات والمحاولة مرة أخرى.',
    'User.DeleteFail': 'تعذر حذف الحساب. حاول مرة أخرى.',
    'User.ExternalLoginLinkFail':
        'تعذر ربط الحساب بتسجيل الدخول الخارجي. حاول مرة أخرى.',
    'User.RoleNotAllowed': 'لا تملك صلاحية استخدام هذا الدور.',
    'Profile.Incomplete': 'يرجى استكمال بيانات الملف الشخصي أولًا.',
    'Profile.InvalidImage': 'صيغة الصورة غير صالحة أو حجمها غير مدعوم.',
    'Profile.InvalidPhoneNumber': 'رقم الهاتف المدخل غير صحيح.',
    'Profile.PhoneNumberTaken': 'رقم الهاتف مستخدم بالفعل في حساب آخر.',

    // Teacher access requests, team, administration and workspace access.
    'TeacherRequest.NotFound': 'طلب الانضمام غير موجود.',
    'TeacherRequest.NotPending': 'تمت مراجعة هذا الطلب مسبقًا ولا يمكن تعديله.',
    'TeacherRequest.Expired': 'انتهت صلاحية طلب الانضمام.',
    'TeacherRequest.ReviewerNotAllowed': 'ليس لديك صلاحية مراجعة هذا الطلب.',
    'TeacherRequest.QuotaReached':
        'تم الوصول للحد الأقصى المسموح به من الطلبات.',
    'Team.EmailNotAvailable':
        'هذا البريد الإلكتروني غير متاح أو مستخدم بالفعل.',
    'Team.AlreadyMember': 'هذا العضو مضاف في الفريق بالفعل.',
    'Team.LimitReached': 'تم الوصول للحد الأقصى لعدد أعضاء الفريق.',
    'Team.EmailSendFailed':
        'تعذر إرسال البريد الإلكتروني حاليًا. يرجى المحاولة لاحقًا.',
    'Administration.EmailSendFailed':
        'تعذر إرسال البريد الإلكتروني حاليًا. يرجى المحاولة لاحقًا.',
    'Team.NotFound': 'عضو الفريق غير موجود.',
    'Team.AlreadyActivated': 'هذا الحساب مفعّل بالفعل.',
    'Administration.EmailInUse': 'البريد الإلكتروني مستخدم بالفعل.',
    'Administration.TeacherNotFound': 'المعلم غير موجود.',
    'Directory.TeacherNotFound': 'المعلم غير موجود.',
    'Administration.CenterNotFound': 'السنتر غير موجود.',
    'Center.NotFound': 'السنتر غير موجود.',
    'Administration.AlreadyLinked': 'مرتبط بهذا السنتر بالفعل.',
    'Teacher.Required': 'اختار مساحة العمل أولًا من قائمة المساحات.',
    'Tenant.Required': 'اختار مساحة العمل أولًا من قائمة المساحات.',
    'Teacher.Forbidden':
        'الحساب غير عضو في مساحة العمل المختارة أو تم إيقاف عضويته.',
    'Tenant.Forbidden':
        'الحساب غير عضو في مساحة العمل المختارة أو تم إيقاف عضويته.',
    'Teacher.InvalidHeader':
        'تعذر تحديد مساحة العمل. اختارها مرة أخرى من قائمة المساحات.',
    'Tenant.InvalidHeader':
        'تعذر تحديد مساحة العمل. اختارها مرة أخرى من قائمة المساحات.',
    'Teacher.NoMembership':
        'الحساب غير مرتبط بمساحة عمل حتى الآن. اطلب دعوة أو انضمامًا من المعلم.',
    'Tenant.NoMembership':
        'الحساب غير مرتبط بمساحة عمل حتى الآن. اطلب دعوة أو انضمامًا من المعلم.',
    'Teacher.InsufficientRole':
        'الدور الحالي للحساب لا يسمح بفتح هذه الصفحة. استخدم الحساب أو الدور المناسب.',
    'Tenant.InsufficientRole':
        'الدور الحالي للحساب لا يسمح بفتح هذه الصفحة. استخدم الحساب أو الدور المناسب.',
    'Tenant.Suspended': 'تم إيقاف عضويتك في مساحة العمل هذه.',
    'Tenant.MembershipSuspended': 'تم إيقاف عضويتك في مساحة العمل هذه.',
    'Teacher.Suspended': 'تم إيقاف عضويتك في مساحة العمل هذه.',
    'Teacher.MembershipSuspended': 'تم إيقاف عضويتك في مساحة العمل هذه.',

    // Attendance.
    'Attendance.AlreadyHasRecord': 'تم تسجيل حضور الطالب في هذه الجلسة بالفعل.',
    'Attendance.CenterLocationNotSet':
        'لم يحدد السنتر موقعه بعد، لذلك تعذر التحقق من الحضور.',
    'Attendance.ChooseGroup': 'اختر المجموعة لتسجيل الحضور.',
    'Attendance.CorrectionWindowClosed': 'انتهت مهلة تعديل سجل الحضور.',
    'Attendance.InvalidCode': 'رمز الحضور غير صالح أو منتهي الصلاحية.',
    'Attendance.LocationAccuracyInsufficient':
        'دقة تحديد الموقع غير كافية. حاول في مكان مفتوح.',
    'Attendance.LocationAccuracyRequired':
        'يجب السماح بتحديد الموقع بدقة لتسجيل الحضور.',
    'Attendance.LocationRequired': 'يلزم تحديد موقعك لتسجيل الحضور.',
    'Attendance.MockLocation': 'تعذر تسجيل الحضور لأن الموقع يبدو غير حقيقي.',
    'Attendance.NoSessionNow': 'لا توجد جلسة نشطة لتسجيل الحضور الآن.',
    'Attendance.NotDynamicMode':
        'تسجيل الحضور الديناميكي غير مفعّل لهذه الجلسة.',
    'Attendance.NotPending': 'طلب الحضور هذا لم يعد قيد المراجعة.',
    'Attendance.OutOfRange': 'أنت خارج نطاق الحضور المسموح به.',
    'Attendance.PaymentRequired':
        'لم يُسجّل دفع هذه الحصة بعد. اطلب من المدرس أو المساعد المفوّض تسجيل الدفع النقدي.',
    'Attendance.PaymentPending':
        'الدفع ما زال قيد المراجعة. لن يُسجّل الحضور قبل تأكيده.',
    'Attendance.PaymentPartial':
        'المبلغ المدفوع لا يغطي الحصة بالكامل. أكمل المبلغ لدى المدرس أو المساعد المفوّض.',
    'Attendance.ReasonRequired': 'يرجى كتابة سبب تعديل الحضور.',
    'Attendance.RecordNotFound': 'سجل الحضور غير موجود.',
    'Attendance.SelfScanDisabled': 'تسجيل الحضور الذاتي غير متاح لهذه الجلسة.',
    'Attendance.SessionCancelled': 'تم إلغاء الجلسة ولا يمكن تسجيل الحضور.',
    'Attendance.SessionNotStarted': 'لم تبدأ الجلسة بعد.',
    'Attendance.StudentNotFound': 'الطالب غير موجود.',
    'Attendance.StudentNotInGroup': 'الطالب غير مسجل في هذه المجموعة.',
    'Attendance.Suspended': 'تم إيقاف تسجيل الحضور لهذا الحساب.',

    // Centers and invitations.
    'Center.AlreadyMember': 'أنت عضو بالفعل في هذا السنتر.',
    'Center.GeofenceRadiusInvalid': 'نطاق الحضور يجب أن يكون بين 10 و500 متر.',
    'Center.InvitationAlreadyUsed': 'تم استخدام هذه الدعوة بالفعل.',
    'Center.InvitationExpired': 'انتهت صلاحية الدعوة.',
    'Center.InvitationNotFound': 'الدعوة غير موجودة أو لم تعد صالحة.',
    'Center.JoinRequestLimitReached':
        'وصلت إلى الحد الأقصى لطلبات الانضمام إلى السناتر.',
    'Center.JoinRequestNotFound': 'طلب الانضمام إلى السنتر غير موجود.',
    'Center.JoinRequestNotPending':
        'تمت مراجعة طلب الانضمام إلى السنتر بالفعل.',
    'Center.JoinRequestPending': 'لديك طلب انضمام قيد المراجعة لهذا السنتر.',
    'Center.JoinRequestResendTooSoon':
        'يمكنك إعادة إرسال التذكير بعد مرور 24 ساعة.',
    'Center.LocationAlreadyOwned': 'لديك سنتر مسجل في هذا الموقع بالفعل.',
    'Center.LocationInvalid': 'موقع السنتر غير صالح. تحقق من خط العرض والطول.',
    'Center.LocationRequired': 'يرجى تحديد موقع السنتر.',
    'Center.MissingOwner': 'تعذر العثور على مالك السنتر.',
    'Center.NotificationUnavailable': 'تعذر إرسال التذكير حاليًا. حاول لاحقًا.',
    'Center.TeacherSpaceNotFound': 'مساحة عمل المعلم غير موجودة أو غير نشطة.',

    // Enrollment and group administration.
    'Enrollment.AlreadyEnrolled': 'الطالب مسجل في هذه المجموعة بالفعل.',
    'Enrollment.AlreadyPending': 'لديك طلب انضمام قيد المراجعة بالفعل.',
    'Enrollment.GradeLevelMismatch':
        'المرحلة الدراسية لا تتوافق مع هذه المجموعة.',
    'Enrollment.GradeLevelNotConfigured':
        'لم تُحدد المرحلة الدراسية لهذه المجموعة.',
    'Enrollment.GroupFull': 'اكتمل العدد المتاح في هذه المجموعة.',
    'Enrollment.GroupNotFound': 'المجموعة غير موجودة.',
    'Enrollment.NotAllowed': 'لا يمكنك الانضمام إلى هذه المجموعة.',
    'Enrollment.NotEnrolled': 'الطالب غير مسجل في هذه المجموعة.',
    'Enrollment.NotPending': 'تمت مراجعة طلب الانضمام بالفعل.',
    'Enrollment.RequestNotFound': 'طلب الانضمام غير موجود.',
    'Enrollment.SameGroup': 'الطالب موجود في هذه المجموعة بالفعل.',
    'Group.CenterNotAllowed': 'هذه المجموعة لا تتبع السنتر المحدد.',
    'Group.Inactive': 'هذه المجموعة غير نشطة حاليًا.',
    'Group.NameTaken': 'اسم المجموعة مستخدم بالفعل.',
    'Group.NotFound': 'المجموعة غير موجودة.',
    'GroupAdmin.AlreadyAdmin': 'الطالب مسؤول في هذه المجموعة بالفعل.',
    'GroupAdmin.CannotRecordSelf': 'لا يمكنك تسجيل حضورك بصفتك مسؤول المجموعة.',
    'GroupAdmin.LimitReached': 'تم الوصول للحد الأقصى لمسؤولي المجموعة.',
    'GroupAdmin.NotAdmin': 'هذا الطالب ليس مسؤولًا في المجموعة.',
    'GroupAdmin.NotAllowed': 'ليس لديك صلاحية إدارة هذه المجموعة.',
    'GroupAdmin.NotEnrolled': 'يجب تسجيل الطالب في المجموعة أولًا.',
    'GroupAdmin.RequestAlreadyPending':
        'لديك طلب تغيير مسؤول قيد المراجعة بالفعل.',
    'GroupAdmin.RequestNotFound': 'طلب تغيير المسؤول غير موجود.',
    'GroupAdmin.RequestNotPending': 'تمت مراجعة طلب تغيير المسؤول بالفعل.',
    'GroupAdmin.StudentNotActive': 'حساب الطالب غير نشط.',

    // Session schedule and content.
    'Session.Cancelled': 'تم إلغاء الجلسة.',
    'Session.HasPendingCompensations':
        'لا يمكن تعديل الجلسة لوجود حصص تعويضية قيد المعالجة.',
    'Session.InPast': 'لا يمكن تعديل جلسة انتهت بالفعل.',
    'Session.MoveBlockedByAttendance': 'لا يمكن نقل الجلسة بعد تسجيل الحضور.',
    'Session.MoveBlockedByCompensation':
        'لا يمكن نقل الجلسة لوجود حصة تعويضية مرتبطة بها.',
    'Session.MoveBlockedByRequest': 'لا يمكن نقل الجلسة لوجود طلب مرتبط بها.',
    'Session.NewTimeInPast': 'موعد الجلسة الجديد يجب أن يكون في المستقبل.',
    'Session.NotFound': 'الجلسة غير موجودة.',
    'Session.TimeConflict': 'يتعارض الموعد مع جلسة أو مجموعة أخرى.',
    'Schedule.RoomConflictConfirmationRequired':
        'يوجد تعارض في المكان. أكّد المتابعة إذا كنت تريد استخدامه.',
    'SessionContent.AttachmentNotFound': 'الملف غير موجود.',
    'SessionContent.EmptyFile': 'الملف فارغ.',
    'SessionContent.FileRequired': 'اختر ملفًا أولًا.',
    'SessionContent.FileTooLarge':
        'حجم الملف يتجاوز الحد المسموح (10 ميجابايت).',
    'SessionContent.KindRequired': 'حدد نوع الملف.',
    'SessionContent.LimitReached': 'وصلت إلى الحد الأقصى لملفات هذه الجلسة.',
    'SessionContent.OnlyOwnFiles': 'يمكنك حذف الملفات التي رفعتها فقط.',
    'SessionContent.OutsideAdminWindow':
        'إدارة ملفات الجلسة متاحة للمسؤول قرب موعد الجلسة فقط.',
    'SessionContent.UnsupportedType':
        'نوع الملف غير مدعوم. استخدم صورة أو ملف PDF.',

    // Students, timeline, notifications and directory.
    'Student.AlreadyBlacklisted': 'الطالب موجود في القائمة السوداء بالفعل.',
    'Student.NotBlacklisted': 'الطالب غير موجود في القائمة السوداء.',
    'Student.NotFound': 'الطالب غير موجود.',
    'Student.NotSuspended': 'حساب الطالب غير موقوف.',
    'StudentTimeline.InvalidRange': 'الفترة المحددة لعرض سجل الطالب غير صالحة.',
    'StudentTimeline.StudentOnly': 'هذه الخدمة متاحة لحسابات الطلاب فقط.',
    'Notification.NotFound': 'الإشعار غير موجود.',
    'Notifications.ShareUnavailable': 'مشاركة الإشعار غير متاحة حاليًا.',
    'Directory.InvalidTerm': 'عبارة البحث غير صالحة.',

    // File storage.
    'FileStorage.NotConfigured': 'خدمة تخزين الملفات غير متاحة حاليًا.',
    'FileStorage.UploadFailed': 'تعذر رفع الملف. حاول مرة أخرى.',
    'FileStorage.DeleteFailed': 'تعذر حذف الملف. حاول مرة أخرى.',

    // Finance and payment errors.
    'Finance.CommissionCollectionAlreadyRequested':
        'تم طلب تحصيل العمولة لهذه الفترة بالفعل.',
    'Finance.ExternalPaymentNotFound': 'عملية الدفع غير موجودة.',
    'Finance.ExternalPaymentNotPending': 'عملية الدفع هذه لم تعد قيد المراجعة.',
    'Finance.IdempotencyKeyReused':
        'تم استخدام معرّف العملية سابقًا لطلب مختلف.',
    'Finance.InsufficientPayment': 'المبلغ المدفوع أقل من المبلغ المستحق.',
    'Finance.InvalidAmount': 'المبلغ المدخل غير صالح.',
    'Finance.InvalidCollectionReportRequest': 'بيانات تقرير التحصيل غير صالحة.',
    'Finance.InvalidCommissionPeriod': 'فترة العمولة المحددة غير صالحة.',
    'Finance.InvalidCommissionSettings': 'إعدادات العمولة غير صالحة.',
    'Finance.InvalidCommissionSettlement': 'بيانات تسوية العمولة غير صالحة.',
    'Finance.InvalidIdempotencyKey': 'معرّف عملية الدفع غير صالح.',
    'Finance.InvalidPaymentLink': 'رابط الدفع غير صالح أو منتهي.',
    'Finance.InvalidPaymentMethod': 'طريقة الدفع المحددة غير مدعومة.',
    'Finance.InvalidPaymobAdjustmentDecision':
        'قرار مراجعة تعديل الدفع غير صالح.',
    'Finance.InvalidPaymobAdjustmentPage':
        'رقم صفحة مراجعة تعديلات الدفع غير صالح.',
    'Finance.InvalidPaymobCommissionReversal': 'بيانات عكس العمولة غير صالحة.',
    'Finance.MonthlyPriceNotConfigured': 'لم يتم تحديد سعر الاشتراك الشهري.',
    'Finance.NoCommissionDue': 'لا توجد عمولة مستحقة للتحصيل.',
    'Finance.NoOutstandingDebt': 'لا توجد مبالغ مستحقة على هذا الحساب.',
    'Finance.PaymentAlreadyPending': 'يوجد إيصال دفع قيد المراجعة بالفعل.',
    'Finance.PaymentImageInvalid': 'صورة الدفع غير صالحة أو لا يمكن قراءتها.',
    'Finance.PaymentQrRequired': 'رمز QR للدفع مطلوب لإكمال العملية.',
    'Finance.PaymentReceiptInvalid': 'إيصال الدفع غير صالح.',
    'Finance.PaymentReceiptRequired': 'أرفق إيصال الدفع لإكمال العملية.',
    'Finance.PaymentSettingsRequired': 'أكمل إعدادات الدفع أولًا.',
    'Finance.PaymobAdjustmentAlreadyResolved': 'تمت مراجعة تعديل الدفع بالفعل.',
    'Finance.PaymobAdjustmentExceedsRefund':
        'قيمة التعديل أكبر من قيمة المبلغ المسترد.',
    'Finance.PaymobAdjustmentNotFound': 'طلب تعديل الدفع غير موجود.',
    'Finance.PaymobAdjustmentNotReviewable':
        'طلب تعديل الدفع غير متاح للمراجعة.',
    'Finance.PaymobAdjustmentResolveInOrder': 'راجع تعديلات الدفع بالترتيب.',
    'Finance.PaymobAmountInvalid': 'قيمة الدفع غير صالحة.',
    'Finance.PaymobBillingProfileIncomplete':
        'أكمل بيانات الفوترة قبل إتمام الدفع.',
    'Finance.PaymobConfigurationInvalid': 'إعدادات بوابة الدفع غير صالحة.',
    'Finance.PaymobCredentialsRejected': 'تعذر التحقق من بيانات بوابة الدفع.',
    'Finance.PaymobIntegrationNotConfigured': 'بوابة الدفع غير مهيأة حاليًا.',
    'Finance.PaymobIntentCreationFailed':
        'تعذر إنشاء عملية الدفع. حاول لاحقًا.',
    'Finance.PaymobIntentPersistenceFailed':
        'تعذر حفظ عملية الدفع. حاول لاحقًا.',
    'Finance.PaymobInvalidResponse': 'وصل رد غير صالح من بوابة الدفع.',
    'Finance.PaymobPaymentAlreadyPending':
        'يوجد دفع إلكتروني قيد المعالجة بالفعل.',
    'Finance.PaymobPaymentMethodUnsupported':
        'طريقة الدفع الإلكتروني هذه غير مدعومة.',
    'Finance.PaymobPaymentNotPending':
        'عملية الدفع الإلكتروني لم تعد قيد المراجعة.',
    'Finance.PaymobRedirectionUrlInvalid': 'رابط بوابة الدفع غير صالح.',
    'Finance.PaymobRedirectionUrlRequired':
        'تعذر بدء الدفع لعدم توفر رابط بوابة الدفع.',
    'Finance.PaymobRequestRejected':
        'رفضت بوابة الدفع الطلب. تحقق من البيانات وحاول لاحقًا.',
    'Finance.PaymobShopifyIntegrationNotSupported':
        'الربط مع Shopify غير مدعوم في إعداد الدفع الحالي.',
    'Finance.PaymobTransactionNotReviewable':
        'عملية الدفع هذه غير متاحة للمراجعة.',
    'Finance.PaymobUnavailable': 'بوابة الدفع غير متاحة حاليًا. حاول لاحقًا.',
    'Finance.PaymobWebhookUrlRequired': 'عنوان إشعارات بوابة الدفع غير مهيأ.',
    'Finance.PreviousDebtMustBeSettled':
        'يجب سداد المستحقات السابقة قبل المتابعة.',
    'Finance.RejectedPaymobAdjustmentHasAmounts':
        'لا يمكن رفض تعديل دفع يحتوي على مبالغ مسجلة.',
    'Finance.SessionChargeNotFound': 'مستحقات الجلسة غير موجودة.',
    'Finance.StudentOnly': 'خدمة الدفع هذه متاحة لحسابات الطلاب فقط.',
    'Finance.StudentOrSessionNotFound': 'الطالب أو الجلسة غير موجودة.',
    'Finance.SubscriptionAlreadyExists': 'يوجد اشتراك مسجل بالفعل.',
    'Finance.UnsupportedPaymentType': 'نوع الدفع هذا غير مدعوم.',
    'Paymob.InvalidPayload': 'بيانات إشعار الدفع غير صالحة.',
    'Paymob.InvalidSignature': 'تعذر التحقق من توقيع إشعار الدفع.',
  };

  /// Returns a mapped Arabic message, then the server message, or null so the
  /// caller can use its final HTTP/transport fallback.
  static String? map(String? errorCode, String? errorMessage) {
    final code = errorCode?.trim();
    if (code != null && code.isNotEmpty) {
      final exact = _messages[code];
      if (exact != null) return exact;
      if (code.startsWith('Tenant.')) {
        return 'ليس لديك صلاحية للوصول إلى مساحة العمل هذه.';
      }
    }
    final backendMessage = errorMessage?.trim();
    return backendMessage == null || backendMessage.isEmpty
        ? null
        : backendMessage;
  }
}
