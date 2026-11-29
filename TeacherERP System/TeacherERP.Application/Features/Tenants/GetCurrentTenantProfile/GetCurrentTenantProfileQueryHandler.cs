using MediatR;
using TeacherERP.Application.Interfaces;
using TeacherERP.Domain.Shared;

namespace TeacherERP.Application.Features.Tenants.GetCurrentTenantProfile;

public sealed class GetCurrentTenantProfileQueryHandler(
    ICurrentTenantAccessor currentTenant,
    ITenantRepository tenantRepository)
    : IRequestHandler<GetCurrentTenantProfileQuery, Result<TenantProfileDto>>
{
    public async Task<Result<TenantProfileDto>> Handle(
        GetCurrentTenantProfileQuery request,
        CancellationToken cancellationToken)
    {
        if (currentTenant.Current is not { } current)
        {
            return Result<TenantProfileDto>.Failure(TenantErrors.Required);
        }

        var tenant = await tenantRepository.GetByIdAsync(
            current.TenantId,
            cancellationToken);
        if (tenant is null)
        {
            return Result<TenantProfileDto>.Failure(TenantErrors.Forbidden);
        }

        return Result<TenantProfileDto>.Success(
            new TenantProfileDto(tenant.Name, tenant.Subject));
    }
}
