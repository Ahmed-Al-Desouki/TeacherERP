using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace TeacherERP.Infrastructure.Migrations
{
    /// <inheritdoc />
    public partial class AssistantCenterScopesModelDelta : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropIndex(
                name: "IX_FinancialPaymentAllocations_FinancialObligationId",
                table: "FinancialPaymentAllocations");
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.CreateIndex(
                name: "IX_FinancialPaymentAllocations_FinancialObligationId",
                table: "FinancialPaymentAllocations",
                column: "FinancialObligationId");
        }
    }
}
