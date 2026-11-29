import 'dart:async';

import 'package:flutter/material.dart';
import 'package:smart_teacher_erp/core/di/service_locator.dart';
import 'package:smart_teacher_erp/core/theme/app_theme.dart';
import 'package:smart_teacher_erp/core/widgets/app_button.dart';
import 'package:smart_teacher_erp/core/widgets/app_card.dart';
import 'package:smart_teacher_erp/core/widgets/app_language_selector.dart';
import 'package:smart_teacher_erp/core/widgets/app_logo.dart';
import 'package:smart_teacher_erp/core/widgets/app_scaffold.dart';
import 'package:smart_teacher_erp/core/widgets/app_text_field.dart';
import 'package:smart_teacher_erp/core/widgets/motion/app_staggered_column.dart';
import 'package:smart_teacher_erp/core/widgets/status_badge.dart';
import 'package:smart_teacher_erp/core/utils/app_locale_controller.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';

class DesignPreviewScreen extends StatefulWidget {
  const DesignPreviewScreen({super.key});

  @override
  State<DesignPreviewScreen> createState() => _DesignPreviewScreenState();
}

class _DesignPreviewScreenState extends State<DesignPreviewScreen> {
  bool _darkTheme = false;
  bool _showLoading = false;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context);
    return Theme(
      data: AppTheme.themeFor(
        _darkTheme ? Brightness.dark : Brightness.light,
        locale: locale,
      ),
      child: Builder(builder: _buildPreview),
    );
  }

  Widget _buildPreview(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final localeController = getIt<AppLocaleController>();

    return AppScaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: AppLogo(compact: true, markSize: 44, name: l10n.appName),
        actions: [
          AppLanguageSelector(
            locale: localeController.locale,
            tooltip: l10n.language,
            onSelected: (locale) =>
                unawaited(localeController.setLocale(locale)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: AppStaggeredColumn(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.designPreview, style: theme.textTheme.headlineLarge),
            const SizedBox(height: 8),
            Text(
              l10n.designPreviewDescription,
              style: theme.textTheme.bodyLarge,
            ),
            const SizedBox(height: 16),
            _themeSelector(context, l10n),
            const SizedBox(height: 24),
            _sectionTitle(context, l10n.typography),
            const SizedBox(height: 12),
            _typographyCard(context, l10n),
            const SizedBox(height: 24),
            _sectionTitle(context, l10n.components),
            const SizedBox(height: 12),
            _componentCard(context, l10n),
            const SizedBox(height: 24),
            _sectionTitle(context, l10n.buttons),
            const SizedBox(height: 12),
            _buttonExamples(l10n),
            const SizedBox(height: 24),
            _sectionTitle(context, l10n.fields),
            const SizedBox(height: 12),
            AppTextField(
              label: l10n.fullName,
              hint: l10n.previewNameHint,
              prefixIcon: Icons.person_outline,
            ),
            const SizedBox(height: 16),
            AppTextField(
              label: l10n.password,
              obscureText: true,
              prefixIcon: Icons.lock_outline,
              showObscureTooltip: l10n.showPassword,
              hideObscureTooltip: l10n.hidePassword,
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _themeSelector(BuildContext context, AppLocalizations l10n) => AppCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.designPreviewTheme,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 12),
        SegmentedButton<bool>(
          showSelectedIcon: false,
          segments: [
            ButtonSegment<bool>(
              value: false,
              label: Text(l10n.lightTheme),
              icon: const Icon(Icons.light_mode_outlined),
            ),
            ButtonSegment<bool>(
              value: true,
              label: Text(l10n.darkTheme),
              icon: const Icon(Icons.dark_mode_outlined),
            ),
          ],
          selected: {_darkTheme},
          onSelectionChanged: (selection) {
            setState(() => _darkTheme = selection.first);
          },
        ),
      ],
    ),
  );

  Widget _typographyCard(BuildContext context, AppLocalizations l10n) =>
      AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.displayStyle,
              style: Theme.of(context).textTheme.displayLarge,
            ),
            const SizedBox(height: 8),
            Text(
              l10n.headlineStyle,
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            const SizedBox(height: 8),
            Text(
              l10n.titleStyle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              l10n.bodyStyle,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      );

  Widget _componentCard(BuildContext context, AppLocalizations l10n) => AppCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.previewCardTitle,
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 8),
        Text(
          l10n.previewCardBody,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            StatusBadge(
              label: l10n.successStatus,
              tone: StatusBadgeTone.success,
            ),
            StatusBadge(
              label: l10n.pendingStatus,
              tone: StatusBadgeTone.warning,
            ),
            StatusBadge(label: l10n.errorStatus, tone: StatusBadgeTone.error),
            StatusBadge(label: l10n.infoStatus, tone: StatusBadgeTone.info),
          ],
        ),
      ],
    ),
  );

  Widget _buttonExamples(AppLocalizations l10n) => Wrap(
    spacing: 8,
    runSpacing: 8,
    children: [
      AppButton(
        label: l10n.primaryAction,
        onPressed: () => setState(() => _showLoading = !_showLoading),
        isLoading: _showLoading,
      ),
      AppButton(
        label: l10n.secondaryAction,
        onPressed: () {},
        variant: AppButtonVariant.secondary,
      ),
      AppButton(
        label: l10n.textAction,
        onPressed: () {},
        variant: AppButtonVariant.text,
      ),
      AppButton(
        label: l10n.destructiveAction,
        onPressed: () {},
        variant: AppButtonVariant.destructive,
      ),
      AppButton(
        label: l10n.disabledAction,
        onPressed: null,
        variant: AppButtonVariant.secondary,
      ),
      AppButton(
        label: l10n.toggleLoading,
        onPressed: () => setState(() => _showLoading = !_showLoading),
        variant: AppButtonVariant.text,
      ),
    ],
  );

  Widget _sectionTitle(BuildContext context, String label) =>
      Text(label, style: Theme.of(context).textTheme.titleLarge);
}
