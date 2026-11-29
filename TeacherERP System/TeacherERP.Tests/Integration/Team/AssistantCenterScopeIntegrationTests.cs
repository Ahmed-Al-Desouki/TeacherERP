using System.Net;
using System.Net.Http.Json;
using TeacherERP.Domain.Entities;
using TeacherERP.Domain.ValueObjects;

namespace TeacherERP.Tests.Integration;

public sealed class AssistantCenterScopeIntegrationTests : IClassFixture<CustomWebApplicationFactory>
{
    private readonly CustomWebApplicationFactory _factory;

    public AssistantCenterScopeIntegrationTests(CustomWebApplicationFactory factory) => _factory = factory;

    [Fact]
    public async Task AssistantSeesOnlyAssignedCenterGroups_AndOwnerCanChangeScope()
    {
        SeededTeacher teacher = default!;
        Guid assistantId = Guid.Empty;
        Guid secondGroupId = Guid.Empty;
        Guid firstCenterStudentId = Guid.Empty;
        Guid secondCenterStudentId = Guid.Empty;
        await _factory.SeedAsync(async db =>
        {
            teacher = await TestData.CreateTeacherAsync(db);
            var secondCenter = Center.Create("Second center", teacher.OwnerId, 30.1, 31.4, "Cairo");
            db.Centers.Add(secondCenter);
            db.CenterTeachers.Add(CenterTeacher.CreateActive(secondCenter.Id, teacher.TenantId, CenterTeacherOrigin.Founder));
            var secondGroup = Group.Create(teacher.TenantId, "Second center group",
                new SchoolGrade(EducationStage.Primary, 2), secondCenter.Id, null, null, null);
            db.Groups.Add(secondGroup);
            firstCenterStudentId = await TestData.AddStudentAsync(db, teacher.TenantId, teacher.GroupId);
            secondCenterStudentId = await TestData.AddStudentAsync(db, teacher.TenantId, secondGroup.Id);

            var assistant = ApplicationUser.CreateAssistant("Center assistant", $"assistant-{Guid.NewGuid():N}@test.local");
            db.Users.Add(assistant);
            db.TenantMembers.Add(TenantMember.Create(teacher.TenantId, assistant.Id, TenantRole.Assistant));
            assistantId = assistant.Id;
            secondGroupId = secondGroup.Id;
            await db.SaveChangesAsync();
        });

        using var ownerClient = _factory.CreateClientFor(teacher.OwnerId, teacher.TenantId);
        using var assistantClient = _factory.CreateClientFor(assistantId, teacher.TenantId, "Assistant");

        var noScope = await assistantClient.GetAsync("/api/Groups?page=1&pageSize=20");
        Assert.Equal(HttpStatusCode.OK, noScope.StatusCode);
        var noScopeBody = await noScope.Content.ReadAsStringAsync();
        Assert.DoesNotContain(teacher.GroupId.ToString(), noScopeBody, StringComparison.OrdinalIgnoreCase);
        Assert.DoesNotContain(secondGroupId.ToString(), noScopeBody, StringComparison.OrdinalIgnoreCase);
        var noScopeStudents = await assistantClient.GetAsync("/api/Students?page=1&pageSize=20");
        Assert.Equal(HttpStatusCode.OK, noScopeStudents.StatusCode);
        var noScopeStudentBody = await noScopeStudents.Content.ReadAsStringAsync();
        Assert.DoesNotContain(firstCenterStudentId.ToString(), noScopeStudentBody, StringComparison.OrdinalIgnoreCase);
        Assert.DoesNotContain(secondCenterStudentId.ToString(), noScopeStudentBody, StringComparison.OrdinalIgnoreCase);

        var assignment = await ownerClient.PutAsJsonAsync($"/api/Team/{assistantId}/centers",
            new { centerIds = new[] { teacher.CenterId } });
        Assert.Equal(HttpStatusCode.OK, assignment.StatusCode);

        var scoped = await assistantClient.GetAsync("/api/Groups?page=1&pageSize=20");
        Assert.Equal(HttpStatusCode.OK, scoped.StatusCode);
        var scopedBody = await scoped.Content.ReadAsStringAsync();
        Assert.Contains(teacher.GroupId.ToString(), scopedBody, StringComparison.OrdinalIgnoreCase);
        Assert.DoesNotContain(secondGroupId.ToString(), scopedBody, StringComparison.OrdinalIgnoreCase);
        var scopedStudents = await assistantClient.GetAsync("/api/Students?page=1&pageSize=20");
        Assert.Equal(HttpStatusCode.OK, scopedStudents.StatusCode);
        var scopedStudentBody = await scopedStudents.Content.ReadAsStringAsync();
        Assert.Contains(firstCenterStudentId.ToString(), scopedStudentBody, StringComparison.OrdinalIgnoreCase);
        Assert.DoesNotContain(secondCenterStudentId.ToString(), scopedStudentBody, StringComparison.OrdinalIgnoreCase);
        var outOfScopeDetails = await assistantClient.GetAsync($"/api/Students/{secondCenterStudentId}/details");
        Assert.Equal(HttpStatusCode.NotFound, outOfScopeDetails.StatusCode);

        var centerDashboard = await ownerClient.GetAsync($"/api/dashboard/teacher?centerId={teacher.CenterId}");
        Assert.Equal(HttpStatusCode.OK, centerDashboard.StatusCode);
        using var dashboardJson = System.Text.Json.JsonDocument.Parse(await centerDashboard.Content.ReadAsStringAsync());
        Assert.Equal(1, dashboardJson.RootElement.GetProperty("activeGroups").GetInt32());
    }
}
