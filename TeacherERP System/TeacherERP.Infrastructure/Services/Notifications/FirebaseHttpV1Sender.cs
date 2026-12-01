using System.Net.Http.Headers;
using System.Text;
using System.Text.Json;
using Google.Apis.Auth.OAuth2;
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.Hosting;
using Microsoft.Extensions.Logging;
using TeacherERP.Application.Interfaces;

namespace TeacherERP.Infrastructure.Services.Notifications;

public sealed class FirebaseHttpV1Sender : IFirebasePushSender
{
    private const string MessagingScope = "https://www.googleapis.com/auth/firebase.messaging";
    private readonly IHttpClientFactory _httpClientFactory;
    private readonly IConfiguration _configuration;
    private readonly ILogger<FirebaseHttpV1Sender> _logger;
    private readonly IHostEnvironment _environment;

    public FirebaseHttpV1Sender(
        IHttpClientFactory httpClientFactory,
        IConfiguration configuration,
        ILogger<FirebaseHttpV1Sender> logger,
        IHostEnvironment environment)
    {
        _httpClientFactory = httpClientFactory;
        _configuration = configuration;
        _logger = logger;
        _environment = environment;
    }

    public bool IsConfigured
    {
        get
        {
            var credentialPath = CredentialPath;
            return !string.IsNullOrWhiteSpace(ProjectId)
                && !string.IsNullOrWhiteSpace(credentialPath)
                && File.Exists(credentialPath);
        }
    }

    private string? ProjectId => _configuration["Firebase:ProjectId"]
        ?? Environment.GetEnvironmentVariable("FIREBASE_PROJECT_ID");

    private string? CredentialPath
    {
        get
        {
            var path = Environment.GetEnvironmentVariable("GOOGLE_APPLICATION_CREDENTIALS");
            if (string.IsNullOrWhiteSpace(path)) return null;
            return Path.IsPathRooted(path)
                ? path
                : Path.GetFullPath(Path.Combine(_environment.ContentRootPath, path));
        }
    }

    public async Task<FirebasePushSendResult> SendAsync(
        string token,
        FirebasePushMessage notification,
        CancellationToken cancellationToken)
    {
        if (!IsConfigured || string.IsNullOrWhiteSpace(ProjectId))
            return new FirebasePushSendResult(false);

        try
        {
            var credentialPath = CredentialPath;
            if (string.IsNullOrWhiteSpace(credentialPath))
                return new FirebasePushSendResult(false);
            var credential = CredentialFactory.FromFile<ServiceAccountCredential>(credentialPath)
                .ToGoogleCredential()
                .CreateScoped(MessagingScope);
            var accessToken = await credential.UnderlyingCredential
                .GetAccessTokenForRequestAsync(cancellationToken: cancellationToken);
            var payload = new
            {
                message = new
                {
                    token,
                    notification = new { title = "Smart Teacher ERP", body = notification.Message },
                    data = new Dictionary<string, string>
                    {
                        ["notificationId"] = notification.NotificationId.ToString(),
                        ["tenantId"] = notification.TenantId.ToString(),
                        ["type"] = notification.Type,
                        ["relatedId"] = notification.RelatedId?.ToString() ?? string.Empty
                    },
                    android = new
                    {
                        priority = "HIGH",
                        notification = new { channel_id = "teacher_erp_push" }
                    }
                }
            };

            using var request = new HttpRequestMessage(
                HttpMethod.Post,
                $"https://fcm.googleapis.com/v1/projects/{ProjectId}/messages:send");
            request.Headers.Authorization = new AuthenticationHeaderValue("Bearer", accessToken);
            request.Content = new StringContent(JsonSerializer.Serialize(payload), Encoding.UTF8, "application/json");
            using var response = await _httpClientFactory.CreateClient(nameof(FirebaseHttpV1Sender))
                .SendAsync(request, cancellationToken);
            var responseBody = await response.Content.ReadAsStringAsync(cancellationToken);
            if (response.IsSuccessStatusCode) return new FirebasePushSendResult(true);

            var invalidToken = responseBody.Contains("UNREGISTERED", StringComparison.OrdinalIgnoreCase)
                || responseBody.Contains("registration-token-not-registered", StringComparison.OrdinalIgnoreCase);
            _logger.LogWarning("FCM rejected a push message with status {StatusCode}; invalid token: {InvalidToken}",
                (int)response.StatusCode, invalidToken);
            return new FirebasePushSendResult(false, invalidToken);
        }
        catch (Exception exception) when (exception is not OperationCanceledException)
        {
            _logger.LogWarning("FCM push delivery failed with {ExceptionType}.", exception.GetType().Name);
            return new FirebasePushSendResult(false);
        }
    }
}
