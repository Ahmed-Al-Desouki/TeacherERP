// جديد — TeacherERP.Application/GroupAdmins/GroupAccessService.cs
using TeacherERP.Application.Features.GroupAdmins;
using TeacherERP.Application.Features.Tenants;
using TeacherERP.Application.Interfaces;
using TeacherERP.Domain.Entities;
using TeacherERP.Domain.Shared;

namespace TeacherERP.Application.GroupAdmins
{
    public class GroupAccessService : IGroupAccessService
    {
        private readonly ICurrentUserService _currentUser;
        private readonly ICurrentTenantAccessor _currentTenant;
        private readonly IEnrollmentRepository _enrollmentRepository;
        private readonly IGroupRepository _groupRepository;

        public GroupAccessService(
            ICurrentUserService currentUser,
            ICurrentTenantAccessor currentTenant,
            IEnrollmentRepository enrollmentRepository,
            IGroupRepository groupRepository)
        {
            _currentUser = currentUser;
            _currentTenant = currentTenant;
            _enrollmentRepository = enrollmentRepository;
            _groupRepository = groupRepository;
        }

        public async Task<Result<GroupAccessLevel>> EnsureCanManageGroupAsync(Guid groupId, CancellationToken cancellationToken)
        {
            if (_currentTenant.Current is not { } tenant)
            {
                return Result<GroupAccessLevel>.Failure(TenantErrors.Required);
            }

            if (tenant.Role == TenantRole.Owner)
            {
                return Result<GroupAccessLevel>.Success(GroupAccessLevel.Staff);
            }

            // Query filter enforces the assistant's explicit center grants here.
            if (tenant.Role == TenantRole.Assistant)
            {
                var group = await _groupRepository.GetWithSlotsAsync(groupId, cancellationToken);
                return group is not null
                    ? Result<GroupAccessLevel>.Success(GroupAccessLevel.Staff)
                    : Result<GroupAccessLevel>.Failure(GroupAdminErrors.NotAllowed);
            }

            var adminGroup = await GetAdminGroupIdAsync(cancellationToken);

            return adminGroup.IsSuccess && adminGroup.Value == groupId
                ? Result<GroupAccessLevel>.Success(GroupAccessLevel.GroupAdmin)
                : Result<GroupAccessLevel>.Failure(GroupAdminErrors.NotAllowed);
        }

        public async Task<Result<Guid>> GetAdminGroupIdAsync(CancellationToken cancellationToken)
        {
            if (_currentUser.UserId is not { } userId)
            {
                return Result<Guid>.Failure(new Error("Auth.Unauthorized", "You must be logged in."));
            }

            if (_currentTenant.Current is not { } tenant)
            {
                return Result<Guid>.Failure(TenantErrors.Required);
            }

            // الطالب الموقوف (غياب) لا يمارس صلاحياته كمسؤول
            if (tenant.Role != TenantRole.Student || tenant.MemberStatus != MembershipStatus.Active)
            {
                return Result<Guid>.Failure(GroupAdminErrors.NotAllowed);
            }

            var enrollment = await _enrollmentRepository.GetActiveEnrollmentAsync(tenant.TenantId, userId, cancellationToken);

            return enrollment is { IsGroupAdmin: true }
                ? Result<Guid>.Success(enrollment.GroupId)
                : Result<Guid>.Failure(GroupAdminErrors.NotAllowed);
        }
    }
}
