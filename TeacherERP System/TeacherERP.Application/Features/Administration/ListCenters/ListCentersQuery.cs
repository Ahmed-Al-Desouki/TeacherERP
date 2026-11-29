using MediatR;
using TeacherERP.Application.Common;
using TeacherERP.Domain.Shared;

namespace TeacherERP.Application.Features.Administration.ListCenters;

public sealed record ListCentersQuery(
    string? Term = null,
    int Page = 1,
    int PageSize = PageRequest.DefaultPageSize) : IRequest<Result<PagedResult<AdminCenterListItem>>>, IPagedRequest;

public sealed record AdminCenterListItem(
    Guid Id,
    string Name,
    Guid OwnerUserId,
    string OwnerName,
    string? Address,
    double? Latitude,
    double? Longitude,
    int GeofenceRadiusMeters,
    int ActiveTeacherCount);
