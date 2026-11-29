using System.Net;
using System.Text.Json;
using Microsoft.EntityFrameworkCore;
using TeacherERP.Domain.Entities;
using TeacherERP.Domain.ValueObjects;

namespace TeacherERP.Tests.Integration;

public sealed class CenterFinanceReportIntegrationTests : IClassFixture<CustomWebApplicationFactory>
{
    private readonly CustomWebApplicationFactory _factory;

    public CenterFinanceReportIntegrationTests(CustomWebApplicationFactory factory) => _factory = factory;

    [Fact]
    public async Task CenterReportSplitsOneDebtSettlementAcrossTheCentersItPaidFor()
    {
        SeededTeacher teacher = default!;
        await _factory.SeedAsync(async db =>
        {
            teacher = await TestData.CreateTeacherAsync(db);
            var secondCenter = Center.Create("Finance center 2", teacher.OwnerId, 30.2, 31.5, "Cairo");
            db.Centers.Add(secondCenter);
            db.CenterTeachers.Add(CenterTeacher.CreateActive(secondCenter.Id, teacher.TenantId, CenterTeacherOrigin.Founder));
            var secondGroup = Group.Create(teacher.TenantId, "Finance group 2",
                new SchoolGrade(EducationStage.Primary, 2), secondCenter.Id, null, null, null);
            db.Groups.Add(secondGroup);

            var studentId = await TestData.AddStudentAsync(db, teacher.TenantId);
            var firstSession = await TestData.AddSessionAsync(db, teacher.TenantId, teacher.GroupId, DateTime.UtcNow);
            var secondSession = await TestData.AddSessionAsync(db, teacher.TenantId, secondGroup.Id, DateTime.UtcNow);
            var firstObligation = FinancialObligation.Create(teacher.TenantId, studentId, teacher.GroupId,
                firstSession, "First group", DateTime.UtcNow, 100m);
            var secondObligation = FinancialObligation.Create(teacher.TenantId, studentId, secondGroup.Id,
                secondSession, "Second group", DateTime.UtcNow, 100m);
            firstObligation.ApplyPayment(100m);
            secondObligation.ApplyPayment(100m);
            var payment = Transaction.CreatePayment(teacher.TenantId, studentId, teacher.OwnerId,
                200m, PaymentType.DebtSettlement);
            // A legacy debt settlement has no per-center allocation data. Its session context
            // cannot safely prove which center's debts it paid, so center reports must omit it.
            var legacyPayment = Transaction.CreatePayment(teacher.TenantId, studentId, teacher.OwnerId,
                55m, PaymentType.DebtSettlement, firstSession);

            db.Transactions.AddRange(payment, legacyPayment);
            db.FinancialObligations.AddRange(firstObligation, secondObligation);
            db.FinancialPaymentAllocations.AddRange(
                FinancialPaymentAllocation.Create(teacher.TenantId, payment.Id, firstObligation.Id, teacher.GroupId, 100m),
                FinancialPaymentAllocation.Create(teacher.TenantId, payment.Id, secondObligation.Id, secondGroup.Id, 100m));
            await db.SaveChangesAsync();
        });

        using var ownerClient = _factory.CreateClientFor(teacher.OwnerId, teacher.TenantId);
        var now = DateTime.UtcNow;
        var url = $"/api/finance/monthly-collections?year={now.Year}&month={now.Month}&centerId={teacher.CenterId}&page=1&pageSize=20";
        var response = await ownerClient.GetAsync(url);

        Assert.Equal(HttpStatusCode.OK, response.StatusCode);
        using var json = JsonDocument.Parse(await response.Content.ReadAsStringAsync());
        Assert.Equal(100m, json.RootElement.GetProperty("totals").GetProperty("successfulAmount").GetDecimal());
        Assert.Equal(100m, json.RootElement.GetProperty("transactions").GetProperty("items")[0]
            .GetProperty("amount").GetDecimal());
    }
}
