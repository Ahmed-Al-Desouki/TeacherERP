namespace TeacherERP.Domain.Entities
{
    /// <summary>Exact part of a payment applied to one obligation, preserving its group/center origin.</summary>
    public sealed class FinancialPaymentAllocation : BaseEntity, ITenantOwned
    {
        public Guid TenantId { get; private set; }
        public Guid TransactionId { get; private set; }
        public Guid FinancialObligationId { get; private set; }
        public Guid GroupId { get; private set; }
        public decimal Amount { get; private set; }

        private FinancialPaymentAllocation() { }

        public static FinancialPaymentAllocation Create(Guid tenantId, Guid transactionId,
            Guid financialObligationId, Guid groupId, decimal amount)
        {
            if (tenantId == Guid.Empty || transactionId == Guid.Empty || financialObligationId == Guid.Empty || groupId == Guid.Empty)
                throw new ArgumentException("Tenant, payment, obligation, and group are required.");
            if (amount <= 0 || decimal.Round(amount, 2) != amount)
                throw new ArgumentOutOfRangeException(nameof(amount));

            return new FinancialPaymentAllocation
            {
                TenantId = tenantId,
                TransactionId = transactionId,
                FinancialObligationId = financialObligationId,
                GroupId = groupId,
                Amount = amount
            };
        }
    }
}
