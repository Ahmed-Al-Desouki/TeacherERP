// موجود (تعديل) — TeacherERP.API/Controllers/NotificationsController.cs
using MediatR;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using System.Security.Claims;
using TeacherERP.Application.Interfaces;
using TeacherERP.Application.Common;
using TeacherERP.Application.Features.Notifications.GetMyNotifications;
using TeacherERP.Application.Features.Notifications.GetWhatsAppShare;
using TeacherERP.Application.Features.Notifications.MarkAllNotificationsRead;
using TeacherERP.Application.Features.Notifications.MarkNotificationRead;

namespace TeacherERP.API.Controllers
{
    // إشعاراتي (عبر كل مدرسيّ، بدون تحديد مدرس)
    [Authorize]
    public class NotificationsController : BaseApiController
    {
        private readonly IMediator _mediator;
        private readonly IPushDeviceTokenRepository _pushDeviceTokens;

        public NotificationsController(IMediator mediator, IPushDeviceTokenRepository pushDeviceTokens)
        {
            _mediator = mediator;
            _pushDeviceTokens = pushDeviceTokens;
        }

        [HttpPost("devices")]
        public async Task<IActionResult> RegisterDevice([FromBody] PushDeviceRegistrationRequest request, CancellationToken cancellationToken)
        {
            var userId = CurrentUserId();
            if (userId is null) return Unauthorized();
            if (string.IsNullOrWhiteSpace(request.Token) || request.Token.Length > 4096)
                return BadRequest(new { errorCode = "Notifications.InvalidDeviceToken", errorMessage = "A valid device token is required." });
            var platform = request.Platform?.Trim().ToLowerInvariant();
            if (platform is not ("android" or "ios"))
                return BadRequest(new { errorCode = "Notifications.UnsupportedPlatform", errorMessage = "The device platform is not supported." });

            await _pushDeviceTokens.RegisterAsync(userId.Value, request.Token, platform, cancellationToken);
            return Ok(new { registered = true });
        }

        [HttpDelete("devices")]
        public async Task<IActionResult> RemoveDevice([FromBody] PushDeviceRemovalRequest request, CancellationToken cancellationToken)
        {
            var userId = CurrentUserId();
            if (userId is null) return Unauthorized();
            if (string.IsNullOrWhiteSpace(request.Token) || request.Token.Length > 4096)
                return BadRequest(new { errorCode = "Notifications.InvalidDeviceToken", errorMessage = "A valid device token is required." });

            await _pushDeviceTokens.RemoveAsync(userId.Value, request.Token, cancellationToken);
            return Ok(new { removed = true });
        }

        private Guid? CurrentUserId()
        {
            var value = User.FindFirstValue(ClaimTypes.NameIdentifier);
            return Guid.TryParse(value, out var id) ? id : null;
        }

        // ?unreadOnly=true&page=1&pageSize=20
        [HttpGet]
        public async Task<IActionResult> GetMine(
            [FromQuery] bool unreadOnly,
            [FromQuery] int page = 1,
            [FromQuery] int pageSize = PageRequest.DefaultPageSize,
            CancellationToken cancellationToken = default)
        {
            var result = await _mediator.Send(new GetMyNotificationsQuery(unreadOnly, page, pageSize), cancellationToken);
            return ToResponse(result);
        }

        // يُرجع الرسالة الجاهزة ورابط المجموعة لإشعار مملوك للمستخدم الحالي
        [HttpGet("{id:guid}/whatsapp-share")]
        public async Task<IActionResult> GetWhatsAppShare(Guid id, CancellationToken cancellationToken)
        {
            var result = await _mediator.Send(new GetNotificationWhatsAppShareQuery(id), cancellationToken);
            return ToResponse(result);
        }

        [HttpPost("{id:guid}/read")]
        public async Task<IActionResult> MarkRead(Guid id, CancellationToken cancellationToken)
        {
            var result = await _mediator.Send(new MarkNotificationReadCommand(id), cancellationToken);
            return ToResponse(result, new { Message = "Marked as read." });
        }

        [HttpPost("read-all")]
        public async Task<IActionResult> MarkAllRead(CancellationToken cancellationToken)
        {
            var result = await _mediator.Send(new MarkAllNotificationsReadCommand(), cancellationToken);
            return ToResponse(result, new { Message = "All notifications were marked as read." });
        }
    }

    public sealed record PushDeviceRegistrationRequest(string Token, string? Platform);
    public sealed record PushDeviceRemovalRequest(string Token);
}
