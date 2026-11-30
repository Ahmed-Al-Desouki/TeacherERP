using FluentValidation;

namespace TeacherERP.Application.Features.Attendance.AdminScan;

public sealed class AdminScanPreviewValidator : AbstractValidator<AdminScanPreviewQuery>
{
    public AdminScanPreviewValidator()
    {
        RuleFor(x => x.StudentQrCode)
            .NotEmpty().WithMessage("Student card code is required.")
            .MaximumLength(64).WithMessage("Student card code is invalid.");
        RuleFor(x => x.GroupId).Must(id => id is null || id != Guid.Empty)
            .WithMessage("The group id is invalid.");
    }
}
