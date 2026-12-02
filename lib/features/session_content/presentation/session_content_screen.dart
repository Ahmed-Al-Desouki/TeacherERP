import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_link.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/utils/show_snack_bar.dart';
import '../../../l10n/app_localizations.dart';
import '../../schedule/domain/schedule_models.dart';
import '../domain/session_content_models.dart';
import 'session_content_cubit.dart';

class SessionContentScreen extends StatefulWidget {
  const SessionContentScreen({
    super.key,
    required this.sessionId,
    this.session,
  });

  final String sessionId;
  final ScheduleSession? session;

  @override
  State<SessionContentScreen> createState() => _SessionContentScreenState();
}

class _SessionContentScreenState extends State<SessionContentScreen> {
  static const _maxBytes = 10 * 1024 * 1024;
  static const _maxBatch = 10;
  final _picker = ImagePicker();
  final _captionController = TextEditingController();
  final List<XFile> _queue = [];
  SessionAttachmentKind _kind = SessionAttachmentKind.board;
  bool _publishOnSelect = false;
  bool _isPicking = false;

  @override
  void dispose() {
    _captionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AppScaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: Text(strings.sessionContentTitle),
      ),
      body: BlocConsumer<SessionContentCubit, SessionContentState>(
        listenWhen: (previous, current) =>
            previous.uploadError != current.uploadError ||
            previous.mutationError != current.mutationError,
        listener: (context, state) {
          final error = state.uploadError ?? state.mutationError;
          if (error == null) return;
          showAppSnackBar(
            context,
            message: error == 'SessionContent.LimitReached'
                ? strings.sessionContentLimitReached
                : error,
            type: AppSnackBarType.error,
          );
        },
        builder: (context, state) => ListView(
          padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 16, 28),
          children: [
            _SessionBanner(session: widget.session),
            const SizedBox(height: 20),
            Text(
              strings.sessionContentType,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 10),
            _KindSelector(
              selected: _kind,
              onSelected: (value) => setState(() => _kind = value),
            ),
            const SizedBox(height: 20),
            _UploadPanel(
              isPicking: _isPicking,
              publishOnSelect: _publishOnSelect,
              onPublishOnSelect: (value) =>
                  setState(() => _publishOnSelect = value),
              onGallery: () => _pickImages(ImageSource.gallery),
              onCamera: () => _pickImages(ImageSource.camera),
            ),
            if (_queue.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text(
                strings.sessionContentQueued(_queue.length),
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(height: 8),
              _QueuedImages(
                files: _queue,
                onRemove: (file) => setState(() => _queue.remove(file)),
              ),
              TextField(
                controller: _captionController,
                maxLength: 300,
                decoration: InputDecoration(
                  labelText: strings.sessionContentCaption,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 8),
              FilledButton.icon(
                onPressed: state.isUploading ? null : _uploadQueue,
                icon: state.isUploading
                    ? const SizedBox.square(
                        dimension: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.cloud_upload_outlined),
                label: Text(
                  state.isUploading
                      ? strings.sessionContentUploading
                      : strings.sessionContentUploadPublish,
                ),
              ),
            ],
            const SizedBox(height: 24),
            _PublishedAttachments(
              sessionId: widget.sessionId,
              state: state,
              onFilter: (kind) => context
                  .read<SessionContentCubit>()
                  .loadAttachments(sessionId: widget.sessionId, kind: kind),
              onDelete: _confirmDelete,
              onLoadMore: () =>
                  context.read<SessionContentCubit>().loadAttachments(
                    sessionId: widget.sessionId,
                    kind: state.kindFilter,
                    append: true,
                  ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickImages(ImageSource source) async {
    if (_isPicking) return;
    setState(() => _isPicking = true);
    try {
      final files = source == ImageSource.gallery
          ? await _picker.pickMultiImage(imageQuality: 92)
          : [
              if (await _picker.pickImage(source: source, imageQuality: 92)
                  case final file?)
                file,
            ];
      if (!mounted) return;
      var accepted = 0;
      for (final file in files) {
        if (_queue.length >= _maxBatch) break;
        final bytes = await file.length();
        final data = await file.readAsBytes();
        if (bytes > _maxBytes || !_hasAllowedSignature(data)) continue;
        if (_queue.any((item) => item.path == file.path)) continue;
        _queue.add(file);
        accepted++;
      }
      if (mounted && accepted == 0 && files.isNotEmpty) {
        showAppSnackBar(
          context,
          message: AppLocalizations.of(context)!.sessionContentInvalidImage,
          type: AppSnackBarType.warning,
        );
      }
      if (mounted) setState(() {});
      if (mounted && _publishOnSelect && accepted > 0) await _uploadQueue();
    } catch (_) {
      if (mounted) {
        showAppSnackBar(
          context,
          message: AppLocalizations.of(context)!.sessionContentPickerFailed,
          type: AppSnackBarType.error,
        );
      }
    } finally {
      if (mounted) setState(() => _isPicking = false);
    }
  }

  bool _hasAllowedSignature(List<int> bytes) =>
      bytes.length >= 12 &&
      ((bytes[0] == 0xff && bytes[1] == 0xd8 && bytes[2] == 0xff) ||
          (bytes[0] == 0x89 &&
              bytes[1] == 0x50 &&
              bytes[2] == 0x4e &&
              bytes[3] == 0x47) ||
          (String.fromCharCodes(bytes.sublist(0, 4)) == 'RIFF' &&
              String.fromCharCodes(bytes.sublist(8, 12)) == 'WEBP'));

  Future<void> _uploadQueue() async {
    final cubit = context.read<SessionContentCubit>();
    final files = List<XFile>.of(_queue);
    for (final file in files) {
      if (!mounted) return;
      final succeeded = await cubit.uploadAttachment(
        sessionId: widget.sessionId,
        upload: SessionContentUpload(
          filePath: file.path,
          fileName: file.name,
          kind: _kind,
          caption: _captionController.text,
        ),
      );
      if (!mounted) return;
      if (!succeeded) break;
      setState(() => _queue.remove(file));
    }
    if (mounted && _queue.isEmpty) _captionController.clear();
  }

  Future<void> _confirmDelete(SessionContentAttachment attachment) async {
    final strings = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(strings.sessionContentDeleteTitle),
        content: Text(strings.sessionContentDeleteBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(strings.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(strings.sessionContentDeleteAction),
          ),
        ],
      ),
    );
    if (confirmed == true && mounted) {
      await context.read<SessionContentCubit>().deleteAttachment(attachment.id);
    }
  }
}

class _SessionBanner extends StatelessWidget {
  const _SessionBanner({required this.session});
  final ScheduleSession? session;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.royalHeroStart, AppColors.royalHeroEnd],
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            backgroundColor: Color(0x33FFFFFF),
            child: Icon(Icons.school_outlined, color: Colors.white),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  session?.groupName ?? strings.sessionContentSession,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (session != null)
                  Text(
                    DateFormat.yMMMd(
                      Localizations.localeOf(context).toLanguageTag(),
                    ).add_Hm().format(session!.startTime.toLocal()),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.white70,
                    ),
                  ),
              ],
            ),
          ),
          const Icon(Icons.auto_stories_outlined, color: Colors.white),
        ],
      ),
    );
  }
}

