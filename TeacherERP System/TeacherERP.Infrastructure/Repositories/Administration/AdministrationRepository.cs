using Microsoft.EntityFrameworkCore;
using TeacherERP.Application.Common;
using TeacherERP.Application.Features.Administration.ListCenterTeachers;
using TeacherERP.Application.Features.Administration.ListCenters;
using TeacherERP.Application.Features.Administration.ListTeachers;
using TeacherERP.Application.Interfaces;
using TeacherERP.Domain.Entities;
using TeacherERP.Infrastructure.Data;
using TeacherERP.Infrastructure.Extensions;

namespace TeacherERP.Infrastructure.Repositories;

public sealed class AdministrationRepository(AppDbContext context) : IAdministrationRepository
{
    public async Task<PagedResult<AdminTeacherListItem>> GetTeachersAsync(
        string? term,
        PageRequest page,
        CancellationToken cancellationToken)
    {
        var query = from tenant in context.Tenants.AsNoTracking()
                    join user in context.Users.AsNoTracking() on tenant.OwnerId equals user.Id
                    select new { Tenant = tenant, User = user };

        if (!string.IsNullOrWhiteSpace(term))
        {
            query = query.Where(x => x.User.FullName.Contains(term)
                                     || (x.User.Email != null && x.User.Email.Contains(term))
                                     || x.Tenant.Name.Contains(term)
                                     || (x.Tenant.Subject != null && x.Tenant.Subject.Contains(term)));
        }

        return await query
            .OrderBy(x => x.User.FullName)
            .ThenBy(x => x.User.Id)
            .Select(x => new AdminTeacherListItem(
                x.User.Id,
                x.Tenant.Id,
                x.User.FullName,
                x.User.Email ?? string.Empty,
                x.User.EmailConfirmed,
                x.Tenant.Status.ToString(),
                x.Tenant.Subject))
            .ToPagedAsync(page, cancellationToken);
    }

    public async Task<PagedResult<AdminCenterListItem>> GetCentersAsync(
        string? term,
        PageRequest page,
        CancellationToken cancellationToken)
    {
        var query = from center in context.Centers.AsNoTracking()
                    join owner in context.Users.AsNoTracking() on center.OwnerUserId equals owner.Id
                    select new { Center = center, Owner = owner };

        if (!string.IsNullOrWhiteSpace(term))
        {
            query = query.Where(x => x.Center.Name.Contains(term)
                                     || x.Owner.FullName.Contains(term)
                                     || (x.Owner.Email != null && x.Owner.Email.Contains(term))
                                     || (x.Center.Address != null && x.Center.Address.Contains(term)));
        }

        return await query
            .OrderBy(x => x.Center.Name)
            .ThenBy(x => x.Center.Id)
            .Select(x => new AdminCenterListItem(
                x.Center.Id,
                x.Center.Name,
                x.Center.OwnerUserId,
                x.Owner.FullName,
                x.Center.Address,
                x.Center.Latitude,
                x.Center.Longitude,
                x.Center.GeofenceRadiusMeters,
                context.CenterTeachers.Count(link =>
                    link.CenterId == x.Center.Id && link.Status == CenterTeacherStatus.Active)))
            .ToPagedAsync(page, cancellationToken);
    }

    public async Task<IReadOnlyList<AdminCenterTeacherItem>?> GetCenterTeachersAsync(
        Guid centerId,
        CancellationToken cancellationToken)
    {
        if (!await context.Centers.AsNoTracking().AnyAsync(x => x.Id == centerId, cancellationToken))
        {
            return null;
        }

        return await (from link in context.CenterTeachers.AsNoTracking()
                      join tenant in context.Tenants.AsNoTracking() on link.TenantId equals tenant.Id
                      join user in context.Users.AsNoTracking() on tenant.OwnerId equals user.Id
                      where link.CenterId == centerId
                      orderby link.Status, user.FullName, user.Id
                      select new AdminCenterTeacherItem(
                          user.Id,
                          tenant.Id,
                          user.FullName,
                          user.Email ?? string.Empty,
                          link.Status.ToString(),
                          link.Origin.ToString(),
                          user.EmailConfirmed))
            .ToListAsync(cancellationToken);
    }
}
