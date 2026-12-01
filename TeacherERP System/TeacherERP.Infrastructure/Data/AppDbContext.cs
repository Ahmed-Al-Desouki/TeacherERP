// موجود (تعديل) — TeacherERP.Infrastructure/Data/AppDbContext.cs
using Microsoft.AspNetCore.Identity;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Storage.ValueConversion;
using TeacherERP.Domain.Entities;
using System;
using System.Reflection;
using Microsoft.AspNetCore.Identity.EntityFrameworkCore;
using TeacherERP.Application.Interfaces;

namespace TeacherERP.Infrastructure.Data
{
    // توريث من IdentityDbContext لدمج جداول الـ Security جاهزة
    public class AppDbContext : IdentityDbContext<ApplicationUser, IdentityRole<Guid>, Guid>
    {
        // كل DateTime في النظام UTC: نضمن أن يُقرأ بصفته UTC حتى يظهر في الـ JSON بالـ Z (لا تغيير في شكل الجداول)
        private static readonly ValueConverter<DateTime, DateTime> UtcConverter = new(
            v => v,
            v => DateTime.SpecifyKind(v, DateTimeKind.Utc));

        private static readonly ValueConverter<DateTime?, DateTime?> NullableUtcConverter = new(
            v => v,
            v => v.HasValue ? DateTime.SpecifyKind(v.Value, DateTimeKind.Utc) : v);

        private readonly ICurrentTenantAccessor? _currentTenant;

        // اختياري عمداً: أدوات الـ Migrations (AppDbContextFactory) تنشئ الـ Context بدونه.
        // وبدون سنتر محدد يكون الفلتر العام آمناً (يرجّع نتيجة فاضية).
        public AppDbContext(DbContextOptions<AppDbContext> options, ICurrentTenantAccessor? currentTenant = null) : base(options)
        {
            _currentTenant = currentTenant;
        }

        // السنتر الحالي للفلتر العام (يُقرأ لكل Query، وGuid.Empty يعني لا سنتر فلا نتائج)
        private Guid CurrentTenantId => _currentTenant?.TenantId ?? Guid.Empty;
        private bool IsAssistant => _currentTenant?.Current?.Role == TenantRole.Assistant;
        private IReadOnlyCollection<Guid> AllowedCenterIds => _currentTenant?.Current?.CenterIds ?? Array.Empty<Guid>();

        // تسجيل الجداول في قاعدة البيانات
        public DbSet<LoginSession> LoginSessions { get; set; }
        public DbSet<Tenant> Tenants { get; set; }
        public DbSet<TenantMember> TenantMembers { get; set; }
        public DbSet<AssistantCenterAccess> AssistantCenterAccesses { get; set; }
        public DbSet<Center> Centers { get; set; }
        public DbSet<CenterTeacher> CenterTeachers { get; set; }
        public DbSet<CenterJoinRequest> CenterJoinRequests { get; set; }
        public DbSet<CenterInvitation> CenterInvitations { get; set; }
        public DbSet<TenantSettings> TenantSettings { get; set; }
        public DbSet<Group> Groups { get; set; }
        public DbSet<GroupScheduleSlot> GroupScheduleSlots { get; set; }
        public DbSet<GroupEnrollment> GroupEnrollments { get; set; }
        public DbSet<EnrollmentRequest> EnrollmentRequests { get; set; }
        public DbSet<GroupAdminRequest> GroupAdminRequests { get; set; }
        public DbSet<Notification> Notifications { get; set; }
        public DbSet<PushDeviceToken> PushDeviceTokens { get; set; }
        public DbSet<Session> Sessions { get; set; }
        public DbSet<SessionAttachment> SessionAttachments { get; set; }
        public DbSet<AttendanceRecord> AttendanceRecords { get; set; }
        public DbSet<Transaction> Transactions { get; set; }
        public DbSet<PaymentEvent> PaymentEvents { get; set; }
        public DbSet<PaymobAdjustmentReview> PaymobAdjustmentReviews { get; set; }
        public DbSet<PlatformCommission> PlatformCommissions { get; set; }
        public DbSet<PlatformCommissionSettings> PlatformCommissionSettings { get; set; }
        public DbSet<FinancialObligation> FinancialObligations { get; set; }
        public DbSet<FinancialPaymentAllocation> FinancialPaymentAllocations { get; set; }
        public DbSet<MonthlySubscription> MonthlySubscriptions { get; set; }
        public DbSet<TeacherPaymentSettings> TeacherPaymentSettings { get; set; }
        public DbSet<AuditLog> AuditLogs { get; set; }
        public DbSet<TeacherAccessRequest> TeacherAccessRequests { get; set; }
        public DbSet<TransientAuthState> TransientAuthStates { get; set; }


