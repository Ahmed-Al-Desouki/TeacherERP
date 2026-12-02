import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:smart_teacher_erp/core/widgets/app_approval_card.dart';
import 'package:smart_teacher_erp/core/widgets/app_card.dart';
import 'package:smart_teacher_erp/core/widgets/shimmer_loading.dart';
import 'package:smart_teacher_erp/core/widgets/status_badge.dart';
import 'package:smart_teacher_erp/features/finance/domain/finance_models.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';


class ReceiptApprovalCard extends StatelessWidget {
  const ReceiptApprovalCard({
    super.key,
    required this.item,
    required this.busy,
    required this.onApprove,
    required this.onReject,
    required this.confirmSwipeDismiss,
    required this.onSwipeReject,
  });

  final PendingFinanceReceipt item;
  final bool busy;
  final VoidCallback onApprove;
  final VoidCallback onReject;
  final Future<bool> Function(DismissDirection direction) confirmSwipeDismiss;
  final VoidCallback onSwipeReject;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final amount = NumberFormat.decimalPatternDigits(
      locale: locale,
      decimalDigits: 2,
    ).format(item.amount);
    return AppApprovalCard(
      itemKey: ValueKey(item.id),
      title: item.studentName,
      subtitle: '${_typeLabel(l10n, item.type)} • ${l10n.studentPaymentAmount}: $amount',
      timestamp: DateFormat.yMMMd(locale).add_jm().format(item.createdAt),
      statusLabel: l10n.studentPaymentStatusPending,
      statusTone: StatusBadgeTone.warning,
      approveLabel: l10n.teacherRequestApprove,
      rejectLabel: l10n.teacherRequestReject,
      avatarImageUrl: item.profileImageUrl,
      avatarDisplayName: item.studentName,
      mediaPreview: _ReceiptThumbnail(
        imageUrl: item.receiptImageUrl,
        onTap: () => _showReceipt(context, item.receiptImageUrl),
      ),
      isBusy: busy,
      onSwipe: true,
      confirmSwipeDismiss: confirmSwipeDismiss,
      onSwipeReject: onSwipeReject,
      onApprove: onApprove,
      onReject: onReject,
    );
  }

  String _typeLabel(AppLocalizations l10n, FinancePaymentType type) => switch (type) {
    FinancePaymentType.perSession => l10n.studentPaymentPerSession,
    FinancePaymentType.monthlySubscription => l10n.studentPaymentMonthly,
    FinancePaymentType.debtSettlement => l10n.studentPaymentDebtSettlement,
  };

  void _showReceipt(BuildContext context, String imageUrl) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => Dialog.fullscreen(
        child: SafeArea(
          child: Stack(
            children: [
              Positioned.fill(
                child: InteractiveViewer(
                  child: Center(
                    child: Image.network(
                      imageUrl,
                      fit: BoxFit.contain,
                      errorBuilder: (_, _, _) => const Icon(
                        Icons.broken_image_outlined,
                        size: 48,
                      ),
                    ),
                  ),
                ),
              ),
              Align(
                alignment: AlignmentDirectional.topEnd,
                child: IconButton(
                  tooltip: AppLocalizations.of(dialogContext)!.cancel,
                  onPressed: () => Navigator.pop(dialogContext),
                  icon: const Icon(Icons.close_rounded),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ReceiptThumbnail extends StatelessWidget {
  const _ReceiptThumbnail({required this.imageUrl, required this.onTap});

  final String imageUrl;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: AppLocalizations.of(context)!.studentPaymentReceipt,
    child: InkWell(
      onTap: onTap,
      child: Image.network(
        imageUrl,
        width: double.infinity,
        height: 140,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, progress) => progress == null
            ? child
            : const ShimmerLoading.rectangular(height: 140),
        errorBuilder: (context, error, stackTrace) => ColoredBox(
          color: Theme.of(context).colorScheme.surfaceContainerHigh,
          child: const Center(child: Icon(Icons.broken_image_outlined)),
        ),
      ),
    ),
  );
}

class ReceiptApprovalsLoading extends StatelessWidget {
  const ReceiptApprovalsLoading({super.key});

  @override
  Widget build(BuildContext context) => ListView.separated(
    physics: const NeverScrollableScrollPhysics(),
    padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 24),
    itemCount: 3,
    separatorBuilder: (_, _) => const SizedBox(height: 12),
    itemBuilder: (_, _) => const AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ShimmerLoading.circular(width: 44, height: 44),
              SizedBox(width: 12),
              Expanded(child: ShimmerLoading.rectangular(height: 18)),
            ],
          ),
          SizedBox(height: 12),
          ShimmerLoading.rectangular(height: 140),
          SizedBox(height: 12),
          ShimmerLoading.rectangular(height: 48),
        ],
      ),
    ),
  );
}

class ReceiptApprovalsLoadMore extends StatelessWidget {
  const ReceiptApprovalsLoadMore({
    super.key,
    required this.loading,
    required this.onPressed,
  });

  final bool loading;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => Center(
    child: loading
        ? const CircularProgressIndicator()
        : TextButton(
            onPressed: onPressed,
            child: Text(AppLocalizations.of(context)!.sessionContentLoadMore),
          ),
  );
}
