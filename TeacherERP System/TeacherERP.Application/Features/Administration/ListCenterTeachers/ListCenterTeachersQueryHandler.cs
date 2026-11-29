using MediatR;
using TeacherERP.Application.Interfaces;
using TeacherERP.Domain.Shared;

namespace TeacherERP.Application.Features.Administration.ListCenterTeachers;

public sealed class ListCenterTeachersQueryHandler(IAdministrationRepository repository)
    : IRequestHandler<ListCenterTeachersQuery, Result<IReadOnlyList<AdminCenterTeacherItem>>>
{
    public async Task<Result<IReadOnlyList<AdminCenterTeacherItem>>> Handle(
        ListCenterTeachersQuery request,
        CancellationToken cancellationToken)
    {
        var result = await repository.GetCenterTeachersAsync(request.CenterId, cancellationToken);
        if (result is null)
        {
            return Result<IReadOnlyList<AdminCenterTeacherItem>>.Failure(
                AdministrationErrors.CenterNotFound);
        }
        return Result<IReadOnlyList<AdminCenterTeacherItem>>.Success(result);
    }
}