        protected override void OnModelCreating(ModelBuilder builder)
        {
            // سطر إجباري لتوليد جداول الـ Identity بشكل سليم
            base.OnModelCreating(builder);

            // 1. علاقة المستخدم مع جلسات الدخول (One-to-Many)
            builder.Entity<ApplicationUser>()
                .HasMany(u => u.LoginSessions)
                .WithOne(s => s.User)
                .HasForeignKey(s => s.UserId)
                .OnDelete(DeleteBehavior.Cascade); // إذا حُذف المستخدم، تُحذف جلساته

            builder.Entity<LoginSession>(entity =>
            {
                entity.Property(s => s.DeviceId).HasMaxLength(128).IsRequired();
                entity.Property(s => s.DeviceName).HasMaxLength(256).IsRequired();
                entity.Property(s => s.RefreshTokenHash).HasMaxLength(64).IsRequired();
                entity.Property(s => s.PreviousRefreshTokenHash).HasMaxLength(64);

                // للبحث السريع عن جلسات المستخدم وجهازه
                entity.HasIndex(s => new { s.UserId, s.DeviceId });
            });

            builder.Entity<TransientAuthState>(entity =>
            {
                entity.ToTable("TransientAuthStates");
                entity.HasKey(x => x.Id);
                entity.Property(x => x.Email).HasMaxLength(256).IsRequired();
                entity.Property(x => x.Purpose).HasMaxLength(32).IsRequired();
                entity.Property(x => x.OtpHash).HasMaxLength(64);
                entity.Property(x => x.GrantHash).HasMaxLength(64);
                entity.Property(x => x.PayloadJson).HasMaxLength(4000);
                entity.HasIndex(x => new { x.Purpose, x.Email }).IsUnique();
                entity.HasIndex(x => new { x.CodeExpiresAtUtc, x.IssueWindowEndsAtUtc, x.GrantExpiresAtUtc, x.PayloadExpiresAtUtc });
            });


            // بروفايل الطالب: الجنس وبيانات ولي الأمر (في نفس جدول المستخدمين) وفرادة موبايل الطالب
            builder.Entity<ApplicationUser>(entity =>
            {
                entity.Property(u => u.TimeZoneId).HasMaxLength(64).HasDefaultValue("UTC").IsRequired();
                entity.Property(u => u.Gender).HasConversion<string>().HasMaxLength(16);

                entity.OwnsOne(u => u.Guardian, guardian =>
                {
                    guardian.Property(g => g.Name).HasMaxLength(100).IsRequired();
                    guardian.Property(g => g.PhoneNumber).HasMaxLength(20).IsRequired();
                    guardian.Property(g => g.Relation).HasConversion<string>().HasMaxLength(32).IsRequired();
                });

                // Identity يجعل PhoneNumber بطول max، ولازم طول محدد لإنشاء Index عليه
                entity.Property(u => u.PhoneNumber).HasMaxLength(20);

                // فهرس فريد مُرشَّح (الحقل اختياري، فالقيم الفارغة لا تتعارض)
                entity.HasIndex(u => u.PhoneNumber).IsUnique().HasFilter("[PhoneNumber] IS NOT NULL");
            });

            // 2. السنتر (Tenant): مالكه المدرس (SuperAdmin)، ولكل مدرس سنتر واحد فقط
            builder.Entity<Tenant>(entity =>
            {
                entity.Property(t => t.Name).HasMaxLength(150).IsRequired();
                entity.Property(t => t.Subject).HasMaxLength(100);
                entity.Property(t => t.TimeZoneId).HasMaxLength(64).IsRequired();
                entity.Property(t => t.Status).HasConversion<string>().HasMaxLength(16);

                entity.HasOne<ApplicationUser>()
                    .WithMany()
                    .HasForeignKey(t => t.OwnerId)
                    .OnDelete(DeleteBehavior.Restrict);

                entity.HasIndex(t => t.OwnerId).IsUnique();
            });

            // 2.1 السنتر (المكان): صاحبه مدرس، ويضم مدرسين عبر CenterTeacher (غير معزول بالـ Tenant عمداً)
            builder.Entity<Center>(entity =>
            {
                entity.Property(c => c.Name).HasMaxLength(150).IsRequired();
                entity.Property(c => c.Address).HasMaxLength(300);

                entity.HasOne<ApplicationUser>()
                    .WithMany()
                    .HasForeignKey(c => c.OwnerUserId)
                    .OnDelete(DeleteBehavior.Restrict);

                entity.HasIndex(c => c.OwnerUserId);
            });

            // 2.2 مدرس في سنتر: المدرس الواحد مرة واحدة في السنتر الواحد
            builder.Entity<CenterTeacher>(entity =>
            {
                entity.Property(x => x.Status).HasConversion<string>().HasMaxLength(16);
                entity.Property(x => x.Origin).HasConversion<string>().HasMaxLength(16);

                entity.HasOne(x => x.Center)
                    .WithMany()
                    .HasForeignKey(x => x.CenterId)
                    .OnDelete(DeleteBehavior.Restrict);

                entity.HasOne<Tenant>()
                    .WithMany()
                    .HasForeignKey(x => x.TenantId)
                    .OnDelete(DeleteBehavior.Restrict);

                entity.HasIndex(x => new { x.CenterId, x.TenantId }).IsUnique();
                entity.HasIndex(x => x.TenantId);
            });

            builder.Entity<CenterJoinRequest>(entity =>
            {
                entity.Property(x => x.Status).HasConversion<string>().HasMaxLength(16).IsRequired();
                entity.Property(x => x.DecisionNote).HasMaxLength(300);
                entity.HasOne<Center>().WithMany().HasForeignKey(x => x.CenterId).OnDelete(DeleteBehavior.Restrict);
                entity.HasOne<Tenant>().WithMany().HasForeignKey(x => x.TenantId).OnDelete(DeleteBehavior.Restrict);
                entity.HasIndex(x => new { x.CenterId, x.TenantId }).IsUnique()
                    .HasFilter("[Status] = 'Pending'");
                entity.HasIndex(x => new { x.TenantId, x.Status });
                entity.HasIndex(x => new { x.CenterId, x.Status, x.CreatedAt });
            });

            builder.Entity<CenterInvitation>(entity =>
            {
                entity.Property(x => x.TokenHash).HasMaxLength(64).IsRequired();
                entity.Property(x => x.Status).HasConversion<string>().HasMaxLength(16).IsRequired();
                entity.HasOne<Center>().WithMany().HasForeignKey(x => x.CenterId).OnDelete(DeleteBehavior.Restrict);
                entity.HasIndex(x => x.TokenHash).IsUnique();
                entity.HasIndex(x => new { x.CenterId, x.Status, x.CreatedAt });
                entity.HasIndex(x => x.ExpiresAtUtc);
            });

            // 3. عضوية المستخدم في السنتر (الحساب واحد، والعضويات بعدد السناتر)
            builder.Entity<TenantMember>(entity =>
            {
                entity.Property(m => m.Role).HasConversion<string>().HasMaxLength(16);
                entity.Property(m => m.Status).HasConversion<string>().HasMaxLength(16);
                entity.Property(m => m.CurrentBalance).HasColumnType("decimal(18,2)");

                entity.HasOne(m => m.Tenant)
                    .WithMany()
                    .HasForeignKey(m => m.TenantId)
                    .OnDelete(DeleteBehavior.Restrict);

                entity.HasOne(m => m.User)
                    .WithMany()
                    .HasForeignKey(m => m.UserId)
                    .OnDelete(DeleteBehavior.Cascade); // إذا حُذف المستخدم، تُحذف عضوياته

                entity.HasIndex(m => new { m.TenantId, m.UserId }).IsUnique();
                entity.HasIndex(m => m.UserId);
            });

            builder.Entity<AssistantCenterAccess>(entity =>
            {
                entity.HasOne<Tenant>().WithMany().HasForeignKey(x => x.TenantId).OnDelete(DeleteBehavior.Restrict);
                entity.HasOne<ApplicationUser>().WithMany().HasForeignKey(x => x.AssistantUserId).OnDelete(DeleteBehavior.Cascade);
                entity.HasOne<Center>().WithMany().HasForeignKey(x => x.CenterId).OnDelete(DeleteBehavior.Restrict);
                entity.HasOne<ApplicationUser>().WithMany().HasForeignKey(x => x.GrantedByUserId).OnDelete(DeleteBehavior.Restrict);
                entity.HasIndex(x => new { x.TenantId, x.AssistantUserId, x.CenterId }).IsUnique();
                entity.HasIndex(x => new { x.TenantId, x.CenterId });
            });

            // سر الحضور: طول ثابت (32 بايت Hex)
            builder.Entity<TenantSettings>()
                .Property(s => s.QrSecret)
                .HasMaxLength(64)
                .IsRequired();

            // 4. علاقة إعدادات السنتر بالسنتر (One-to-One)
            builder.Entity<TenantSettings>()
                .HasOne<Tenant>()
                .WithOne()
                .HasForeignKey<TenantSettings>(ts => ts.TenantId)
                .OnDelete(DeleteBehavior.Restrict);

            // 5. ارتباط الكيانات التابعة للسنتر به (Restrict لمنع حذف سنتر بيانات تابعة له بالخطأ)
            builder.Entity<Group>(entity =>
            {
                entity.HasOne<Tenant>().WithMany().HasForeignKey(g => g.TenantId).OnDelete(DeleteBehavior.Restrict);
                entity.Property(g => g.StaticJoinCode).HasMaxLength(20);
                entity.Property(g => g.DynamicJoinSecret).HasMaxLength(64);
                entity.Property(g => g.StaticJoinEnabled).HasDefaultValue(true);
                entity.Property(g => g.DynamicJoinEnabled).HasDefaultValue(true);
                entity.HasIndex(g => g.StaticJoinCode)
                    .IsUnique()
                    .HasFilter("[StaticJoinCode] IS NOT NULL");
            });

            builder.Entity<Session>()
                .HasOne<Tenant>().WithMany().HasForeignKey(s => s.TenantId).OnDelete(DeleteBehavior.Restrict);

            builder.Entity<AttendanceRecord>()
                .HasOne<Tenant>().WithMany().HasForeignKey(a => a.TenantId).OnDelete(DeleteBehavior.Restrict);

            builder.Entity<Transaction>(entity =>
            {
                entity.HasOne<Tenant>().WithMany().HasForeignKey(t => t.TenantId).OnDelete(DeleteBehavior.Restrict);
                entity.Property(t => t.ReceiptImageUrl).HasMaxLength(2048);
                entity.Property(t => t.ReceiptImagePublicId).HasMaxLength(512);
                entity.Property(t => t.Provider).HasConversion<string>().HasMaxLength(32);
                entity.Property(t => t.IdempotencyKey).HasMaxLength(128);
                entity.Property(t => t.RequestFingerprint).HasMaxLength(64);
                entity.Property(t => t.ProviderIntentionId).HasMaxLength(128);
                entity.Property(t => t.ProviderOrderId).HasMaxLength(64);
                entity.Property(t => t.ProviderClientSecret).HasMaxLength(2048);
                entity.Property(t => t.ProviderFailureCode).HasMaxLength(64);
                entity.Property(t => t.ProviderRefundedAmount).HasColumnType("decimal(18,2)").IsRequired();
                entity.HasIndex(t => new { t.TenantId, t.StudentId, t.Type, t.PaymentContextSessionId })
                    .IsUnique()
                    .HasFilter("[Status] IN (0, 4, 5)");
                entity.HasIndex(t => new { t.TenantId, t.StudentId, t.IdempotencyKey })
                    .IsUnique().HasFilter("[IdempotencyKey] IS NOT NULL");
                entity.HasIndex(t => new { t.Provider, t.ProviderOrderId });
            });

            builder.Entity<PaymentEvent>(entity =>
            {
                entity.Property(e => e.Provider).HasConversion<string>().HasMaxLength(32).IsRequired();
                entity.Property(e => e.ProviderEventId).HasMaxLength(128).IsRequired();
                entity.Property(e => e.EventType).HasMaxLength(64).IsRequired();
                entity.Property(e => e.ProviderOrderId).HasMaxLength(64);
                entity.Property(e => e.PayloadSha256).HasMaxLength(64);
                entity.HasOne<Transaction>().WithMany().HasForeignKey(e => e.TransactionId)
                    .OnDelete(DeleteBehavior.Restrict);
                entity.HasOne<Tenant>().WithMany().HasForeignKey(e => e.TenantId)
                    .OnDelete(DeleteBehavior.Restrict);
                entity.HasIndex(e => new { e.Provider, e.ProviderEventId }).IsUnique();
                entity.HasIndex(e => new { e.TenantId, e.TransactionId, e.CreatedAt });
            });

            builder.Entity<PaymobAdjustmentReview>(entity =>
            {
                entity.Property(x => x.ProviderEventId).HasMaxLength(128).IsRequired();
                entity.Property(x => x.Type).HasConversion<string>().HasMaxLength(16).IsRequired();
                entity.Property(x => x.Status).HasConversion<string>().HasMaxLength(16).IsRequired();
                entity.Property(x => x.Currency).HasMaxLength(8).IsRequired();
                entity.Property(x => x.ProviderAmount).HasColumnType("decimal(18,2)").IsRequired();
                entity.Property(x => x.StudentDebtAdjustmentAmount).HasColumnType("decimal(18,2)").IsRequired();
                entity.Property(x => x.CommissionReversalAmount).HasColumnType("decimal(18,2)").IsRequired();
                entity.Property(x => x.DecisionNote).HasMaxLength(300);
                entity.HasOne<Transaction>().WithMany().HasForeignKey(x => x.TransactionId)
                    .OnDelete(DeleteBehavior.Restrict);
                entity.HasOne<Tenant>().WithMany().HasForeignKey(x => x.TenantId)
                    .OnDelete(DeleteBehavior.Restrict);
                entity.HasIndex(x => x.ProviderEventId).IsUnique();
                entity.HasIndex(x => new { x.Status, x.CreatedAt, x.Id });
                entity.HasIndex(x => new { x.TenantId, x.TransactionId });
            });

            builder.Entity<PlatformCommission>(entity =>
            {
                entity.Property(x => x.Type).HasConversion<string>().HasMaxLength(32).IsRequired();
                entity.Property(x => x.Amount).HasColumnType("decimal(18,2)").IsRequired();
                entity.Property(x => x.SettlementReference).HasMaxLength(128);
                entity.HasOne<Tenant>().WithMany().HasForeignKey(x => x.TenantId).OnDelete(DeleteBehavior.Restrict);
                entity.HasOne<ApplicationUser>().WithMany().HasForeignKey(x => x.StudentId).OnDelete(DeleteBehavior.Restrict);
                entity.HasOne<Group>().WithMany().HasForeignKey(x => x.GroupId).OnDelete(DeleteBehavior.Restrict);
                entity.HasOne<Transaction>().WithMany().HasForeignKey(x => x.SourceTransactionId).OnDelete(DeleteBehavior.Restrict);
                entity.HasIndex(x => new
                    { x.TenantId, x.StudentId, x.SessionId, x.Type, x.SourceTransactionId })
                    .IsUnique().HasFilter("[SessionId] IS NOT NULL");
                entity.HasIndex(x => new { x.TenantId, x.StudentId, x.GroupId, x.SubscriptionYear, x.SubscriptionMonth, x.Type })
                    .IsUnique().HasFilter("[SubscriptionYear] IS NOT NULL AND [SubscriptionMonth] IS NOT NULL");
                entity.HasIndex(x => new { x.TenantId, x.CreatedAt, x.SettledAtUtc });
            });

            builder.Entity<PlatformCommissionSettings>(entity =>
            {
                entity.Property(x => x.PerSessionAmount).HasColumnType("decimal(18,2)").IsRequired();
                entity.Property(x => x.MonthlySubscriptionAmount).HasColumnType("decimal(18,2)").IsRequired();
                entity.HasKey(x => x.Id);
            });

            builder.Entity<TeacherPaymentSettings>(entity =>
            {
                entity.Property(s => s.InstaPayLink).HasMaxLength(2048).IsRequired();
                entity.Property(s => s.QrImageUrl).HasMaxLength(2048).IsRequired();
                entity.Property(s => s.QrImagePublicId).HasMaxLength(512).IsRequired();
                entity.HasOne<Tenant>().WithOne().HasForeignKey<TeacherPaymentSettings>(s => s.TenantId)
                    .OnDelete(DeleteBehavior.Restrict);
            });

            // 5.1 المجموعة: تنعقد في سنتر، واسمها فريد داخل المدرس الواحد
            builder.Entity<Group>(entity =>
            {
                entity.Property(g => g.Name).HasMaxLength(150).IsRequired();
                entity.Property(g => g.GradeLevel).HasMaxLength(50).IsRequired();
                entity.Ignore(g => g.SchoolGrade);
                entity.Property(g => g.EducationStage).HasConversion<string>().HasMaxLength(20).HasColumnType("nvarchar(20)");
                entity.Property(g => g.GradeNumber).HasColumnType("int");
                entity.ToTable(table => table.HasCheckConstraint(
                    "CK_Groups_SchoolGrade",
                    "([EducationStage] IS NULL AND [GradeNumber] IS NULL) OR " +
                    "([EducationStage] IS NOT NULL AND [GradeNumber] IS NOT NULL AND ((" +
                    "[EducationStage] = 'Primary' AND [GradeNumber] BETWEEN 1 AND 6) OR " +
                    "([EducationStage] IN ('Preparatory', 'Secondary') AND [GradeNumber] BETWEEN 1 AND 3)))"));
                entity.Property(g => g.Room).HasMaxLength(50);
                entity.Property(g => g.PerSessionPrice).HasPrecision(18, 2);
                entity.Property(g => g.MonthlyPrice).HasPrecision(18, 2);
                entity.Property(g => g.WhatsAppGroupLink).HasMaxLength(500);

                entity.HasOne<Center>()
                    .WithMany()
                    .HasForeignKey(g => g.CenterId)
                    .OnDelete(DeleteBehavior.Restrict);

                entity.HasIndex(g => new { g.TenantId, g.Name }).IsUnique();
                entity.HasIndex(g => g.CenterId);
            });

            // 5.2 قالب الجدول الأسبوعي: الحصة الواحدة (يوم وبداية) لا تتكرر داخل المجموعة
            builder.Entity<GroupScheduleSlot>(entity =>
            {
                entity.Property(s => s.Day).HasConversion<string>().HasMaxLength(16);

                entity.HasOne(s => s.Group)
                    .WithMany(g => g.Slots)
                    .HasForeignKey(s => s.GroupId)
                    .OnDelete(DeleteBehavior.Cascade);

                entity.HasOne<Tenant>()
                    .WithMany()
                    .HasForeignKey(s => s.TenantId)
                    .OnDelete(DeleteBehavior.Restrict);

                entity.HasIndex(s => new { s.GroupId, s.Day, s.StartTime }).IsUnique();
                entity.HasIndex(s => s.TenantId);
            });

            // 5.3 الحصة الفعلية: مرتبطة بحصة القالب (Restrict لتفادي تعارض مسارات الحذف)،
            // ولا تتكرر لنفس المجموعة في نفس اللحظة (يضمن أن التوليد المتكرر آمن)
            builder.Entity<Session>(entity =>
            {
                entity.HasOne<GroupScheduleSlot>()
                    .WithMany()
                    .HasForeignKey(s => s.SlotId)
                    .OnDelete(DeleteBehavior.Restrict);

                entity.HasIndex(s => new { s.GroupId, s.StartTime }).IsUnique();
                entity.HasIndex(s => new { s.TenantId, s.StartTime });

                // الحصص التي لم يُحسب غيابها بعد (الـ Job يقرأ منها فقط، فالفهرس يبقى صغيراً)
                entity.HasIndex(s => new { s.TenantId, s.EndTime }).HasFilter("[AbsencesProcessedAt] IS NULL");
            });

            // 5.3.0 ملفات الحصة (سبورة، شرح، واجب...): تُحذف سجلاتها مع حصتها. المنفّذ بلا Foreign Key (سجل تاريخي)
            builder.Entity<SessionAttachment>(entity =>
            {
                entity.Property(a => a.Kind).HasConversion<string>().HasMaxLength(16);
                entity.Property(a => a.Url).HasMaxLength(1000).IsRequired();
                entity.Property(a => a.PublicId).HasMaxLength(300).IsRequired();
                entity.Property(a => a.FileName).HasMaxLength(200).IsRequired();
                entity.Property(a => a.ContentType).HasMaxLength(100).IsRequired();
                entity.Property(a => a.Caption).HasMaxLength(300);

                entity.HasOne(a => a.Session)
                    .WithMany()
                    .HasForeignKey(a => a.SessionId)
                    .OnDelete(DeleteBehavior.Cascade);

                entity.HasOne<Tenant>()
                    .WithMany()
                    .HasForeignKey(a => a.TenantId)
                    .OnDelete(DeleteBehavior.Restrict);

                entity.HasIndex(a => new { a.SessionId, a.CreatedAt });
                entity.HasIndex(a => new { a.TenantId, a.CreatedAt });
            });

            // 5.3.1 الإشعارات: للمستلم عبر كل مدرسيه (غير معزولة بالـ Tenant عمداً)
            builder.Entity<Notification>(entity =>
            {
                entity.Property(n => n.Type).HasConversion<string>().HasMaxLength(32);
                entity.Property(n => n.Message).HasMaxLength(300).IsRequired();

                entity.HasOne<ApplicationUser>()
                    .WithMany()
                    .HasForeignKey(n => n.RecipientUserId)
                    .OnDelete(DeleteBehavior.Cascade);

                entity.HasOne<Tenant>()
                    .WithMany()
                    .HasForeignKey(n => n.TenantId)
                    .OnDelete(DeleteBehavior.Restrict);

                entity.HasIndex(n => new { n.RecipientUserId, n.IsRead, n.CreatedAt });
                entity.HasIndex(n => n.PushSentAt);
            });

            builder.Entity<PushDeviceToken>(entity =>
            {
                entity.ToTable("PushDeviceTokens");
                entity.HasKey(x => x.Id);
                entity.Property(x => x.Token).HasMaxLength(4096).IsRequired();
                entity.Property(x => x.Platform).HasMaxLength(16).IsRequired();
                entity.Property(x => x.TokenHash).HasMaxLength(64).IsRequired();
                entity.HasIndex(x => x.TokenHash).IsUnique();
                entity.HasOne<ApplicationUser>()
                    .WithMany()
                    .HasForeignKey(x => x.UserId)
                    .OnDelete(DeleteBehavior.Cascade);
            });

            // 5.3.2 سجل التدقيق: بلا Foreign Keys على المستخدمين عمداً (سجل تاريخي لا يتأثر بحذف حساب)
            builder.Entity<AuditLog>(entity =>
            {
                entity.Property(a => a.Action).HasConversion<string>().HasMaxLength(40);
                entity.Property(a => a.Reason).HasMaxLength(500);

                entity.HasOne<Tenant>()
                    .WithMany()
                    .HasForeignKey(a => a.TenantId)
                    .OnDelete(DeleteBehavior.Restrict);

                entity.HasIndex(a => new { a.TenantId, a.CreatedAt });
                entity.HasIndex(a => new { a.TenantId, a.TargetUserId });
            });

            // 5.3.3 طلبات انضمام المدرسين: غير تابعة لمساحة، والمراجِع والحساب المُنشأ بلا Foreign Keys (سجل تاريخي)
            builder.Entity<TeacherAccessRequest>(entity =>
            {
                entity.Property(r => r.FullName).HasMaxLength(100).IsRequired();
                entity.Property(r => r.Email).HasMaxLength(256).IsRequired();
                entity.Property(r => r.Subject).HasMaxLength(100).IsRequired();
                entity.Property(r => r.Note).HasMaxLength(300);
                entity.Property(r => r.TimeZoneId).HasMaxLength(64).IsRequired();
                entity.Property(r => r.TokenHash).HasMaxLength(64).IsRequired();
                entity.Property(r => r.Status).HasConversion<string>().HasMaxLength(16);
                entity.Property(r => r.DecisionNote).HasMaxLength(300);

                // البحث بالسر (QR) وطلب معلّق واحد فقط لكل إيميل
                entity.HasIndex(r => r.TokenHash).IsUnique();
                entity.HasIndex(r => r.Email).IsUnique().HasFilter("[Status] = 'Pending'");

                // سقف الإدخال الدوري وقائمة مدير النظام
                entity.HasIndex(r => new { r.ReviewedByUserId, r.ReviewedAtUtc });
                entity.HasIndex(r => new { r.Status, r.CreatedAt });
            });

            // 5.4 تسجيل الطالب في مجموعة: تسجيل نشط واحد فقط للطالب عند كل مدرس
            builder.Entity<GroupEnrollment>(entity =>
            {
                entity.Property(e => e.Status).HasConversion<string>().HasMaxLength(16);

                entity.HasOne(e => e.Group).WithMany().HasForeignKey(e => e.GroupId).OnDelete(DeleteBehavior.Restrict);
                entity.HasOne(e => e.Student).WithMany().HasForeignKey(e => e.StudentId).OnDelete(DeleteBehavior.Restrict);
                entity.HasOne<Tenant>().WithMany().HasForeignKey(e => e.TenantId).OnDelete(DeleteBehavior.Restrict);
                entity.HasOne<ApplicationUser>().WithMany().HasForeignKey(e => e.ApprovedByUserId).OnDelete(DeleteBehavior.Restrict);

                entity.HasIndex(e => new { e.TenantId, e.StudentId }).IsUnique().HasFilter("[Status] = 'Active'");
                entity.HasIndex(e => new { e.GroupId, e.Status });
                entity.HasIndex(e => e.StudentId);
            });

            // 5.5 طلب انضمام أو نقل: طلب معلّق واحد فقط للطالب عند كل مدرس
            builder.Entity<EnrollmentRequest>(entity =>
            {
                entity.Property(r => r.Type).HasConversion<string>().HasMaxLength(16);
                entity.Property(r => r.Status).HasConversion<string>().HasMaxLength(16);
                entity.Property(r => r.DecisionNote).HasMaxLength(300);

                entity.HasOne(r => r.Group).WithMany().HasForeignKey(r => r.GroupId).OnDelete(DeleteBehavior.Restrict);
                entity.HasOne(r => r.Student).WithMany().HasForeignKey(r => r.StudentId).OnDelete(DeleteBehavior.Restrict);
                entity.HasOne<Tenant>().WithMany().HasForeignKey(r => r.TenantId).OnDelete(DeleteBehavior.Restrict);
                entity.HasOne<ApplicationUser>().WithMany().HasForeignKey(r => r.DecidedByUserId).OnDelete(DeleteBehavior.Restrict);

                entity.HasIndex(r => new { r.TenantId, r.StudentId }).IsUnique().HasFilter("[Status] = 'Pending'");
                entity.HasIndex(r => new { r.TenantId, r.Status });
                entity.HasIndex(r => r.StudentId);
            });

            // 5.6 طلب مساعد لتعيين/إزالة طالب مسؤول: طلب معلّق واحد لكل (مجموعة، طالب). المنفّذ والمقرِّر بلا Foreign Key
            builder.Entity<GroupAdminRequest>(entity =>
            {
                entity.Property(r => r.Type).HasConversion<string>().HasMaxLength(16);
                entity.Property(r => r.Status).HasConversion<string>().HasMaxLength(16);
                entity.Property(r => r.DecisionNote).HasMaxLength(300);

                entity.HasOne(r => r.Group).WithMany().HasForeignKey(r => r.GroupId).OnDelete(DeleteBehavior.Restrict);
                entity.HasOne(r => r.Student).WithMany().HasForeignKey(r => r.StudentId).OnDelete(DeleteBehavior.Restrict);
                entity.HasOne<Tenant>().WithMany().HasForeignKey(r => r.TenantId).OnDelete(DeleteBehavior.Restrict);

                entity.HasIndex(r => new { r.TenantId, r.GroupId, r.StudentId }).IsUnique().HasFilter("[Status] = 'Pending'");
                entity.HasIndex(r => new { r.TenantId, r.Status, r.CreatedAt });
            });

            // 7. علاقة المجموعة بالحصص (One-to-Many)
            builder.Entity<Group>()
                .HasMany(g => g.Sessions)
                .WithOne(s => s.Group)
                .HasForeignKey(s => s.GroupId)
                .OnDelete(DeleteBehavior.Cascade);

            // 8. علاقة الحصة مع سجلات الحضور (One-to-Many)
            builder.Entity<Session>()
                .HasMany(s => s.Attendances)
                .WithOne(a => a.Session)
                .HasForeignKey(a => a.SessionId)
                .OnDelete(DeleteBehavior.Restrict); // Restrict لمنع تعارضات الحذف في SQL Server

            // 9. علاقة الطالب مع سجلات حضوره (One-to-Many)
            builder.Entity<ApplicationUser>()
                .HasMany(u => u.Attendances)
                .WithOne(a => a.Student)
                .HasForeignKey(a => a.StudentId)
                .OnDelete(DeleteBehavior.Restrict);

            builder.Entity<AttendanceRecord>(entity =>
            {
                // الطالب يُسجَّل في الحصة الواحدة مرة واحدة فقط
                entity.HasIndex(a => new { a.SessionId, a.StudentId }).IsUnique();

                // الحصة الأصلية التي يعوّضها هذا الحضور
                entity.HasOne<Session>()
                    .WithMany()
                    .HasForeignKey(a => a.CompensatesSessionId)
                    .OnDelete(DeleteBehavior.Restrict);

                // من سجّل الحضور (للتوثيق والمساءلة)
                entity.HasOne<ApplicationUser>()
                    .WithMany()
                    .HasForeignKey(a => a.RecordedByUserId)
                    .OnDelete(DeleteBehavior.Restrict);
            });

            // 10. علاقة المعاملات المالية بالطالب (One-to-Many)
            builder.Entity<Transaction>()
                .HasOne(t => t.Student)
                .WithMany(u => u.Transactions)
                .HasForeignKey(t => t.StudentId)
                .OnDelete(DeleteBehavior.Restrict);

            // 11. علاقة المعاملات المالية بالمساعد الذي استلم الأموال (One-to-Many)
            builder.Entity<Transaction>()
                .HasOne<ApplicationUser>()
                .WithMany() // بدون Navigation Property عكسية لمنع تضخم الكلاس
                .HasForeignKey(t => t.ProcessedByAdminId)
                .OnDelete(DeleteBehavior.Restrict);

            // ضبط نوع البيانات للأموال لتكون دقيقة ولا تسبب مشاكل (Precision and Scale)
            builder.Entity<Transaction>()
                .Property(t => t.Amount)
                .HasColumnType("decimal(18,2)");

            builder.Entity<Transaction>().Property(t => t.ReceiptImageUrl).IsRequired(false);

            builder.Entity<Transaction>().HasIndex(t => new { t.TenantId, t.StudentId, t.CreatedAt });

            builder.Entity<Transaction>()
                .HasOne<Session>()
                .WithMany() // المعاملة مرتبطة بجلسة، ولكن الجلسة لا تحتاج لقائمة بجميع معاملاتها
                .HasForeignKey(t => t.RelatedSessionId)
                .OnDelete(DeleteBehavior.SetNull); // إذا حذفت الجلسة، يبقى السجل المالي

            builder.Entity<FinancialObligation>(entity =>
            {
                entity.Ignore(x => x.OutstandingAmount);
                entity.Ignore(x => x.IsSettled);
                entity.Property(x => x.GroupName).HasMaxLength(150).IsRequired();
                entity.Property(x => x.SessionStartUtc).HasColumnType("datetime2");
                entity.Property(x => x.Amount).HasPrecision(18, 2);
                entity.Property(x => x.PaidAmount).HasPrecision(18, 2);
                entity.HasIndex(x => new { x.TenantId, x.StudentId, x.SessionId }).IsUnique();
                entity.HasIndex(x => new { x.TenantId, x.StudentId, x.CreatedAt });
                entity.HasOne<Tenant>().WithMany().HasForeignKey(x => x.TenantId).OnDelete(DeleteBehavior.Restrict);
            });

            builder.Entity<FinancialPaymentAllocation>(entity =>
            {
                entity.Property(x => x.Amount).HasPrecision(18, 2);
                entity.HasOne<Tenant>().WithMany().HasForeignKey(x => x.TenantId).OnDelete(DeleteBehavior.Restrict);
                entity.HasOne<Transaction>().WithMany().HasForeignKey(x => x.TransactionId).OnDelete(DeleteBehavior.Restrict);
                entity.HasOne<FinancialObligation>().WithMany().HasForeignKey(x => x.FinancialObligationId).OnDelete(DeleteBehavior.Restrict);
                entity.HasOne<Group>().WithMany().HasForeignKey(x => x.GroupId).OnDelete(DeleteBehavior.Restrict);
                entity.HasIndex(x => new { x.TransactionId, x.GroupId });
                entity.HasIndex(x => new { x.FinancialObligationId, x.TransactionId }).IsUnique();
                entity.HasIndex(x => new { x.TenantId, x.GroupId, x.CreatedAt });
            });

            builder.Entity<MonthlySubscription>(entity =>
            {
                entity.Property(x => x.Amount).HasPrecision(18, 2);
                entity.HasIndex(x => new { x.TenantId, x.StudentId, x.GroupId, x.Year, x.Month }).IsUnique();
                entity.HasIndex(x => x.PaymentTransactionId).IsUnique();
                entity.HasOne<Transaction>().WithMany().HasForeignKey(x => x.PaymentTransactionId).OnDelete(DeleteBehavior.Restrict);
                entity.HasOne<Tenant>().WithMany().HasForeignKey(x => x.TenantId).OnDelete(DeleteBehavior.Restrict);
            });

            // فلتر عزل السناتر على كل كيان يطبّق ITenantOwned (تلقائي، فلا يُنسى كيان جديد)
            ApplyTenantQueryFilters(builder);
            ApplyCenterScopeFilters(builder);

            // آخر خطوة: تطبيق قاعدة UTC على كل خصائص DateTime في كل الكيانات
            ApplyUtcDateTimeConverters(builder);
        }