class _KindSelector extends StatelessWidget {
  const _KindSelector({required this.selected, required this.onSelected});
  final SessionAttachmentKind selected;
  final ValueChanged<SessionAttachmentKind> onSelected;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 8,
    runSpacing: 8,
    children: SessionAttachmentKind.values
        .where(
          (kind) =>
              kind != SessionAttachmentKind.explanation &&
              kind != SessionAttachmentKind.other,
        )
        .map(
          (kind) => ChoiceChip(
            selected: selected == kind,
            avatar: Icon(_kindIcon(kind), size: 18),
            label: Text(_kindName(context, kind)),
            onSelected: (_) => onSelected(kind),
          ),
        )
        .toList(growable: false),
  );
}

IconData _kindIcon(SessionAttachmentKind kind) => switch (kind) {
  SessionAttachmentKind.board => Icons.cast_for_education_outlined,
  SessionAttachmentKind.homework => Icons.assignment_outlined,
  SessionAttachmentKind.homeworkAnswer => Icons.key_outlined,
  SessionAttachmentKind.explanation => Icons.menu_book_outlined,
  SessionAttachmentKind.other => Icons.attach_file_rounded,
};

String _kindName(BuildContext context, SessionAttachmentKind kind) {
  final strings = AppLocalizations.of(context)!;
  return switch (kind) {
    SessionAttachmentKind.board => strings.sessionContentBoard,
    SessionAttachmentKind.homework => strings.sessionContentHomework,
    SessionAttachmentKind.homeworkAnswer => strings.sessionContentAnswer,
    SessionAttachmentKind.explanation => strings.sessionContentExplanation,
    SessionAttachmentKind.other => strings.sessionContentOther,
  };
}

