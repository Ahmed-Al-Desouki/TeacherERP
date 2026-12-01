namespace TeacherERP.Domain.Entities;

using System.Security.Cryptography;
using System.Text;

/// <summary>A Firebase registration token belonging to one authenticated user device.</summary>
public sealed class PushDeviceToken : BaseEntity
{
    public Guid UserId { get; private set; }
    public string Token { get; private set; } = string.Empty;
    public string TokenHash { get; private set; } = string.Empty;
    public string Platform { get; private set; } = "android";

    private PushDeviceToken() { }

    public static PushDeviceToken Create(Guid userId, string token, string platform)
        => new()
        {
            UserId = userId,
            Token = token.Trim(),
            TokenHash = Hash(token),
            Platform = platform.Trim().ToLowerInvariant()
        };

    public static string Hash(string token)
        => Convert.ToHexString(SHA256.HashData(Encoding.UTF8.GetBytes(token.Trim())));

    public void Reassign(Guid userId, string platform)
    {
        UserId = userId;
        Platform = platform.Trim().ToLowerInvariant();
    }
}
