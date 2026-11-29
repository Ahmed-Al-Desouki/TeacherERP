using MediatR;
using TeacherERP.Application.Common;
using TeacherERP.Application.Interfaces;
using TeacherERP.Domain.Shared;

namespace TeacherERP.Application.Features.Administration.ListTeachers;

public sealed class ListTeachersQueryHandler(IAdministrationRepository repository)
    : IRequestHandler<ListTeachersQuery, Result<PagedResult<AdminTeacherListItem>>>
{
    public async Task<Result<PagedResult<AdminTeacherListItem>>> Handle(
        ListTeachersQuery request,
        CancellationToken cancellationToken)
    {
        var result = await repository.GetTeachersAsync(
            request.Term?.Trim(), PageRequest.From(request), cancellationToken);
        return Result<PagedResult<AdminTeacherListItem>>.Success(result);
    }
}