class _UploadPanel extends StatelessWidget {
  const _UploadPanel({
    required this.isPicking,
    required this.publishOnSelect,
    required this.onPublishOnSelect,
    required this.onGallery,
    required this.onCamera,
  });
  final bool isPicking;
  final bool publishOnSelect;
  final ValueChanged<bool> onPublishOnSelect;
  final VoidCallback onGallery;
  final VoidCallback onCamera;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 12),
            decoration: BoxDecoration(
              color: theme.colorScheme.primaryContainer.withValues(alpha: .25),
              border: Border.all(
                color: AppColors.primary.withValues(alpha: .25),
                width: 1.5,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                Icon(
                  Icons.cloud_upload_outlined,
                  size: 36,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(height: 8),
                Text(
                  strings.sessionContentDropHint,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleSmall,
                ),
                Text(
                  strings.sessionContentFileRules,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodySmall,
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  children: [
                    OutlinedButton.icon(
                      onPressed: isPicking ? null : onGallery,
                      icon: const Icon(Icons.photo_library_outlined),
                      label: Text(strings.sessionContentGallery),
                    ),
                    FilledButton.tonalIcon(
                      onPressed: isPicking ? null : onCamera,
                      icon: const Icon(Icons.camera_alt_outlined),
                      label: Text(strings.sessionContentCamera),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SwitchListTile.adaptive(
            contentPadding: EdgeInsets.zero,
            value: publishOnSelect,
            onChanged: onPublishOnSelect,
            title: Text(strings.sessionContentPublishOnSelect),
            subtitle: Text(strings.sessionContentPublishOnSelectHint),
          ),
        ],
      ),
    );
  }
}

class _QueuedImages extends StatelessWidget {
  const _QueuedImages({required this.files, required this.onRemove});
  final List<XFile> files;
  final ValueChanged<XFile> onRemove;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 10,
    runSpacing: 10,
    children: files
        .map(
          (file) => SizedBox(
            width: 92,
            height: 92,
            child: Stack(
              fit: StackFit.expand,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Image.file(File(file.path), fit: BoxFit.cover),
                ),
                PositionedDirectional(
                  top: 2,
                  end: 2,
                  child: IconButton.filledTonal(
                    visualDensity: VisualDensity.compact,
                    tooltip: AppLocalizations.of(context)!.sessionContentRemove,
                    onPressed: () => onRemove(file),
                    icon: const Icon(Icons.close_rounded, size: 18),
                  ),
                ),
              ],
            ),
          ),
        )
        .toList(growable: false),
  );
}

