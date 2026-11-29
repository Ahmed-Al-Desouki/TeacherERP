import 'package:flutter/material.dart';

class AppMaterialTypeSelector extends StatelessWidget {
  const AppMaterialTypeSelector({
    super.key,
    required this.selected,
    required this.boardLabel,
    required this.homeworkLabel,
    required this.answerKeyLabel,
    required this.onSelected,
  });

  final AppMaterialType selected;
  final String boardLabel;
  final String homeworkLabel;
  final String answerKeyLabel;
  final ValueChanged<AppMaterialType> onSelected;

  @override
  Widget build(BuildContext context) => SegmentedButton<AppMaterialType>(
    segments: [
      ButtonSegment(
        value: AppMaterialType.board,
        label: Text(boardLabel),
        icon: const Icon(Icons.draw_outlined),
      ),
      ButtonSegment(
        value: AppMaterialType.homework,
        label: Text(homeworkLabel),
        icon: const Icon(Icons.assignment_outlined),
      ),
      ButtonSegment(
        value: AppMaterialType.answerKey,
        label: Text(answerKeyLabel),
        icon: const Icon(Icons.fact_check_outlined),
      ),
    ],
    selected: {selected},
    showSelectedIcon: false,
    onSelectionChanged: (selection) => onSelected(selection.single),
  );
}

enum AppMaterialType { board, homework, answerKey }

class AppMultiImageDropzone extends StatelessWidget {
  const AppMultiImageDropzone({
    super.key,
    required this.title,
    required this.cameraLabel,
    required this.galleryLabel,
    required this.thumbnails,
    required this.onCameraPressed,
    required this.onGalleryPressed,
  });

  final String title;
  final String cameraLabel;
  final String galleryLabel;
  final List<AppMediaThumbnail> thumbnails;
  final VoidCallback onCameraPressed;
  final VoidCallback onGalleryPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: theme.colorScheme.outlineVariant,
          style: BorderStyle.solid,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title, style: theme.textTheme.titleMedium),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: onCameraPressed,
                  icon: const Icon(Icons.camera_alt_outlined),
                  label: Text(cameraLabel),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: onGalleryPressed,
                  icon: const Icon(Icons.photo_library_outlined),
                  label: Text(galleryLabel),
                ),
              ),
            ],
          ),
          if (thumbnails.isNotEmpty) ...[
            const SizedBox(height: 14),
            SizedBox(
              height: 84,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: thumbnails.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final item = thumbnails[index];
                  return SizedBox(
                    width: 84,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: item.preview,
                        ),
                        Align(
                          alignment: AlignmentDirectional.topEnd,
                          child: IconButton.filledTonal(
                            tooltip: item.removeLabel,
                            onPressed: item.onRemove,
                            icon: const Icon(Icons.close, size: 18),
                            visualDensity: VisualDensity.compact,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class AppMediaThumbnail {
  const AppMediaThumbnail({
    required this.preview,
    required this.removeLabel,
    required this.onRemove,
  });

  final Widget preview;
  final String removeLabel;
  final VoidCallback onRemove;
}
