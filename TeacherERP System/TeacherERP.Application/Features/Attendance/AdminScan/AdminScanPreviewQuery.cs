using MediatR;
using TeacherERP.Application.Interfaces;
using TeacherERP.Domain.Shared;

namespace TeacherERP.Application.Features.Attendance.AdminScan;

public sealed record AdminScanPreviewQuery(string StudentQrCode, Guid? GroupId)
    : IRequest<Result<AdminScanPreviewDto>>;

public sealed record AdminScanPreviewDto(
    Guid StudentId,
    string StudentName,
    string? ProfileImageUrl,
    string? MembershipStatus,
    int? ConsecutiveAbsences,
    bool HasPendingEnrollmentRequest,
    Guid? CurrentGroupId,
    string? CurrentGroupName,
    Guid? SuggestedGroupId,
    bool AlreadyRecorded,
    bool IsOtherGroupSession,
    bool HasCompensableSession,
    bool CanConfirm,
    string? BlockReasonCode,
    bool CanCollectCash,
    IReadOnlyList<AdminScanPreviewSessionDto> RunningSessions);

public sealed record AdminScanPreviewSessionDto(
    Guid SessionId,
    Guid GroupId,
    string GroupName,
    string CenterName,
    DateTime StartTimeUtc,
    DateTime EndTimeUtc,
    FinancialAttendanceCoverage PaymentCoverage);
