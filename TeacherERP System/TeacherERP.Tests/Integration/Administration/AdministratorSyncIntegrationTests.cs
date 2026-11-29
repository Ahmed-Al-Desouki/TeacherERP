using Microsoft.AspNetCore.Identity;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.DependencyInjection;
using TeacherERP.Domain.Entities;
using TeacherERP.Domain.Shared;
using TeacherERP.Infrastructure.Data;

namespace TeacherERP.Tests.Integration;

// مزامنة حساب مدير النظام الوحيد من الإعدادات (AdministratorSettings:SyncOnStartup): الإيميل والباسورد وإلغاء الجلسات.
// كل اختبار بـ Factory خاص (قاعدة منفصلة) لأن الحساب وحيد ولا يجب أن يتشارك الحالة مع اختبارات أخرى
public class AdministratorSyncIntegrationTests
{
    private const string OriginalEmail = "owner@test.local";
    private const string OriginalPassword = "Str0ng#Pass1";
    private const string NewEmail = "owner.new@test.local";
    private const string NewPassword = "N3w#Passw0rd";

    private static IConfiguration Config(string email, string password, bool? sync = null)
    {
        var values = new Dictionary<string, string?>
        {
            ["AdministratorSettings:Email"] = email,
            ["AdministratorSettings:Password"] = password,
            ["AdministratorSettings:FullName"] = "System Administrator"
        };

        if (sync is { } syncValue)
        {
            values["AdministratorSettings:SyncOnStartup"] = syncValue.ToString();
        }

        return new ConfigurationBuilder().AddInMemoryCollection(values).Build();
    }

    // ينشئ الحساب بالإعدادات الأصلية ثم يضيف له جلسة نشطة
    private static async Task SeedAdministratorWithActiveSessionAsync(CustomWebApplicationFactory factory)
    {
        await ProductionDbSeeder.SeedAsync(factory.Services, Config(OriginalEmail, OriginalPassword));

        Guid administratorId;
        using (var scope = factory.Services.CreateScope())
        {
            var userManager = scope.ServiceProvider.GetRequiredService<UserManager<ApplicationUser>>();
            administratorId = (await userManager.FindByEmailAsync(OriginalEmail))!.Id;
        }

        await factory.SeedAsync(async db =>
        {
            db.Add(LoginSession.Create(administratorId, "device-1", "Test Device", "hash",
                DateTime.UtcNow, TimeSpan.FromDays(30), TimeSpan.FromDays(90)));
            await db.SaveChangesAsync();
        });
    }

    [Fact]
    public async Task Seeder_WithSyncEnabled_UpdatesEmailAndPassword_AndRevokesSessions()
    {
        using var factory = new CustomWebApplicationFactory();
        await SeedAdministratorWithActiveSessionAsync(factory);

        await ProductionDbSeeder.SeedAsync(factory.Services, Config(NewEmail, NewPassword, sync: true));

        using var scope = factory.Services.CreateScope();
        var userManager = scope.ServiceProvider.GetRequiredService<UserManager<ApplicationUser>>();

        Assert.Null(await userManager.FindByEmailAsync(OriginalEmail));
        var administrator = Assert.Single(await userManager.GetUsersInRoleAsync(RoleNames.Administrator));
        Assert.Equal(NewEmail, administrator.Email);
        Assert.Equal(NewEmail, administrator.UserName);
        Assert.True(administrator.EmailConfirmed);
        Assert.True(await userManager.CheckPasswordAsync(administrator, NewPassword));
        Assert.False(await userManager.CheckPasswordAsync(administrator, OriginalPassword));

        var session = await factory.QueryAsync(db => db.Set<LoginSession>().IgnoreQueryFilters().SingleAsync());
        Assert.NotNull(session.RevokedAt);
        Assert.Equal(SessionRevokeReason.AdminAction, session.RevokeReason);
    }

    [Fact]
    public async Task Seeder_WithoutSyncFlag_KeepsExistingPasswordAndEmail()
    {
        using var factory = new CustomWebApplicationFactory();
        await SeedAdministratorWithActiveSessionAsync(factory);

        await ProductionDbSeeder.SeedAsync(factory.Services, Config(NewEmail, NewPassword));

        using var scope = factory.Services.CreateScope();
        var userManager = scope.ServiceProvider.GetRequiredService<UserManager<ApplicationUser>>();

        var administrator = await userManager.FindByEmailAsync(OriginalEmail);
        Assert.NotNull(administrator);
        Assert.True(await userManager.CheckPasswordAsync(administrator, OriginalPassword));
        Assert.Null(await userManager.FindByEmailAsync(NewEmail));

        var session = await factory.QueryAsync(db => db.Set<LoginSession>().IgnoreQueryFilters().SingleAsync());
        Assert.Null(session.RevokedAt);
    }

    [Fact]
    public async Task Seeder_WithSyncEnabled_AndWeakPassword_ChangesNothing()
    {
        using var factory = new CustomWebApplicationFactory();
        await SeedAdministratorWithActiveSessionAsync(factory);

        await ProductionDbSeeder.SeedAsync(factory.Services, Config(NewEmail, "abc", sync: true));

        using var scope = factory.Services.CreateScope();
        var userManager = scope.ServiceProvider.GetRequiredService<UserManager<ApplicationUser>>();

        var administrator = await userManager.FindByEmailAsync(OriginalEmail);
        Assert.NotNull(administrator);
        Assert.True(await userManager.CheckPasswordAsync(administrator, OriginalPassword));
        Assert.Null(await userManager.FindByEmailAsync(NewEmail));

        var session = await factory.QueryAsync(db => db.Set<LoginSession>().IgnoreQueryFilters().SingleAsync());
        Assert.Null(session.RevokedAt);
    }
}
