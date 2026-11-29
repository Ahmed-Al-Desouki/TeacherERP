import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/administration_models.dart';
import 'administration_cubit.dart';

Future<AdminTeacher?> showAdminCreateTeacherSheet(BuildContext context) =>
    showModalBottomSheet<AdminTeacher>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => BlocProvider.value(
        value: context.read<AdministrationCubit>(),
        child: const _AdminCreateTeacherSheet(),
      ),
    );

class _AdminCreateTeacherSheet extends StatefulWidget {
  const _AdminCreateTeacherSheet();

  @override
  State<_AdminCreateTeacherSheet> createState() =>
      _AdminCreateTeacherSheetState();
}

class _AdminCreateTeacherSheetState extends State<_AdminCreateTeacherSheet> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _timeZone = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _timeZone.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return SafeArea(
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(
          20,
          8,
          20,
          MediaQuery.viewInsetsOf(context).bottom + 20,
        ),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  l10n.adminCreateTeacher,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 16),
                AppTextField(
                  controller: _name,
                  label: l10n.adminTeacherFullName,
                  prefixIcon: Icons.person_outline_rounded,
                  textInputAction: TextInputAction.next,
                  maxLength: 100,
                  validator: (value) {
                    final name = value?.trim() ?? '';
                    if (name.length < 2 || name.length > 100) {
                      return l10n.adminTeacherNameRange;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                AppTextField(
                  controller: _email,
                  label: l10n.adminTeacherEmail,
                  prefixIcon: Icons.alternate_email_rounded,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  maxLength: 256,
                  validator: (value) {
                    final email = value?.trim() ?? '';
                    if (email.length > 256 ||
                        !RegExp(
                          r'^[^\s@]+@[^\s@]+\.[^\s@]+$',
                        ).hasMatch(email)) {
                      return l10n.invalidEmail;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                AppTextField(
                  controller: _timeZone,
                  label: l10n.adminTeacherTimeZone,
                  hint: l10n.adminTeacherTimeZoneHint,
                  prefixIcon: Icons.public_rounded,
                  textInputAction: TextInputAction.done,
                  maxLength: 100,
                ),
                const SizedBox(height: 12),
                BlocBuilder<AdministrationCubit, AdministrationState>(
                  builder: (context, state) => Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (state.errorMessage != null) ...[
                        Text(
                          state.errorMessage!,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.error,
                          ),
                        ),
                        const SizedBox(height: 8),
                      ],
                      AppButton(
                        label: l10n.adminCreateTeacher,
                        icon: Icons.person_add_alt_1_rounded,
                        isLoading: state.busyAction == 'createTeacher',
                        onPressed: state.busyAction != null ? null : _submit,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final teacher = await context.read<AdministrationCubit>().createTeacher(
      fullName: _name.text,
      email: _email.text,
      timeZoneId: _timeZone.text,
    );
    if (mounted && teacher != null) Navigator.of(context).pop(teacher);
  }
}
