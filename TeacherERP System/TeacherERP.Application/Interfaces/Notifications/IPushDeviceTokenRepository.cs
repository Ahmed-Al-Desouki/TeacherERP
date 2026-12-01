namespace TeacherERP.Application.Interfaces;

public interface IPushDeviceTokenRepository
{
    Task RegisterAsync(Guid userId, string token, string platform, CancellationToken cancellationToken);
    Task RemoveAsync(Guid userId, string token, CancellationToken cancellationToken);
    Task<IReadOnlyList<string>> GetTokensAsync(Guid userId, CancellationToken cancellationToken);
}