class _PublishedAttachments extends StatelessWidget {
  const _PublishedAttachments({
    required this.sessionId,
    required this.state,
    required this.onFilter,
    required this.onDelete,
    required this.onLoadMore,
  });
  final String sessionId;
  final SessionContentState state;
  final ValueChanged<SessionAttachmentKind?> onFilter;
  final ValueChanged<SessionContentAttachment> onDelete;
  final VoidCallback onLoadMore;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                strings.sessionContentPublished,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Text(
              '${state.sessionAttachmentCount}',
              style: theme.textTheme.labelLarge,
            ),
          ],
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<SessionAttachmentKind?>(
          initialValue: state.kindFilter,
          decoration: InputDecoration(
            labelText: strings.sessionContentFilter,
            border: const OutlineInputBorder(),
          ),
          items: [
            DropdownMenuItem(
              value: null,
              child: Text(strings.sessionContentAll),
            ),
            ...SessionAttachmentKind.values.map(
              (kind) => DropdownMenuItem(
                value: kind,
                child: Text(_kindName(context, kind)),
              ),
            ),
          ],
          onChanged: onFilter,
        ),
        const SizedBox(height: 10),
        if (state.status == SessionContentStatus.loading &&
            state.attachments.isEmpty)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: CircularProgressIndicator(),
            ),
          )
        else if (state.status == SessionContentStatus.failure &&
            state.attachments.isEmpty)
          AppCard(
            child: Column(
              children: [
                Text(state.loadError ?? strings.sessionContentLoadFailed),
                TextButton.icon(
                  onPressed: () =>
                      context.read<SessionContentCubit>().loadAttachments(
                        sessionId: sessionId,
                        kind: state.kindFilter,
                      ),
                  icon: const Icon(Icons.refresh_rounded),
                  label: Text(strings.sessionContentRetry),
                ),
              ],
            ),
          )
        else if (state.attachments.isEmpty)
          AppCard(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Text(strings.sessionContentEmpty),
              ),
            ),
          )
        else ...[
          for (final attachment in state.attachments)
            _AttachmentCard(
              attachment: attachment,
              isDeleting: state.deletingAttachmentId == attachment.id,
              onDelete: () => onDelete(attachment),
            ),
          if (state.hasMore)
            Align(
              alignment: AlignmentDirectional.center,
              child: TextButton.icon(
                onPressed: state.isLoadingMore ? null : onLoadMore,
                icon: state.isLoadingMore
                    ? const SizedBox.square(
                        dimension: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.expand_more_rounded),
                label: Text(strings.sessionContentLoadMore),
              ),
            ),
        ],
      ],
    );
  }
}

class _AttachmentCard extends StatelessWidget {
  const _AttachmentCard({
    required this.attachment,
    required this.isDeleting,
    required this.onDelete,
  });
  final SessionContentAttachment attachment;
  final bool isDeleting;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final theme = Theme.of(context);
    final size = attachment.sizeBytes < 1024 * 1024
        ? '${(attachment.sizeBytes / 1024).toStringAsFixed(0)} KB'
        : '${(attachment.sizeBytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: AppCard(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(
                  _kindIcon(attachment.kind),
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    _kindName(context, attachment.kind),
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: strings.sessionContentDeleteTitle,
                  onPressed: isDeleting ? null : onDelete,
                  icon: isDeleting
                      ? const SizedBox.square(
                          dimension: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.delete_outline_rounded),
                ),
              ],
            ),
            if (attachment.contentType.startsWith('image/')) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Image.network(
                    attachment.url,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, stackTrace) => Container(
                      color: theme.colorScheme.surfaceContainerHighest,
                      child: const Icon(Icons.broken_image_outlined, size: 40),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
            ],
            AppLink(
              label: attachment.fileName,
              url: attachment.url,
              showCard: false,
            ),
            const SizedBox(height: 4),
            Text(
              '${attachment.contentType} · $size',
              style: theme.textTheme.bodySmall,
            ),
            if (attachment.caption?.isNotEmpty == true)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  attachment.caption!,
                  style: theme.textTheme.bodyMedium,
                ),
              ),
            const SizedBox(height: 4),
            Text(
              '${attachment.uploadedByName ?? attachment.uploadedByUserId} · '
              '${DateFormat.yMMMd(locale).add_Hm().format(attachment.createdAt.toLocal())}',
              style: theme.textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
