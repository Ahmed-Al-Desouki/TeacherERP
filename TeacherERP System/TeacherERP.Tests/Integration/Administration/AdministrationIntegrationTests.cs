using System.Net;
using System.Net.Http.Json;
using System.Text.Json;
using Microsoft.AspNetCore.Identity;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.DependencyInjection;
using TeacherERP.Application.Interfaces;
using TeacherERP.Domain.Entities;
using TeacherERP.Domain.Shared;
using TeacherERP.Infrastructure.Data;

namespace TeacherERP.Tests.Integration;

// A3: مدير النظام (دور Administrator) يضيف السناتر ويربط المدرسين بها، وحساب واحد فقط
public class AdministrationIntegrationTests : IClassFixture<CustomWebApplicationFactory>
{
    private readonly CustomWebApplicationFactory _factory;

    public AdministrationIntegrationTests(CustomWebApplicationFactory factory)
    {
        _factory = factory;
    }

    private HttpClient AdministratorClient() => _factory.CreateClientFor(Guid.NewGuid(), role: RoleNames.Administrator);

    private static IConfiguration AdministratorConfig(string email) => new ConfigurationBuilder()
        .AddInMemoryCollection(new Dictionary<string, string?>
        {
            ["AdministratorSettings:Email"] = email,
            ["AdministratorSettings:Password"] = "Str0ng#Pass1",
            ["AdministratorSettings:FullName"] = "System Administrator"
        })
        .Build();

    [Theory]
    [InlineData("api/Roles/00000000-0000-0000-0000-000000000001/promote-to-admin")]
    [InlineData("api/Roles/00000000-0000-0000-0000-000000000001/promote-to-super-admin")]
    public async Task RemovedRolePromotionEndpoints_ReturnNotFound(string route)
    {
        var response = await _factory.CreateClientFor(Guid.NewGuid(), role: "SuperAdmin")
            .PostAsync(route, content: null);

        Assert.Equal(HttpStatusCode.NotFound, response.StatusCode);
    }

    // ---------- الصلاحيات ----------

    [Theory]
    [InlineData("SuperAdmin")]
    [InlineData("Assistant")]
    [InlineData("Student")]
    public async Task AdministrationEndpoints_RejectEveryRoleExceptAdministrator(string role)
    {
        var client = _factory.CreateClientFor(Guid.NewGuid(), role: role);

        var createCenter = await client.PostAsJsonAsync("api/Administration/centers", new { name = "X", ownerUserId = Guid.NewGuid() });
        var createTeacher = await client.PostAsJsonAsync("api/Administration/teachers", new { fullName = "Ali", email = "ali@x.com" });
        var link = await client.PostAsJsonAsync($"api/Administration/centers/{Guid.NewGuid()}/teachers", new { teacherUserId = Guid.NewGuid() });
        var teachers = await client.GetAsync("api/Administration/teachers?page=1&pageSize=20");
        var centers = await client.GetAsync("api/Administration/centers?page=1&pageSize=20");
        var centerTeachers = await client.GetAsync($"api/Administration/centers/{Guid.NewGuid()}/teachers");

        Assert.Equal(HttpStatusCode.Forbidden, createCenter.StatusCode);
        Assert.Equal(HttpStatusCode.Forbidden, createTeacher.StatusCode);
        Assert.Equal(HttpStatusCode.Forbidden, link.StatusCode);
        Assert.Equal(HttpStatusCode.Forbidden, teachers.StatusCode);
        Assert.Equal(HttpStatusCode.Forbidden, centers.StatusCode);
        Assert.Equal(HttpStatusCode.Forbidden, centerTeachers.StatusCode);
    }

