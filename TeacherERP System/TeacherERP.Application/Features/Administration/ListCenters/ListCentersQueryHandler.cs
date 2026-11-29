using MediatR;
using TeacherERP.Application.Common;
using TeacherERP.Application.Interfaces;
using TeacherERP.Domain.Shared;

namespace TeacherERP.Application.Features.Administration.ListCenters;

public sealed class ListCentersQueryHandler(IAdministrationRepository repository)
    : IRequestHandler<ListCentersQuery, Result<PagedResult<AdminCenterListItem>>>
{
    public async Task<Result<PagedResult<AdminCenterListItem>>> Handle(
        ListCentersQuery request,
        CancellationToken cancellationToken)
    {
        var result = await repository.GetCentersAsync(
            request.Term?.Trim(), PageRequest.From(request), cancellationToken);
        return Result<PagedResult<AdminCenterListItem>>.Success(result);
    }
}
