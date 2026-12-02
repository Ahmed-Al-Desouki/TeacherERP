import 'package:flutter/material.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';

class AuditFilterSheet extends StatefulWidget {
  const AuditFilterSheet({super.key, this.initialTargetUserId});
  final String? initialTargetUserId;
  @override
  State<AuditFilterSheet> createState() => _AuditFilterSheetState();
}

class _AuditFilterSheetState extends State<AuditFilterSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _controller = TextEditingController(
    text: widget.initialTargetUserId,
  );
  static final _guidPattern = RegExp(
    r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$',
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return SafeArea(
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(
          20,
          12,
          20,
          20 + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.auditTargetFilter,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _controller,
                maxLength: 36,
                textDirection: TextDirection.ltr,
                decoration: InputDecoration(labelText: l10n.auditTargetId),
                validator: (value) {
                  final id = value?.trim() ?? '';
                  return id.isEmpty || _guidPattern.hasMatch(id)
                      ? null
                      : l10n.auditInvalidTargetId;
                },
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(''),
                    child: Text(l10n.auditClearFilter),
                  ),
                  const Spacer(),
                  OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(l10n.cancel),
                  ),
                  const SizedBox(width: 8),
                  FilledButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate())
                        Navigator.of(context).pop(_controller.text.trim());
                    },
                    child: Text(l10n.auditApplyFilter),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