    [Fact]
    public async Task AdminDirectories_ReturnAllTeachersCentersAndCenterMembershipsWithPaging()
    {
        var owner = await SeedTeacherAsync();
        var linkedTeacher = await SeedTeacherAsync();
        var admin = AdministratorClient();
        var centerName = $"Directory Center {Guid.NewGuid():N}";
        var createCenter = await admin.PostAsJsonAsync("api/Administration/centers", new
        {
            name = centerName,
            ownerUserId = owner.OwnerId,
            address = "Nasr City",
            latitude = 30.1,
            longitude = 31.5,
            geofenceRadiusMeters = 75
        });
        Assert.Equal(HttpStatusCode.OK, createCenter.StatusCode);
        using var createdCenterJson = JsonDocument.Parse(await createCenter.Content.ReadAsStringAsync());
        var centerId = createdCenterJson.RootElement.GetProperty("id").GetGuid();

        var link = await admin.PostAsJsonAsync(
            $"api/Administration/centers/{centerId}/teachers",
            new { teacherUserId = linkedTeacher.OwnerId });
        Assert.Equal(HttpStatusCode.OK, link.StatusCode);

        var teacherResponse = await admin.GetAsync("api/Administration/teachers?page=1&pageSize=1");
        Assert.Equal(HttpStatusCode.OK, teacherResponse.StatusCode);
        using var teachersJson = JsonDocument.Parse(await teacherResponse.Content.ReadAsStringAsync());
        Assert.Equal(1, teachersJson.RootElement.GetProperty("items").GetArrayLength());
        Assert.True(teachersJson.RootElement.GetProperty("totalCount").GetInt32() >= 2);
        Assert.Equal(1, teachersJson.RootElement.GetProperty("pageSize").GetInt32());

        var centerResponse = await admin.GetAsync($"api/Administration/centers?term={Uri.EscapeDataString(centerName)}");
        Assert.Equal(HttpStatusCode.OK, centerResponse.StatusCode);
        using var centersJson = JsonDocument.Parse(await centerResponse.Content.ReadAsStringAsync());
        var center = Assert.Single(centersJson.RootElement.GetProperty("items").EnumerateArray());
        Assert.Equal(centerId, center.GetProperty("id").GetGuid());
        Assert.Equal(owner.OwnerId, center.GetProperty("ownerUserId").GetGuid());
        Assert.Equal(2, center.GetProperty("activeTeacherCount").GetInt32());

        var membershipResponse = await admin.GetAsync($"api/Administration/centers/{centerId}/teachers");
        Assert.Equal(HttpStatusCode.OK, membershipResponse.StatusCode);
        using var membershipsJson = JsonDocument.Parse(await membershipResponse.Content.ReadAsStringAsync());
        Assert.Equal(2, membershipsJson.RootElement.GetArrayLength());
        Assert.All(membershipsJson.RootElement.EnumerateArray(), item =>
        {
            Assert.Equal("Active", item.GetProperty("status").GetString());
            Assert.True(item.TryGetProperty("email", out _));
        });

        var missingCenter = await admin.GetAsync(
            $"api/Administration/centers/{Guid.NewGuid()}/teachers");
        Assert.Equal(HttpStatusCode.NotFound, missingCenter.StatusCode);
    }

    [Fact]
    public async Task AdministrationEndpoints_RejectAnonymousCallers()
    {
        var response = await _factory.CreateClient()
            .PostAsJsonAsync("api/Administration/centers", new { name = "X", ownerUserId = Guid.NewGuid() });

        Assert.Equal(HttpStatusCode.Unauthorized, response.StatusCode);
    }

    // ---------- إضافة سنتر ----------

    [Fact]
    public async Task CreateCenter_ForExistingTeacher_CreatesCenterWithActiveFounderLink()
    {
        var teacher = await SeedTeacherAsync();
        var name = $"Al-Amal {Guid.NewGuid():N}";

        var response = await AdministratorClient()
            .PostAsJsonAsync("api/Administration/centers", new { name, ownerUserId = teacher.OwnerId, address = "New Cairo", latitude = 30.1, longitude = 31.5, geofenceRadiusMeters = 50 });

        Assert.Equal(HttpStatusCode.OK, response.StatusCode);

        var link = await _factory.QueryAsync(db => db.CenterTeachers
            .IgnoreQueryFilters()
            .Where(l => l.Center.Name == name)
            .SingleAsync());

        Assert.Equal(teacher.TenantId, link.TenantId);
        Assert.Equal(CenterTeacherStatus.Active, link.Status);
        Assert.Equal(CenterTeacherOrigin.Founder, link.Origin);
    }

    [Fact]
    public async Task CreateCenter_WhenOwnerIsNotATeacher_ReturnsNotFound()
    {
        var response = await AdministratorClient()
            .PostAsJsonAsync("api/Administration/centers", new { name = "Ghost Center", ownerUserId = Guid.NewGuid(), latitude = 30.1, longitude = 31.5 });

        Assert.Equal(HttpStatusCode.NotFound, response.StatusCode);
        Assert.Contains("Administration.TeacherNotFound", await response.Content.ReadAsStringAsync());
    }

