using FluentValidation;

namespace TeacherERP.Application.Features.Team.SetAssistantCenters
{
    public sealed class SetAssistantCentersValidator : AbstractValidator<SetAssistantCentersCommand>
    {
        public SetAssistantCentersValidator()
        {
            RuleFor(x => x.AssistantUserId).NotEmpty();
            RuleFor(x => x.CenterIds).NotNull().Must(ids => ids is not null && ids.Count == ids.Distinct().Count())
                .WithMessage("Center ids must be unique.");
            RuleForEach(x => x.CenterIds).NotEmpty();
        }
    }
}
