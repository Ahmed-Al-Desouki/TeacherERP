using MediatR;
using TeacherERP.Application.Features.Tenants;
using TeacherERP.Application.Interfaces;
using TeacherERP.Domain.Entities;
using TeacherERP.Domain.Shared;

namespace TeacherERP.Application.Features.Team.SetAssistantCenters
{
    public sealed class SetAssistantCentersCommandHandler : IRequestHandler<SetAssistantCentersCommand, Result<bool>>
    {
        private readonly ICurrentTenantAccessor _currentTenant;
        private readonly ICurrentUserService _currentUser;
        private readonly ITeamRepository _teamRepository;
        private readonly ICenterRepository _centerRepository;
        private readonly IAuditRepository _auditRepository;
        private readonly IUnitOfWork _unitOfWork;

        public SetAssistantCentersCommandHandler(ICurrentTenantAccessor currentTenant, ICurrentUserService currentUser,
            ITeamRepository teamRepository, ICenterRepository centerRepository,
            IAuditRepository auditRepository, IUnitOfWork unitOfWork)
        {
            _currentTenant = currentTenant;
            _currentUser = currentUser;
            _teamRepository = teamRepository;
            _centerRepository = centerRepository;
            _auditRepository = auditRepository;
            _unitOfWork = unitOfWork;
        }

        public async Task<Result<bool>> Handle(SetAssistantCentersCommand request, CancellationToken cancellationToken)
        {
            if (_currentTenant.Current is not { } tenant)
                return Result<bool>.Failure(TenantErrors.Required);
            if (_currentUser.UserId is not { } actorId)
                return Result<bool>.Failure(new Error("Auth.Unauthorized", "You must be logged in."));

            var assistant = await _teamRepository.GetTrackedAssistantAsync(request.AssistantUserId, cancellationToken);
            if (assistant is null)
                return Result<bool>.Failure(TeamErrors.NotFound);

            foreach (var centerId in request.CenterIds.Distinct())
            {
                if (!await _centerRepository.IsActiveTeacherAtAsync(centerId, tenant.TenantId, cancellationToken))
                    return Result<bool>.Failure(TenantErrors.Forbidden);
            }

            var previous = await _teamRepository.GetAssistantCenterIdsAsync(assistant.UserId, cancellationToken);
            var requested = request.CenterIds.Distinct().OrderBy(id => id).ToArray();
            if (previous.OrderBy(id => id).SequenceEqual(requested))
                return Result<bool>.Success(true);

            _teamRepository.ReplaceAssistantCenterIds(tenant.TenantId, assistant.UserId, actorId, requested);
            _auditRepository.Add(AuditLog.Create(tenant.TenantId, actorId,
                AuditAction.AssistantCenterScopeUpdated, assistant.UserId,
                $"Assistant center scope updated: {previous.Count} previous grants, {requested.Length} current grants."));
            await _unitOfWork.SaveChangesAsync(cancellationToken);
            return Result<bool>.Success(true);
        }
    }
}
