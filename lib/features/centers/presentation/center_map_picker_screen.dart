import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../../../core/widgets/app_scaffold.dart';
import '../../../l10n/app_localizations.dart';

class CenterMapPickerScreen extends StatefulWidget {
  const CenterMapPickerScreen({super.key, this.initialPoint});

  final LatLng? initialPoint;

  @override
  State<CenterMapPickerScreen> createState() => _CenterMapPickerScreenState();
}

class _CenterMapPickerScreenState extends State<CenterMapPickerScreen> {
  static const _cairo = LatLng(30.0444, 31.2357);
  late LatLng _selected = widget.initialPoint ?? _cairo;
  bool _hasSelection = false;

  @override
  void initState() {
    super.initState();
    _hasSelection = widget.initialPoint != null;
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return AppScaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: const BackButton(),
        title: Text(strings.centerMapTitle),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 16, 12),
            child: Row(
              children: [
                const Icon(Icons.touch_app_rounded, color: Color(0xff1E40AF)),
                const SizedBox(width: 9),
                Expanded(child: Text(strings.centerMapInstructions)),
              ],
            ),
          ),
          Expanded(
            child: FlutterMap(
              options: MapOptions(
                initialCenter: _selected,
                initialZoom: 15,
                minZoom: 3,
                maxZoom: 19,
                onTap: (_, point) => setState(() {
                  _selected = point;
                  _hasSelection = true;
                }),
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.smartteacher.smart_teacher_erp',
                  maxNativeZoom: 19,
                ),
                if (_hasSelection)
                  MarkerLayer(
                    markers: [
                      Marker(
                        point: _selected,
                        width: 48,
                        height: 52,
                        child: const Icon(
                          Icons.location_pin,
                          size: 48,
                          color: Color(0xff0F766E),
                          shadows: [
                            Shadow(color: Colors.black26, blurRadius: 5),
                          ],
                        ),
                      ),
                    ],
                  ),
                SimpleAttributionWidget(
                  alignment: Alignment.bottomRight,
                  backgroundColor: theme.colorScheme.surface.withValues(
                    alpha: .92,
                  ),
                  source: Text(
                    strings.centerMapAttribution,
                    style: theme.textTheme.labelSmall,
                  ),
                ),
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 16, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    _hasSelection
                        ? '${_selected.latitude.toStringAsFixed(6)}, ${_selected.longitude.toStringAsFixed(6)}'
                        : strings.centerMapTapToSelect,
                    textAlign: TextAlign.center,
                    textDirection: TextDirection.ltr,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 10),
                  FilledButton.icon(
                    onPressed: _hasSelection
                        ? () => Navigator.of(context).pop(_selected)
                        : null,
                    icon: const Icon(Icons.check_rounded),
                    label: Text(strings.centerMapConfirm),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
