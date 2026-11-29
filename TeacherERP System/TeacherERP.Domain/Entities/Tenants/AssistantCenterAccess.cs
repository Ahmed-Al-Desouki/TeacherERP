namespace TeacherERP.Domain.Entities
{
    /// <summary>Explicit center scope granted by a teacher to one assistant.</summary>
    public sealed class AssistantCenterAccess : BaseEntity, ITenantOwned
    {
        public Guid TenantId { get; private set; }
        public Guid AssistantUserId { get; private set; }
        public Guid CenterId { get; private set; }
        public Guid GrantedByUserId { get; private set; }

        private AssistantCenterAccess() { }

        public static AssistantCenterAccess Create(Guid tenantId, Guid assistantUserId, Guid centerId, Guid grantedByUserId)
        {
            if (tenantId == Guid.Empty || assistantUserId == Guid.Empty || centerId == Guid.Empty || grantedByUserId == Guid.Empty)
                throw new ArgumentException("Tenant, assistant, center, and granting user are required.");

            return new AssistantCenterAccess
            {
                TenantId = tenantId,
                AssistantUserId = assistantUserId,
                CenterId = centerId,
                GrantedByUserId = grantedByUserId
            };
        }
    }
}
