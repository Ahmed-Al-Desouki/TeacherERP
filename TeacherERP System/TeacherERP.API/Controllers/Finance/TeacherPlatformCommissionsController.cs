using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using TeacherERP.API.Security;
using TeacherERP.Application.Common;
using TeacherERP.Application.Interfaces;

namespace TeacherERP.API.Controllers;

[Authorize(Policy = AuthPolicies.TenantOwner)]
[Route("api/finance/platform-commissions")]
public sealed class TeacherPlatformCommissionsController : BaseApiController
{
    private readonly ICurrentTenantAccessor _tenant;
    private readonly IPlatformCommissionService _commissions;
    private readonly ICenterRepository _centers;

    public TeacherPlatformCommissionsController(ICurrentTenantAccessor tenant,
        IPlatformCommissionService commissions, ICenterRepository centers)
    {
        _tenant = tenant;
        _commissions = commissions;
        _centers = centers;
    }

    [HttpGet]
    public async Task<IActionResult> GetMonth([FromQuery] int year, [FromQuery] int month,
        [FromQuery] bool unsettledOnly = false, [FromQuery] int page = 1,
        [FromQuery] int pageSize = PageRequest.DefaultPageSize, [FromQuery] Guid? centerId = null,
        CancellationToken cancellationToken = default)
    {
        if (year is < 2000 or > 9999 || month is < 1 or > 12 || page < 1
            || pageSize is < 1 or > PageRequest.MaxPageSize)
            return ToErrorResponse("Finance.InvalidCommissionPeriod", "A valid month and page are required.");

        if (centerId.HasValue && !await _centers.IsActiveTeacherAtAsync(centerId.Value, _tenant.TenantId, cancellationToken))
            return ToErrorResponse("Tenant.Forbidden", "The selected center is not available in this teacher space.");

        var result = await _commissions.GetTeacherPageAsync(_tenant.TenantId, year, month,
            unsettledOnly, new PageRequest(page, pageSize), cancellationToken, centerId);
        return Ok(result);
    }

    [HttpGet("summary")]
    public async Task<IActionResult> GetSummary([FromQuery] int year, [FromQuery] int month,
        [FromQuery] Guid? centerId = null, CancellationToken cancellationToken = default)
    {
        if (year is < 2000 or > 9999 || month is < 1 or > 12)
            return ToErrorResponse("Finance.InvalidCommissionPeriod", "A valid month is required.");

        if (centerId.HasValue && !await _centers.IsActiveTeacherAtAsync(centerId.Value, _tenant.TenantId, cancellationToken))
            return ToErrorResponse("Tenant.Forbidden", "The selected center is not available in this teacher space.");

        var summary = (await _commissions.GetSummariesAsync(year, month, cancellationToken, _tenant.TenantId, centerId))
            .SingleOrDefault();
        if (summary is not null) return Ok(summary);
        return Ok(new
        {
            tenantId = _tenant.TenantId,
            year,
            month,
            entryCount = 0,
            totalAmount = 0m,
            settledCount = 0,
            settledAmount = 0m,
            outstandingCount = 0,
            outstandingAmount = 0m
        });
    }
}