        private static readonly MethodInfo SetTenantFilterMethod = typeof(AppDbContext)
            .GetMethod(nameof(SetTenantFilter), BindingFlags.Instance | BindingFlags.NonPublic)!;

        private void ApplyTenantQueryFilters(ModelBuilder builder)
        {
            var tenantOwnedTypes = builder.Model.GetEntityTypes()
                .Select(entityType => entityType.ClrType)
                .Where(clrType => typeof(ITenantOwned).IsAssignableFrom(clrType))
                .ToList();

            foreach (var clrType in tenantOwnedTypes)
            {
                SetTenantFilterMethod.MakeGenericMethod(clrType).Invoke(this, new object[] { builder });
            }
        }

        private void SetTenantFilter<TEntity>(ModelBuilder builder) where TEntity : class
        {
            builder.Entity<TEntity>()
                .HasQueryFilter(e => EF.Property<Guid>(e, nameof(ITenantOwned.TenantId)) == CurrentTenantId);
        }

        private void ApplyCenterScopeFilters(ModelBuilder builder)
        {
            builder.Entity<Group>().HasQueryFilter(x => x.TenantId == CurrentTenantId
                && (!IsAssistant || AllowedCenterIds.Contains(x.CenterId)));
            builder.Entity<GroupScheduleSlot>().HasQueryFilter(x => x.TenantId == CurrentTenantId
                && (!IsAssistant || AllowedCenterIds.Contains(x.Group.CenterId)));
            builder.Entity<GroupEnrollment>().HasQueryFilter(x => x.TenantId == CurrentTenantId
                && (!IsAssistant || AllowedCenterIds.Contains(x.Group.CenterId)));
            builder.Entity<EnrollmentRequest>().HasQueryFilter(x => x.TenantId == CurrentTenantId
                && (!IsAssistant || AllowedCenterIds.Contains(x.Group.CenterId)));
            builder.Entity<GroupAdminRequest>().HasQueryFilter(x => x.TenantId == CurrentTenantId
                && (!IsAssistant || AllowedCenterIds.Contains(x.Group.CenterId)));
            builder.Entity<Session>().HasQueryFilter(x => x.TenantId == CurrentTenantId
                && (!IsAssistant || AllowedCenterIds.Contains(x.Group.CenterId)));
            builder.Entity<AttendanceRecord>().HasQueryFilter(x => x.TenantId == CurrentTenantId
                && (!IsAssistant || AllowedCenterIds.Contains(x.Session.Group.CenterId)));
            builder.Entity<FinancialObligation>().HasQueryFilter(x => x.TenantId == CurrentTenantId
                && (!IsAssistant || AllowedCenterIds.Contains(Groups
                .Where(group => group.Id == x.GroupId).Select(group => group.CenterId).FirstOrDefault())));
            builder.Entity<MonthlySubscription>().HasQueryFilter(x => x.TenantId == CurrentTenantId
                && (!IsAssistant || AllowedCenterIds.Contains(Groups
                    .Where(group => group.Id == x.GroupId).Select(group => group.CenterId).FirstOrDefault())));
        }

