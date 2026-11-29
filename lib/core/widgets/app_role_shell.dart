import 'package:flutter/material.dart';

import '../utils/responsive_helper.dart';
import 'app_language_selector.dart';
import 'app_logo.dart';

class AppRoleShell extends StatefulWidget {
  const AppRoleShell({
    super.key,
    required this.appName,
    required this.roleTitle,
    required this.locale,
    required this.languageTooltip,
    required this.onLocaleSelected,
    required this.destinations,
    required this.bodyBuilder,
    required this.sessionsTooltip,
    required this.onSessionsPressed,
    required this.passwordTooltip,
    required this.onPasswordPressed,
  }) : assert(destinations.length >= 2);

  final String appName;
  final String roleTitle;
  final Locale locale;
  final String languageTooltip;
  final ValueChanged<Locale> onLocaleSelected;
  final List<AppRoleDestination> destinations;
  final Widget Function(BuildContext context, int selectedIndex) bodyBuilder;
  final String sessionsTooltip;
  final VoidCallback onSessionsPressed;
  final String passwordTooltip;
  final VoidCallback onPasswordPressed;

  @override
  State<AppRoleShell> createState() => _AppRoleShellState();
}

class _AppRoleShellState extends State<AppRoleShell> {
  int _selectedIndex = 0;

  void _selectDestination(int index) {
    if (index < 0 || index >= widget.destinations.length) return;
    if (index == _selectedIndex) return;
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = width < AppBreakpoints.tablet;
    final isTablet =
        width >= AppBreakpoints.tablet && width < AppBreakpoints.desktop;

    return Scaffold(
      appBar: AppBar(
        title: AppLogo(compact: true, markSize: 44, name: widget.appName),
        actions: [
          IconButton(
            tooltip: widget.passwordTooltip,
            onPressed: widget.onPasswordPressed,
            icon: const Icon(Icons.lock_outline),
          ),
          IconButton(
            tooltip: widget.sessionsTooltip,
            onPressed: widget.onSessionsPressed,
            icon: const Icon(Icons.devices_outlined),
          ),
          AppLanguageSelector(
            locale: widget.locale,
            tooltip: widget.languageTooltip,
            onSelected: widget.onLocaleSelected,
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: isMobile
            ? _content(context)
            : isTablet
            ? _tabletLayout(context)
            : _desktopLayout(context),
      ),
      bottomNavigationBar: isMobile ? _mobileNavigation() : null,
    );
  }

  Widget _content(BuildContext context) => ResponsiveContent(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.only(top: 20, bottom: 16),
          child: Text(
            widget.roleTitle,
            style: Theme.of(context).textTheme.headlineLarge,
          ),
        ),
        Expanded(child: widget.bodyBuilder(context, _selectedIndex)),
      ],
    ),
  );

  Widget _tabletLayout(BuildContext context) => Row(
    children: [
      NavigationRail(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _selectDestination,
        labelType: NavigationRailLabelType.all,
        destinations: [
          for (final destination in widget.destinations)
            NavigationRailDestination(
              icon: Icon(destination.icon),
              selectedIcon: Icon(destination.selectedIcon ?? destination.icon),
              label: Text(destination.label),
            ),
        ],
      ),
      const VerticalDivider(width: 1),
      Expanded(child: _content(context)),
    ],
  );

  Widget _desktopLayout(BuildContext context) => Row(
    children: [
      SizedBox(
        width: 264,
        child: NavigationDrawer(
          selectedIndex: _selectedIndex,
          onDestinationSelected: _selectDestination,
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(20, 24, 16, 16),
              child: AppLogo(
                compact: true,
                markSize: 44,
                name: widget.appName,
                alignment: MainAxisAlignment.start,
              ),
            ),
            const Divider(),
            for (final destination in widget.destinations)
              NavigationDrawerDestination(
                icon: Icon(destination.icon),
                selectedIcon: Icon(
                  destination.selectedIcon ?? destination.icon,
                ),
                label: Text(destination.label),
              ),
          ],
        ),
      ),
      const VerticalDivider(width: 1),
      Expanded(child: _content(context)),
    ],
  );

  Widget _mobileNavigation() => NavigationBar(
    selectedIndex: _selectedIndex,
    onDestinationSelected: _selectDestination,
    destinations: [
      for (final destination in widget.destinations)
        NavigationDestination(
          icon: Icon(destination.icon),
          selectedIcon: Icon(destination.selectedIcon ?? destination.icon),
          label: destination.label,
        ),
    ],
  );
}

@immutable
class AppRoleDestination {
  const AppRoleDestination({
    required this.label,
    required this.icon,
    this.selectedIcon,
  });

  final String label;
  final IconData icon;
  final IconData? selectedIcon;
}
