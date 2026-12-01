using System.Net.Http.Headers;
using System.Text;
using System.Text.Json;
using Google.Apis.Auth.OAuth2;
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.Logging;
using TeacherERP.Application.Interfaces;

namespace TeacherERP.Infrastructure.Services.Notifications;

public sealed class FirebaseHttpV1Sender : IFirebasePushSender
{
    private const string MessagingScope = "https://www.googleapis.com/auth/firebase.messaging";
    private readonly IHttpClientFactory _httpClientFactory;
    private readonly IConfiguration _configuration;
    private readonly ILogger<FirebaseHttpV1Sender> _logger;

    public FirebaseHttpV1Sender(
        IHttpClientFactory httpClientFactory,
        IConfiguration configuration,
        ILogger<FirebaseHttpV1Sender> logger)
    {
        _httpClientFactory = httpClientFactory;
        _configuration = configuration;
        _logger = logger;
    }

    public bool IsConfigured
    {
        get
        {
            var credentialPath = Environment.GetEnvironmentVariable("GOOGLE_APPLICATION_CREDENTIALS");
            return !string.IsNullOrWhiteSpace(ProjectId)
                && !string.IsNullOrWhiteSpace(credentialPath)
                && File.Exists(credentialPath);
        }
    }

    private string? ProjectId => _configuration["Firebase:ProjectId"]
        ?? Environment.GetEnvironmentVariable("FIREBASE_PROJECT_ID");

    public async Task<FirebasePushSendResult> SendAsync(
        string token,
        FirebasePushMessage notification,
        CancellationToken cancellationToken)
    {
        if (!IsConfigured || string.IsNullOrWhiteSpace(ProjectId))
            return new FirebasePushSendResult(false);

        try
        {
            var credential = GoogleCredential.GetApplicationDefault().CreateScoped(MessagingScope);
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
                    android = new { priority = "HIGH" }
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
