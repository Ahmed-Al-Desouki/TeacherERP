using MediatR;
using TeacherERP.Domain.Shared;

namespace TeacherERP.Application.Features.Team.SetAssistantCenters
{
    public sealed record SetAssistantCentersCommand(Guid AssistantUserId, IReadOnlyList<Guid> CenterIds) : IRequest<Result<bool>>;
}
