using FluentValidation;
using TeacherERP.Application.Common;

namespace TeacherERP.Application.Features.Administration.ListCenters;

public sealed class ListCentersValidator : AbstractValidator<ListCentersQuery>
{
    public ListCentersValidator()
    {
        Include(new PagedRequestRules<ListCentersQuery>());
        RuleFor(x => x.Term).MaximumLength(100);
    }
}
