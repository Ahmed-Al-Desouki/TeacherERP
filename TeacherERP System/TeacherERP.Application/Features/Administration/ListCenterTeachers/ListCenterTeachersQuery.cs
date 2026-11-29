using MediatR;
using TeacherERP.Domain.Shared;

namespace TeacherERP.Application.Features.Administration.ListCenterTeachers;

public sealed record ListCenterTeachersQuery(Guid CenterId)
    : IRequest<Result<IReadOnlyList<AdminCenterTeacherItem>>>;

public sealed record AdminCenterTeacherItem(
    Guid UserId,
    Guid TenantId,
    string FullName,
    string Email,
    string Status,
    string Origin,
    bool IsActivated);
