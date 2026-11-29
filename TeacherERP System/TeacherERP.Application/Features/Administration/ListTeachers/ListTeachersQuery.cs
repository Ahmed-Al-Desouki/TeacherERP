using MediatR;
using TeacherERP.Application.Common;
using TeacherERP.Domain.Shared;

namespace TeacherERP.Application.Features.Administration.ListTeachers;

public sealed record ListTeachersQuery(
    string? Term = null,
    int Page = 1,
    int PageSize = PageRequest.DefaultPageSize) : IRequest<Result<PagedResult<AdminTeacherListItem>>>, IPagedRequest;

public sealed record AdminTeacherListItem(
    Guid UserId,
    Guid TenantId,
    string FullName,
    string Email,
    bool IsActivated,
    string TenantStatus,
    string? Subject);
