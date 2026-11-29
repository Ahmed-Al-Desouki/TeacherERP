using TeacherERP.Application.Common;
using TeacherERP.Application.Features.Administration.ListCenterTeachers;
using TeacherERP.Application.Features.Administration.ListCenters;
using TeacherERP.Application.Features.Administration.ListTeachers;

namespace TeacherERP.Application.Interfaces;

public interface IAdministrationRepository
{
    Task<PagedResult<AdminTeacherListItem>> GetTeachersAsync(
        string? term,
        PageRequest page,
        CancellationToken cancellationToken);

    Task<PagedResult<AdminCenterListItem>> GetCentersAsync(
        string? term,
        PageRequest page,
        CancellationToken cancellationToken);

    Task<IReadOnlyList<AdminCenterTeacherItem>?> GetCenterTeachersAsync(
        Guid centerId,
        CancellationToken cancellationToken);
}
