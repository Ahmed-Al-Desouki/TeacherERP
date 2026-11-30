// موجود (تعديل) — TeacherERP.API/Controllers/AttendanceController.cs
using MediatR;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.RateLimiting;
using TeacherERP.API.Extensions;
using TeacherERP.API.Security;
using TeacherERP.Application.Common;
using TeacherERP.Application.Features.Attendance.AdminScan;
using TeacherERP.Application.Features.Attendance.ApproveCompensation;
using TeacherERP.Application.Features.Attendance.GetAttendanceSettings;
using TeacherERP.Application.Features.Attendance.GetDisplayCode;
using TeacherERP.Application.Features.Attendance.GetPendingCompensations;
using TeacherERP.Application.Features.Attendance.GetSessionAttendance;
using TeacherERP.Application.Features.Attendance.ManualAttendance;
using TeacherERP.Application.Features.Attendance.RegenerateStaticCode;
using TeacherERP.Application.Features.Attendance.RejectCompensation;
using TeacherERP.Application.Features.Attendance.ScanAttendance;
using TeacherERP.Application.Features.Attendance.UpdateAttendanceSettings;

namespace TeacherERP.API.Controllers
{
    // الحضور: مسح الطالب (بدون تحديد مدرس، فالمدرس داخل الكود) وأعمال الموظفين (تحتاج تحديد المدرس)
    [Authorize]
    public class AttendanceController : BaseApiController
    {
        private readonly IMediator _mediator;

        public AttendanceController(IMediator mediator)
        {
            _mediator = mediator;
        }

        // ---- جهة الطالب ----

        // مسح الكود بالموقع. يشترط اكتمال البروفايل
        [HttpPost("scan")]
        [Authorize(Policy = AuthPolicies.CompletedProfile)]
        [EnableRateLimiting(RateLimitPolicies.AttendanceScan)]
        public async Task<IActionResult> Scan([FromBody] ScanAttendanceCommand command, CancellationToken cancellationToken)
        {
            var result = await _mediator.Send(command, cancellationToken);
            return ToResponse(result);
        }

        // ---- جهة الموظفين ----

        // مسح كارت الطالب (للمدرس أو المساعد)
        [HttpPost("admin-scan/preview")]
        [Authorize(Policy = AuthPolicies.TenantStaff)]
        [EnableRateLimiting(RateLimitPolicies.AttendanceScan)]
        public async Task<IActionResult> PreviewAdminScan(
            [FromBody] AdminScanPreviewQuery query,
            CancellationToken cancellationToken)
        {
            var result = await _mediator.Send(query, cancellationToken);
            return ToResponse(result);
        }

        // تسجيل مسح الطالب بعد مراجعة البطاقة في التطبيق.
        [HttpPost("admin-scan")]
        [Authorize(Policy = AuthPolicies.TenantStaff)]
        [EnableRateLimiting(RateLimitPolicies.AttendanceScan)]
        public async Task<IActionResult> AdminScan([FromBody] AdminScanCommand command, CancellationToken cancellationToken)
        {
            var result = await _mediator.Send(command, cancellationToken);
            return ToResponse(result);
        }

        // إدخال يدوي لطالب من قائمتي: حصة جارية = تسجيل عادي، حصة انتهت (خلال 72 ساعة) = تصحيح بسبب إجباري
        [HttpPost("manual")]
        [Authorize(Policy = AuthPolicies.TenantStaff)]
        public async Task<IActionResult> ManualEntry([FromBody] ManualAttendanceCommand command, CancellationToken cancellationToken)
        {
            var result = await _mediator.Send(command, cancellationToken);
            return ToResponse(result);
        }

        // الكود المتغير الحالي لشاشة السنتر (يُجدَّد قبل ExpiresInSeconds)
        [HttpGet("display-code")]
        [Authorize(Policy = AuthPolicies.TenantStaff)]
        public async Task<IActionResult> GetDisplayCode(CancellationToken cancellationToken)
        {
            var result = await _mediator.Send(new GetDisplayCodeQuery(), cancellationToken);
            return ToResponse(result);
        }

        // ?page=1&pageSize=20 : سجلات حضور الحصة بترتيب وقت التسجيل
        [HttpGet("sessions/{sessionId:guid}")]
        [Authorize(Policy = AuthPolicies.TenantStaff)]
        public async Task<IActionResult> GetSessionAttendance(
            Guid sessionId,
            [FromQuery] int page = 1,
            [FromQuery] int pageSize = PageRequest.DefaultPageSize,
            CancellationToken cancellationToken = default)
        {
            var result = await _mediator.Send(new GetSessionAttendanceQuery(sessionId, page, pageSize), cancellationToken);
            return ToResponse(result);
        }

        // ?page=1&pageSize=20 : الأقدم أولاً
        [HttpGet("compensations/pending")]
        [Authorize(Policy = AuthPolicies.TenantStaff)]
        public async Task<IActionResult> GetPendingCompensations(
            [FromQuery] int page = 1,
            [FromQuery] int pageSize = PageRequest.DefaultPageSize,
            CancellationToken cancellationToken = default)
        {
            var result = await _mediator.Send(new GetPendingCompensationsQuery(page, pageSize), cancellationToken);
            return ToResponse(result);
        }

        [HttpPost("compensations/{id:guid}/approve")]
        [Authorize(Policy = AuthPolicies.TenantStaff)]
        public async Task<IActionResult> ApproveCompensation(Guid id, CancellationToken cancellationToken)
        {
            var result = await _mediator.Send(new ApproveCompensationCommand(id), cancellationToken);
            return ToResponse(result, new { Message = "The compensation was approved." });
        }

        [HttpPost("compensations/{id:guid}/reject")]
        [Authorize(Policy = AuthPolicies.TenantStaff)]
        public async Task<IActionResult> RejectCompensation(Guid id, CancellationToken cancellationToken)
        {
            var result = await _mediator.Send(new RejectCompensationCommand(id), cancellationToken);
            return ToResponse(result, new { Message = "The compensation was rejected." });
        }

        // ---- إعدادات الحضور (للمدرس فقط) ----

        [HttpGet("settings")]
        [Authorize(Policy = AuthPolicies.TenantOwner)]
        public async Task<IActionResult> GetSettings(CancellationToken cancellationToken)
        {
            var result = await _mediator.Send(new GetAttendanceSettingsQuery(), cancellationToken);
            return ToResponse(result);
        }

        [HttpPut("settings")]
        [Authorize(Policy = AuthPolicies.TenantOwner)]
        public async Task<IActionResult> UpdateSettings([FromBody] UpdateAttendanceSettingsCommand command, CancellationToken cancellationToken)
        {
            var result = await _mediator.Send(command, cancellationToken);
            return ToResponse(result);
        }

        // تغيير سر الحضور فيبطل الكود المطبوع والمتغير الحالي
        [HttpPost("settings/regenerate-static-code")]
        [Authorize(Policy = AuthPolicies.TenantOwner)]
        public async Task<IActionResult> RegenerateStaticCode(CancellationToken cancellationToken)
        {
            var result = await _mediator.Send(new RegenerateStaticCodeCommand(), cancellationToken);
            return ToResponse(result);
        }
    }
}
