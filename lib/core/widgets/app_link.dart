import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../l10n/app_localizations.dart';
import '../utils/show_snack_bar.dart';
import 'app_card.dart';

/// A consistent, tappable and copyable presentation for external links.
/// WhatsApp links receive a chat icon; other links use a generic link icon.
class AppLink extends StatelessWidget {
  const AppLink({
    super.key,
    required this.label,
    required this.url,
    this.showCard = true,
  });

  final String label;
  final String url;
  final bool showCard;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final uri = Uri.tryParse(url.trim());
    final canLaunch =
        uri != null &&
        (uri.scheme == 'http' ||
            uri.scheme == 'https' ||
            uri.scheme == 'mailto' ||
            uri.scheme == 'tel') &&
        ((uri.scheme != 'http' && uri.scheme != 'https') ||
            uri.host.isNotEmpty);
    final isWhatsApp =
        uri != null &&
        (uri.host.toLowerCase() == 'wa.me' ||
            uri.host.toLowerCase().endsWith('.whatsapp.com') ||
            uri.host.toLowerCase() == 'whatsapp.com');
    final iconColor = isWhatsApp
        ? const Color(0xFF128C7E)
        : theme.colorScheme.primary;

    final content = Row(
      children: [
        isWhatsApp
            ? FaIcon(FontAwesomeIcons.whatsapp, color: iconColor, size: 24)
            : Icon(Icons.link_rounded, color: iconColor, size: 24),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: theme.textTheme.titleSmall),
              TextButton(
                onPressed: canLaunch ? () => _open(context, uri) : null,
                style: TextButton.styleFrom(
                  alignment: AlignmentDirectional.centerStart,
                  padding: EdgeInsets.zero,
                  minimumSize: const Size(0, 40),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(
                  url,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.start,
                ),
              ),
            ],
          ),
        ),
        IconButton(
          tooltip: strings.linkCopy,
          onPressed: () => _copy(context),
          icon: const Icon(Icons.copy_rounded),
        ),
      ],
    );
    return showCard ? AppCard(child: content) : content;
  }

  Future<void> _open(BuildContext context, Uri uri) async {
    final strings = AppLocalizations.of(context)!;
    try {
      final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!opened && context.mounted) {
        showAppSnackBar(
          context,
          message: strings.linkOpenFailed,
          type: AppSnackBarType.error,
        );
      }
    } catch (_) {
      if (!context.mounted) return;
      showAppSnackBar(
        context,
        message: strings.linkOpenFailed,
        type: AppSnackBarType.error,
      );
    }
  }

  Future<void> _copy(BuildContext context) async {
    final strings = AppLocalizations.of(context)!;
    try {
      await Clipboard.setData(ClipboardData(text: url));
      if (!context.mounted) return;
      showAppSnackBar(
        context,
        message: strings.linkCopied,
        type: AppSnackBarType.success,
      );
    } catch (_) {
      if (!context.mounted) return;
      showAppSnackBar(
        context,
        message: strings.linkCopyFailed,
        type: AppSnackBarType.error,
      );
    }
  }
}
