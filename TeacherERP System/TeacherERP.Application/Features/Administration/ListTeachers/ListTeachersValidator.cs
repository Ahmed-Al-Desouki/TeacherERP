using FluentValidation;
using TeacherERP.Application.Common;

namespace TeacherERP.Application.Features.Administration.ListTeachers;

public sealed class ListTeachersValidator : AbstractValidator<ListTeachersQuery>
{
    public ListTeachersValidator()
    {
        Include(new PagedRequestRules<ListTeachersQuery>());
        RuleFor(x => x.Term).MaximumLength(100);
    }
}