    [Fact]
    public async Task CreateCenter_WithEmptyName_ReturnsBadRequest()
    {
        var response = await AdministratorClient()
            .PostAsJsonAsync("api/Administration/centers", new { name = "", ownerUserId = Guid.NewGuid() });

        Assert.Equal(HttpStatusCode.BadRequest, response.StatusCode);
    }

    // ---------- ربط مدرس بسنتر ----------

    [Fact]
    public async Task LinkTeacher_AddsActiveAdministratorLink_ThenRejectsDuplicate()
    {
        var centerOwner = await SeedTeacherAsync();
        var otherTeacher = await SeedTeacherAsync();
        var client = AdministratorClient();
        var url = $"api/Administration/centers/{centerOwner.CenterId}/teachers";

        var first = await client.PostAsJsonAsync(url, new { teacherUserId = otherTeacher.OwnerId });
        var second = await client.PostAsJsonAsync(url, new { teacherUserId = otherTeacher.OwnerId });

        Assert.Equal(HttpStatusCode.OK, first.StatusCode);
        Assert.Equal(HttpStatusCode.Conflict, second.StatusCode);
        Assert.Contains("Administration.AlreadyLinked", await second.Content.ReadAsStringAsync());

        var link = await _factory.QueryAsync(db => db.CenterTeachers
            .IgnoreQueryFilters()
            .Where(l => l.CenterId == centerOwner.CenterId && l.TenantId == otherTeacher.TenantId)
            .SingleAsync());

        Assert.Equal(CenterTeacherStatus.Active, link.Status);
        Assert.Equal(CenterTeacherOrigin.Administrator, link.Origin);
    }

    [Fact]
    public async Task LinkTeacher_WhenCenterMissing_ReturnsNotFound()
    {
        var teacher = await SeedTeacherAsync();

        var response = await AdministratorClient()
            .PostAsJsonAsync($"api/Administration/centers/{Guid.NewGuid()}/teachers", new { teacherUserId = teacher.OwnerId });

        Assert.Equal(HttpStatusCode.NotFound, response.StatusCode);
        Assert.Contains("Administration.CenterNotFound", await response.Content.ReadAsStringAsync());
    }

    // ---------- حساب واحد فقط ----------

    [Fact]
    public async Task Seeder_CreatesExactlyOneAdministrator_EvenWhenSettingsChange()
    {
        await ProductionDbSeeder.SeedAsync(_factory.Services, AdministratorConfig("owner@test.local"));
        await ProductionDbSeeder.SeedAsync(_factory.Services, AdministratorConfig("intruder@test.local"));
        await ProductionDbSeeder.SeedAsync(_factory.Services, AdministratorConfig("owner@test.local"));

        using var scope = _factory.Services.CreateScope();
        var userManager = scope.ServiceProvider.GetRequiredService<UserManager<ApplicationUser>>();
        var administrators = await userManager.GetUsersInRoleAsync(RoleNames.Administrator);

        var administrator = Assert.Single(administrators);
        Assert.Equal("owner@test.local", administrator.Email);
        Assert.True(administrator.EmailConfirmed);
        Assert.Null(await userManager.FindByEmailAsync("intruder@test.local"));
    }

    [Fact]
    public async Task UserAccountService_NeverAssignsTheAdministratorRole()
    {
        using var scope = _factory.Services.CreateScope();
        var accounts = scope.ServiceProvider.GetRequiredService<IUserAccountService>();
        var user = ApplicationUser.CreateTeacher("Sneaky", $"sneaky{Guid.NewGuid():N}@test.local");

        var result = await accounts.CreateUserAsync(user, "Str0ng#Pass1", RoleNames.Administrator, CancellationToken.None);

        Assert.True(result.IsFailure);
        Assert.Equal("User.RoleNotAllowed", result.Error.Code);
    }

    private async Task<SeededTeacher> SeedTeacherAsync()
    {
        SeededTeacher? teacher = null;
        await _factory.SeedAsync(async db => teacher = await TestData.CreateTeacherAsync(db));
        return teacher!;
    }
}
