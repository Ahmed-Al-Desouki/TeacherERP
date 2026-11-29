import 'package:flutter/material.dart';

import 'shimmer_loading.dart';

class AppAvatar extends StatelessWidget {
  const AppAvatar({
    super.key,
    required this.semanticLabel,
    this.image,
    this.imageUrl,
    this.displayName,
    this.size = 80,
    this.showCamera = false,
    this.onTap,
  });

  final String semanticLabel;
  final ImageProvider<Object>? image;
  final String? imageUrl;
  final String? displayName;
  final double size;
  final bool showCamera;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final url = imageUrl?.trim();
    final imageProvider = image ??
        (url == null || url.isEmpty ? null : NetworkImage(url));

    return Semantics(
      label: semanticLabel,
      image: true,
      button: onTap != null,
      child: SizedBox.square(
        dimension: size,
        child: Material(
          color: Colors.transparent,
          shape: const CircleBorder(),
          child: InkWell(
            onTap: onTap,
            customBorder: const CircleBorder(),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: scheme.surface, width: 4),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.12),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: CircleAvatar(
                    radius: size / 2,
                    backgroundColor: scheme.primaryContainer,
                    child: ClipOval(
                      child: SizedBox.square(
                        dimension: size,
                        child: imageProvider == null
                            ? _AvatarFallback(
                                displayName: displayName,
                                foregroundColor: scheme.onPrimaryContainer,
                                fontSize: size * 0.32,
                              )
                            : Image(
                                image: imageProvider,
                                fit: BoxFit.cover,
                                frameBuilder: (context, child, frame, _) =>
                                    frame == null
                                        ? ShimmerLoading.circular(
                                            width: size,
                                            height: size,
                                          )
                                        : child,
                                errorBuilder: (context, error, stackTrace) =>
                                    _AvatarFallback(
                                      displayName: displayName,
                                      foregroundColor:
                                          scheme.onPrimaryContainer,
                                      fontSize: size * 0.32,
                                    ),
                              ),
                      ),
                    ),
                  ),
                ),
                if (showCamera)
                  PositionedDirectional(
                    end: -2,
                    bottom: -2,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: scheme.primary,
                        shape: BoxShape.circle,
                        border: Border.all(color: scheme.surface, width: 2),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(6),
                        child: Icon(
                          Icons.camera_alt_rounded,
                          color: scheme.onPrimary,
                          size: 16,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AvatarFallback extends StatelessWidget {
  const _AvatarFallback({
    required this.displayName,
    required this.foregroundColor,
    required this.fontSize,
  });

  final String? displayName;
  final Color foregroundColor;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    final words = (displayName ?? '').trim().split(RegExp(r'\s+'));
    final initials = words
        .where((word) => word.isNotEmpty)
        .take(2)
        .map((word) => String.fromCharCode(word.runes.first))
        .join();

    if (initials.isEmpty) {
      return Center(
        child: Icon(
          Icons.person_rounded,
          color: foregroundColor,
          size: fontSize * 1.5,
        ),
      );
    }

    return Center(
      child: Text(
        initials,
        maxLines: 1,
        style: TextStyle(
          color: foregroundColor,
          fontSize: fontSize,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