        // شبكة أمان للكتابة: لو في سنتر محدد، يُمنع حفظ أي كيان تابع لسنتر آخر
        // (بدون سنتر محدد، مثل الـ Seeder، لا يتدخل لأن الكود هو من يحدد TenantId صراحةً)
        public override int SaveChanges(bool acceptAllChangesOnSuccess)
        {
            EnsureTenantIsolation();
            EnsurePaymentEventsAreAppendOnly();
            return base.SaveChanges(acceptAllChangesOnSuccess);
        }

        public override Task<int> SaveChangesAsync(bool acceptAllChangesOnSuccess, CancellationToken cancellationToken = default)
        {
            EnsureTenantIsolation();
            EnsurePaymentEventsAreAppendOnly();
            return base.SaveChangesAsync(acceptAllChangesOnSuccess, cancellationToken);
        }

        private void EnsurePaymentEventsAreAppendOnly()
        {
            var changedEvent = ChangeTracker.Entries<PaymentEvent>()
                .FirstOrDefault(entry => entry.State is EntityState.Modified or EntityState.Deleted);
            if (changedEvent is not null)
                throw new InvalidOperationException("Payment events are append-only and cannot be changed or deleted.");
        }

        private void EnsureTenantIsolation()
        {
            var currentTenantId = CurrentTenantId;
            if (currentTenantId == Guid.Empty)
            {
                return;
            }

            var crossTenantEntry = ChangeTracker.Entries<ITenantOwned>()
                .FirstOrDefault(entry =>
                    entry.State is EntityState.Added or EntityState.Modified or EntityState.Deleted
                    && entry.Entity.TenantId != currentTenantId);

            if (crossTenantEntry is not null)
            {
                throw new InvalidOperationException(
                    $"Cross-tenant write blocked for {crossTenantEntry.Entity.GetType().Name}.");
            }
        }

        private static void ApplyUtcDateTimeConverters(ModelBuilder builder)
        {
            foreach (var entityType in builder.Model.GetEntityTypes())
            {
                foreach (var property in entityType.GetProperties())
                {
                    if (property.ClrType == typeof(DateTime))
                    {
                        property.SetValueConverter(UtcConverter);
                    }
                    else if (property.ClrType == typeof(DateTime?))
                    {
                        property.SetValueConverter(NullableUtcConverter);
                    }
                }
            }
        }
    }
}
