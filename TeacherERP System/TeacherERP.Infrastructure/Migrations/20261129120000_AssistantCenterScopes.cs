using System;
using Microsoft.EntityFrameworkCore.Infrastructure;
using Microsoft.EntityFrameworkCore.Migrations;
using TeacherERP.Infrastructure.Data;

#nullable disable

namespace TeacherERP.Infrastructure.Migrations
{
    [DbContext(typeof(AppDbContext))]
    [Migration("20261129120000_AssistantCenterScopes")]
    public partial class AssistantCenterScopes : Migration
    {
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.CreateTable(
                name: "AssistantCenterAccesses",
                columns: table => new
                {
                    Id = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    TenantId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    AssistantUserId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    CenterId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    GrantedByUserId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    CreatedAt = table.Column<DateTime>(type: "datetime2", nullable: false),
                    UpdatedAt = table.Column<DateTime>(type: "datetime2", nullable: true)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_AssistantCenterAccesses", x => x.Id);
                    table.ForeignKey("FK_AssistantCenterAccesses_AspNetUsers_AssistantUserId", x => x.AssistantUserId,
                        "AspNetUsers", "Id", onDelete: ReferentialAction.Cascade);
                    table.ForeignKey("FK_AssistantCenterAccesses_AspNetUsers_GrantedByUserId", x => x.GrantedByUserId,
                        "AspNetUsers", "Id", onDelete: ReferentialAction.Restrict);
                    table.ForeignKey("FK_AssistantCenterAccesses_Centers_CenterId", x => x.CenterId,
                        "Centers", "Id", onDelete: ReferentialAction.Restrict);
                    table.ForeignKey("FK_AssistantCenterAccesses_Tenants_TenantId", x => x.TenantId,
                        "Tenants", "Id", onDelete: ReferentialAction.Restrict);
                });

            migrationBuilder.CreateIndex("IX_AssistantCenterAccesses_AssistantUserId", "AssistantCenterAccesses", "AssistantUserId");
            migrationBuilder.CreateIndex("IX_AssistantCenterAccesses_CenterId", "AssistantCenterAccesses", "CenterId");
            migrationBuilder.CreateIndex("IX_AssistantCenterAccesses_GrantedByUserId", "AssistantCenterAccesses", "GrantedByUserId");
            migrationBuilder.CreateIndex("IX_AssistantCenterAccesses_TenantId_AssistantUserId_CenterId", "AssistantCenterAccesses",
                new[] { "TenantId", "AssistantUserId", "CenterId" }, unique: true);
            migrationBuilder.CreateIndex("IX_AssistantCenterAccesses_TenantId_CenterId", "AssistantCenterAccesses",
                new[] { "TenantId", "CenterId" });

            // Preserve existing assistant behavior for existing teams. Teachers can narrow these grants immediately.
            migrationBuilder.Sql(@"
INSERT INTO AssistantCenterAccesses (Id, TenantId, AssistantUserId, CenterId, GrantedByUserId, CreatedAt)
SELECT NEWID(), member.TenantId, member.UserId, link.CenterId, tenant.OwnerId, SYSUTCDATETIME()
FROM TenantMembers AS member
JOIN Tenants AS tenant ON tenant.Id = member.TenantId
JOIN CenterTeachers AS link ON link.TenantId = member.TenantId AND link.Status = 'Active'
WHERE member.Role = 'Assistant'");

            migrationBuilder.CreateTable(
                name: "FinancialPaymentAllocations",
                columns: table => new
                {
                    Id = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    TenantId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    TransactionId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    FinancialObligationId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    GroupId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    Amount = table.Column<decimal>(type: "decimal(18,2)", precision: 18, scale: 2, nullable: false),
                    CreatedAt = table.Column<DateTime>(type: "datetime2", nullable: false),
                    UpdatedAt = table.Column<DateTime>(type: "datetime2", nullable: true)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_FinancialPaymentAllocations", x => x.Id);
                    table.ForeignKey("FK_FinancialPaymentAllocations_FinancialObligations_FinancialObligationId", x => x.FinancialObligationId,
                        "FinancialObligations", "Id", onDelete: ReferentialAction.Restrict);
                    table.ForeignKey("FK_FinancialPaymentAllocations_Groups_GroupId", x => x.GroupId,
                        "Groups", "Id", onDelete: ReferentialAction.Restrict);
                    table.ForeignKey("FK_FinancialPaymentAllocations_Tenants_TenantId", x => x.TenantId,
                        "Tenants", "Id", onDelete: ReferentialAction.Restrict);
                    table.ForeignKey("FK_FinancialPaymentAllocations_Transactions_TransactionId", x => x.TransactionId,
                        "Transactions", "Id", onDelete: ReferentialAction.Restrict);
                });

            migrationBuilder.CreateIndex("IX_FinancialPaymentAllocations_FinancialObligationId", "FinancialPaymentAllocations", "FinancialObligationId");
            migrationBuilder.CreateIndex("IX_FinancialPaymentAllocations_GroupId", "FinancialPaymentAllocations", "GroupId");
            migrationBuilder.CreateIndex("IX_FinancialPaymentAllocations_TenantId_GroupId_CreatedAt", "FinancialPaymentAllocations",
                new[] { "TenantId", "GroupId", "CreatedAt" });
            migrationBuilder.CreateIndex("IX_FinancialPaymentAllocations_TransactionId_GroupId", "FinancialPaymentAllocations",
                new[] { "TransactionId", "GroupId" });
            migrationBuilder.CreateIndex("IX_FinancialPaymentAllocations_FinancialObligationId_TransactionId", "FinancialPaymentAllocations",
                new[] { "FinancialObligationId", "TransactionId" }, unique: true);
        }

        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropTable(name: "FinancialPaymentAllocations");
            migrationBuilder.DropTable(name: "AssistantCenterAccesses");
        }
    }
}
