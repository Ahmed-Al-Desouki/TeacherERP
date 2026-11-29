import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';

import '../../../core/utils/show_snack_bar.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/center_models.dart';
import 'center_map_picker_screen.dart';
import 'centers_cubit.dart';

class CenterEditorScreen extends StatefulWidget {
  const CenterEditorScreen({super.key, this.center});
  final CenterProfile? center;
  @override
  State<CenterEditorScreen> createState() => _CenterEditorScreenState();
}

class _CenterEditorScreenState extends State<CenterEditorScreen> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.center?.name ?? '');
  late final _address = TextEditingController(
    text: widget.center?.address ?? '',
  );
  late final _latitude = TextEditingController(
    text: widget.center?.latitude?.toString() ?? '',
  );
  late final _longitude = TextEditingController(
    text: widget.center?.longitude?.toString() ?? '',
  );
  late final _radius = TextEditingController(
    text: (widget.center?.geofenceRadiusMeters ?? 50).toString(),
  );
  bool _locating = false;
  bool get _hasLocation =>
      double.tryParse(_latitude.text) != null &&
      double.tryParse(_longitude.text) != null;

  @override
  void dispose() {
    _name.dispose();
    _address.dispose();
    _latitude.dispose();
    _longitude.dispose();
    _radius.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final editing = widget.center != null;
    return AppScaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: const BackButton(),
        title: Text(
          editing ? strings.centerEditTitle : strings.centerCreateTitle,
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsetsDirectional.fromSTEB(16, 18, 16, 28),
          children: [
            _field(
              _name,
              strings.centerName,
              icon: Icons.apartment_rounded,
              maxLength: 150,
              validator: (value) {
                final text = value?.trim() ?? '';
                return text.length < 2 ? strings.fieldRequired : null;
              },
            ),
            const SizedBox(height: 12),
            _field(
              _address,
              strings.centerAddressLabel,
              icon: Icons.location_on_outlined,
              maxLength: 300,
            ),
            const SizedBox(height: 12),
            _locationPicker(strings),
            _field(
              _radius,
              strings.centerRadius,
              icon: Icons.radar_rounded,
              keyboard: TextInputType.number,
              validator: (value) {
                final number = int.tryParse(value ?? '');
                return number == null || number < 10 || number > 500
                    ? strings.centerRadiusRange
                    : null;
              },
            ),
            const SizedBox(height: 22),
            BlocBuilder<CentersCubit, CentersState>(
              builder: (context, state) => FilledButton.icon(
                onPressed: state.busyAction != null ? null : _save,
                icon: state.busyAction != null
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.check_rounded),
                label: Text(
                  editing ? strings.centerEdit : strings.centerCreate,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _field(
    TextEditingController controller,
    String label, {
    required IconData icon,
    int? maxLength,
    TextInputType? keyboard,
    String? Function(String?)? validator,
  }) => Padding(
    padding: EdgeInsets.zero,
    child: AppTextField(
      controller: controller,
      label: label,
      prefixIcon: icon,
      maxLength: maxLength,
      keyboardType: keyboard,
      validator: validator,
    ),
  );

  Widget _locationPicker(AppLocalizations strings) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Row(
        children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: _chooseMapLocation,
              icon: const Icon(Icons.map_outlined),
              label: Text(strings.centerChooseMap),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: TextButton.icon(
              onPressed: _locating ? null : _useLocation,
              icon: _locating
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.my_location_rounded),
              label: Text(strings.centerUseCurrentLocation),
            ),
          ),
        ],
      ),
      Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(8, 4, 8, 8),
        child: Row(
          children: [
            Icon(
              _hasLocation ? Icons.check_circle_rounded : Icons.info_outline,
              size: 17,
              color: _hasLocation
                  ? const Color(0xff0F766E)
                  : Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            const SizedBox(width: 7),
            Expanded(
              child: Text(
                _hasLocation
                    ? '${_latitude.text}, ${_longitude.text}'
                    : strings.centerMapTapToSelect,
                textDirection: _hasLocation ? TextDirection.ltr : null,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ],
        ),
      ),
    ],
  );

  Future<void> _chooseMapLocation() async {
    final latitude = double.tryParse(_latitude.text);
    final longitude = double.tryParse(_longitude.text);
    final point = await Navigator.of(context).push<LatLng>(
      MaterialPageRoute(
        builder: (_) => CenterMapPickerScreen(
          initialPoint: latitude == null || longitude == null
              ? null
              : LatLng(latitude, longitude),
        ),
      ),
    );
    if (point == null || !mounted) return;
    setState(() {
      _latitude.text = point.latitude.toStringAsFixed(6);
      _longitude.text = point.longitude.toStringAsFixed(6);
    });
  }

  Future<void> _useLocation() async {
    final strings = AppLocalizations.of(context)!;
    setState(() => _locating = true);
    try {
      if (!await Geolocator.isLocationServiceEnabled())
        throw const LocationServiceDisabledException();
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied)
        permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        if (mounted)
          showAppSnackBar(
            context,
            message: strings.centerLocationPermission,
            type: AppSnackBarType.warning,
          );
        return;
      }
      final position = await Geolocator.getCurrentPosition();
      _latitude.text = position.latitude.toStringAsFixed(6);
      _longitude.text = position.longitude.toStringAsFixed(6);
    } catch (_) {
      if (mounted)
        showAppSnackBar(
          context,
          message: strings.centerLocationUnavailable,
          type: AppSnackBarType.error,
        );
    } finally {
      if (mounted) setState(() => _locating = false);
    }
  }

  Future<void> _save() async {
    if (_formKey.currentState?.validate() != true) return;
    final strings = AppLocalizations.of(context)!;
    final latitude = double.tryParse(_latitude.text);
    final longitude = double.tryParse(_longitude.text);
    if (latitude == null || longitude == null) {
      showAppSnackBar(
        context,
        message: strings.centerMapChooseFirst,
        type: AppSnackBarType.warning,
      );
      return;
    }
    final cubit = context.read<CentersCubit>();
    final center = widget.center;
    final request = CenterWriteRequest(
      name: _name.text,
      address: _address.text,
      latitude: latitude,
      longitude: longitude,
      geofenceRadiusMeters: int.parse(_radius.text),
    );
    if (center == null) {
      await cubit.createCenter(request);
    } else {
      await cubit.updateCenter(center.id, request);
    }
    if (!mounted) return;
    final error = cubit.state.errorMessage;
    showAppSnackBar(
      context,
      message:
          error ??
          (center == null ? strings.centerSaved : strings.centerUpdated),
      type: error == null ? AppSnackBarType.success : AppSnackBarType.error,
    );
    if (error == null) context.pop(true);
  }
}
