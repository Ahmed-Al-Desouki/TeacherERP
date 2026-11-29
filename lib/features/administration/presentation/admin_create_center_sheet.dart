import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:latlong2/latlong.dart';

import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/utils/show_snack_bar.dart';
import '../../../l10n/app_localizations.dart';
import '../../centers/presentation/center_map_picker_screen.dart';
import '../domain/administration_models.dart';
import 'admin_teacher_picker_sheet.dart';
import 'administration_cubit.dart';

Future<AdminCenter?> showAdminCreateCenterSheet(
  BuildContext context, {
  String? initialOwnerId,
  String? initialOwnerName,
}) => showModalBottomSheet<AdminCenter>(
  context: context,
  isScrollControlled: true,
  showDragHandle: true,
  builder: (_) => BlocProvider.value(
    value: context.read<AdministrationCubit>(),
    child: _AdminCreateCenterSheet(
      initialOwnerId: initialOwnerId,
      initialOwnerName: initialOwnerName,
    ),
  ),
);

class _AdminCreateCenterSheet extends StatefulWidget {
  const _AdminCreateCenterSheet({this.initialOwnerId, this.initialOwnerName});

  final String? initialOwnerId;
  final String? initialOwnerName;

  @override
  State<_AdminCreateCenterSheet> createState() =>
      _AdminCreateCenterSheetState();
}

class _AdminCreateCenterSheetState extends State<_AdminCreateCenterSheet> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _address = TextEditingController();
  final _radius = TextEditingController(text: '50');
  String? _ownerId;
  String? _ownerName;
  LatLng? _point;

  @override
  void initState() {
    super.initState();
    _ownerId = widget.initialOwnerId;
    _ownerName = widget.initialOwnerName;
  }

  @override
  void dispose() {
    _name.dispose();
    _address.dispose();
    _radius.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    return SafeArea(
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(
          20,
          8,
          20,
          MediaQuery.viewInsetsOf(context).bottom + 18,
        ),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  l10n.adminCreateCenter,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 16),
                AppTextField(
                  controller: _name,
                  label: l10n.adminCenterName,
                  prefixIcon: Icons.apartment_rounded,
                  maxLength: 100,
                  validator: (value) {
                    final name = value?.trim() ?? '';
                    return name.length < 2 || name.length > 100
                        ? l10n.adminCenterNameRange
                        : null;
                  },
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: _chooseOwner,
                  icon: Icon(Icons.school_outlined, color: scheme.primary),
                  label: Text(
                    _ownerName ?? l10n.adminOwnerTeacher,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(height: 12),
                AppTextField(
                  controller: _address,
                  label: l10n.adminCenterAddress,
                  prefixIcon: Icons.location_on_outlined,
                  maxLength: 300,
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: _chooseLocation,
                  icon: Icon(
                    _point == null
                        ? Icons.map_outlined
                        : Icons.location_on_rounded,
                  ),
                  label: Text(
                    _point == null
                        ? l10n.adminSelectLocation
                        : '${_point!.latitude.toStringAsFixed(5)}, ${_point!.longitude.toStringAsFixed(5)}',
                    textDirection: _point == null ? null : TextDirection.ltr,
                  ),
                ),
                const SizedBox(height: 12),
                AppTextField(
                  controller: _radius,
                  label: l10n.adminCenterRadius,
                  helperText: l10n.adminRadiusDefault,
                  prefixIcon: Icons.radar_rounded,
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    final radius = int.tryParse(value ?? '');
                    return radius == null || radius < 10 || radius > 500
                        ? l10n.centerRadiusRange
                        : null;
                  },
                ),
                const SizedBox(height: 14),
                BlocBuilder<AdministrationCubit, AdministrationState>(
                  builder: (context, state) => Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (state.errorMessage != null) ...[
                        Text(
                          state.errorMessage!,
                          style: TextStyle(color: scheme.error),
                        ),
                        const SizedBox(height: 8),
                      ],
                      AppButton(
                        label: l10n.adminCreateCenter,
                        icon: Icons.add_business_rounded,
                        isLoading: state.busyAction == 'createCenter',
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

  Future<void> _chooseOwner() async {
    final teacher = await showAdminTeacherPicker(context);
    if (!mounted || teacher == null) return;
    setState(() {
      _ownerId = teacher.teacherId;
      _ownerName = teacher.name;
    });
  }

  Future<void> _chooseLocation() async {
    final point = await Navigator.of(context).push<LatLng>(
      MaterialPageRoute<LatLng>(
        builder: (_) => CenterMapPickerScreen(initialPoint: _point),
      ),
    );
    if (mounted && point != null) setState(() => _point = point);
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context)!;
    if (!_formKey.currentState!.validate()) return;
    if (_ownerId == null || _point == null) {
      showAppSnackBar(
        context,
        message: _ownerId == null
            ? l10n.adminChooseTeacher
            : l10n.adminLocationRequired,
        type: AppSnackBarType.warning,
      );
      return;
    }
    final result = await context.read<AdministrationCubit>().createCenter(
      name: _name.text,
      ownerUserId: _ownerId!,
      address: _address.text,
      latitude: _point!.latitude,
      longitude: _point!.longitude,
      geofenceRadiusMeters: int.parse(_radius.text),
    );
    if (mounted && result != null) Navigator.of(context).pop(result);
  }
}
