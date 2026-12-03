import 'package:flutter/material.dart';
import 'package:smart_teacher_erp/core/widgets/app_button.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';
import 'package:webview_flutter/webview_flutter.dart';

class StudentPaymobCheckoutScreen extends StatefulWidget {
  const StudentPaymobCheckoutScreen({
    super.key,
    required this.checkoutUri,
    required this.returnUri,
  });

  final Uri checkoutUri;
  final Uri returnUri;

  @override
  State<StudentPaymobCheckoutScreen> createState() =>
      _StudentPaymobCheckoutScreenState();
}

class _StudentPaymobCheckoutScreenState
    extends State<StudentPaymobCheckoutScreen> {
  late final WebViewController _controller;
  int _progress = 0;
  bool _loadFailed = false;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (progress) {
            if (mounted) setState(() => _progress = progress);
          },
          onPageStarted: (_) {
            if (mounted) setState(() => _loadFailed = false);
          },
          onPageFinished: (_) {
            if (mounted) setState(() => _progress = 100);
          },
          onWebResourceError: (error) {
            if (error.isForMainFrame == true && mounted) {
              setState(() => _loadFailed = true);
            }
          },
          onNavigationRequest: (request) {
            final uri = Uri.tryParse(request.url);
            if (uri == null) return NavigationDecision.prevent;
            if (_isReturnUri(uri)) {
              Navigator.of(context).pop(true);
              return NavigationDecision.prevent;
            }
            return uri.scheme == 'https'
                ? NavigationDecision.navigate
                : NavigationDecision.prevent;
          },
        ),
      )
      ..loadRequest(widget.checkoutUri);
  }

  bool _isReturnUri(Uri candidate) {
    final expected = widget.returnUri;
    return candidate.scheme == expected.scheme &&
        candidate.host == expected.host &&
        candidate.port == expected.port &&
        candidate.path == expected.path;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: Text(l10n.studentPaymentPaymob),
      ),
      body: Column(
        children: [
          if (_progress < 100 && !_loadFailed)
            LinearProgressIndicator(value: _progress / 100),
          Expanded(
            child: _loadFailed
                ? _LoadError(
                    message: l10n.studentPaymentPaymobOpenFailed,
                    retryLabel: l10n.workspaceRetry,
                    onRetry: () {
                      setState(() {
                        _loadFailed = false;
                        _progress = 0;
                      });
                      _controller.loadRequest(widget.checkoutUri);
                    },
                  )
                : WebViewWidget(controller: _controller),
          ),
        ],
      ),
    );
  }
}

class _LoadError extends StatelessWidget {
  const _LoadError({
    required this.message,
    required this.retryLabel,
    required this.onRetry,
  });

  final String message;
  final String retryLabel;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.cloud_off_outlined,
            size: 44,
            color: Theme.of(context).colorScheme.error,
          ),
          const SizedBox(height: 12),
          Text(message, textAlign: TextAlign.center),
          const SizedBox(height: 16),
          AppButton(label: retryLabel, onPressed: onRetry),
        ],
      ),
    ),
  );
}
