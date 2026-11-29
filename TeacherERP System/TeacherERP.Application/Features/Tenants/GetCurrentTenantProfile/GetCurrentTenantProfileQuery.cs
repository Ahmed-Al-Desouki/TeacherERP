using MediatR;
using TeacherERP.Domain.Shared;

namespace TeacherERP.Application.Features.Tenants.GetCurrentTenantProfile;

public sealed record GetCurrentTenantProfileQuery
    : IRequest<Result<TenantProfileDto>>;

public sealed record TenantProfileDto(string Name, string? Subject);
