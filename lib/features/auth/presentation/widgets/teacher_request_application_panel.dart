import 'package:flutter/material.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../l10n/app_localizations.dart';

class TeacherRequestApplicationPanel extends StatelessWidget {
  const TeacherRequestApplicationPanel({
    super.key,
    required this.formKey,
    required this.fullNameController,
    required this.emailController,
    required this.subjectController,
    required this.noteController,
    required this.isLoading,
    required this.onSubmit,
    required this.onLogin,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController fullNameController;
  final TextEditingController emailController;
  final TextEditingController subjectController;
  final TextEditingController noteController;
  final bool isLoading;
  final VoidCallback onSubmit;
  final VoidCallback onLogin;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppTextField(
            label: strings.fullName,
            controller: fullNameController,
            prefixIcon: Icons.person_outline_rounded,
            maxLength: 100,
            textInputAction: TextInputAction.next,
            validator: (value) {
              final name = value?.trim() ?? '';
              if (name.length < 2 || name.length > 100) {
                return strings.authInvalidName;
              }
              return null;
            },
          ),
          const SizedBox(height: 14),
          AppTextField(
            label: strings.email,
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
            autofillHints: const [AutofillHints.email],
            prefixIcon: Icons.email_outlined,
            maxLength: 256,
            textInputAction: TextInputAction.next,
            validator: (value) {
              final email = value?.trim() ?? '';
              if (email.isEmpty || email.length > 256) {
                return strings.invalidEmail;
              }
              return RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(email)
                  ? null
                  : strings.invalidEmail;
            },
          ),
          const SizedBox(height: 14),
          AppTextField(
            label: strings.teacherRequestSubject,
            controller: subjectController,
            prefixIcon: Icons.menu_book_outlined,
            maxLength: 100,
            textInputAction: TextInputAction.next,
            validator: (value) {
              final subject = value?.trim() ?? '';
              return subject.isEmpty || subject.length > 100
                  ? strings.fieldRequired
                  : null;
            },
          ),
          const SizedBox(height: 14),
          AppTextField(
            label: strings.teacherRequestNote,
            hint: strings.teacherRequestNoteOptional,
            controller: noteController,
            prefixIcon: Icons.notes_rounded,
            maxLength: 300,
            maxLines: 3,
            textInputAction: TextInputAction.newline,
          ),
          const SizedBox(height: 18),
          AppButton(
            label: strings.teacherRequestSubmit,
            variant: AppButtonVariant.primaryGradient,
            icon: Icons.mark_email_read_outlined,
            isExpanded: true,
            isLoading: isLoading,
            onPressed: isLoading ? null : onSubmit,
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: isLoading ? null : onLogin,
            child: Text(strings.teacherRequestBackToLogin),
          ),
        ],
      ),
    );
  }
}
