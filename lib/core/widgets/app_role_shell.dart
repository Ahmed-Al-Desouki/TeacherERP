import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_colors.dart';
import '../theme/app_gradients.dart';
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
    this.selfScrollingIndexes = const <int>{},
    required this.bodyBuilder,
    required this.sessionsTooltip,
    required this.onSessionsPressed,
    required this.passwordTooltip,
    required this.onPasswordPressed,
    this.destinationEnabled,
    this.onDisabledDestinationTap,
  }) : assert(destinations.length >= 2);

  final String appName;
  final String roleTitle;
  final Locale locale;
  final String languageTooltip;
  final ValueChanged<Locale> onLocaleSelected;
  final List<AppRoleDestination> destinations;
  final Set<int> selfScrollingIndexes;
  final Widget Function(
    BuildContext context,
    int selectedIndex,
    ValueChanged<int> onDestinationSelected,
  )
  bodyBuilder;
  final String sessionsTooltip;
  final VoidCallback onSessionsPressed;
  final String passwordTooltip;
  final VoidCallback onPasswordPressed;
  final bool Function(int index)? destinationEnabled;
  final VoidCallback? onDisabledDestinationTap;

  @override
  State<AppRoleShell> createState() => _AppRoleShellState();
}

class _AppRoleShellState extends State<AppRoleShell> {
  int _selectedIndex = 0;

  void _selectDestination(int index) {
    if (index < 0 || index >= widget.destinations.length) return;
    if (widget.destinationEnabled?.call(index) == false) {
      widget.onDisabledDestinationTap?.call();
      return;
    }
    if (index == _selectedIndex) return;
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = width < AppBreakpoints.tablet;
    final isTablet =
        width >= AppBreakpoints.tablet && width < AppBreakpoints.desktop;
    final colorScheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: isMobile
          ? SystemUiOverlayStyle(
              statusBarColor: AppColors.workspaceHeroStart,
              statusBarIconBrightness: Brightness.light,
              statusBarBrightness: Brightness.dark,
              systemNavigationBarColor: colorScheme.surface,
              systemNavigationBarIconBrightness: isDark
                  ? Brightness.light
                  : Brightness.dark,
            )
          : SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.surface,
        appBar: isMobile
            ? null
            : AppBar(
                toolbarHeight: 48,
                title: const SizedBox.shrink(),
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
          // The home hero is full-bleed behind the status bar; other tabs keep
          // the regular top inset.
          top: isMobile && _selectedIndex != 0,
          child: isMobile
              ? _selectedIndex == 0
                    ? SingleChildScrollView(
                        child: widget.bodyBuilder(
                          context,
                          _selectedIndex,
                          _selectDestination,
                        ),
                      )
                    : widget.bodyBuilder(
                        context,
                        _selectedIndex,
                        _selectDestination,
                      )
              : isTablet
              ? _tabletLayout(context)
              : _desktopLayout(context),
        ),
        bottomNavigationBar: isMobile ? _mobileNavigation(context) : null,
      ),
    );
  }

  Widget _content(BuildContext context) {
    final content = ResponsiveContent(
      child: widget.bodyBuilder(context, _selectedIndex, _selectDestination),
    );
    return Expanded(
      child: widget.selfScrollingIndexes.contains(_selectedIndex)
          ? content
          : SingleChildScrollView(child: content),
    );
  }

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

  Widget _mobileNavigation(BuildContext context) {
    final primaryIndex = widget.destinations.indexWhere(
      (destination) => destination.isPrimaryAction,
    );
    return Stack(
      clipBehavior: Clip.none,
      children: [
        BottomAppBar(
          height: 68,
          color: Theme.of(context).colorScheme.surface,
          surfaceTintColor: Colors.transparent,
          elevation: 8,
          shadowColor: Theme.of(
            context,
          ).colorScheme.shadow.withValues(alpha: .16),
          padding: EdgeInsets.zero,
          child: SafeArea(
            top: false,
            child: Row(
              children: [
                for (var index = 0; index < widget.destinations.length; index++)
                  if (widget.destinations[index].isPrimaryAction)
                    const SizedBox(width: 64)
                  else
                    Expanded(
                      child: _navigationItem(
                        context,
                        widget.destinations[index],
                        index,
                      ),
                    ),
              ],
            ),
          ),
        ),
        if (primaryIndex >= 0)
          Positioned(
            top: -16,
            left: 0,
            right: 0,
            child: Center(
              child: _floatingAttendanceBadge(
                context,
                widget.destinations[primaryIndex],
                primaryIndex,
              ),
            ),
          ),
      ],
    );
  }

  Widget _navigationItem(
    BuildContext context,
    AppRoleDestination destination,
    int index,
  ) {
    final selected = _selectedIndex == index;
    final color = selected
        ? Theme.of(context).colorScheme.primary
        : Theme.of(context).colorScheme.onSurfaceVariant;
    return Semantics(
      label: destination.label,
      button: true,
      selected: selected,
      child: InkWell(
        onTap: () => _selectDestination(index),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(destination.selectedIcon ?? destination.icon, color: color),
            const SizedBox(height: 4),
            Text(
              destination.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: color,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _floatingAttendanceBadge(
    BuildContext context,
    AppRoleDestination destination,
    int index,
  ) => SizedBox(
    width: 58,
    height: 58,
    child: Semantics(
      label: destination.label,
      button: true,
      selected: _selectedIndex == index,
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        elevation: 6,
        shadowColor: AppColors.primary.withValues(alpha: .35),
        clipBehavior: Clip.antiAlias,
        child: Ink(
          decoration: BoxDecoration(
            gradient: AppGradients.authHero,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white, width: 2),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () => _selectDestination(index),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.qr_code_2_rounded, color: Colors.white, size: 22),
                const SizedBox(height: 1),
                Text(
                  destination.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    height: 1,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

@immutable
class AppRoleDestination {
  const AppRoleDestination({
    required this.label,
    required this.icon,
    this.selectedIcon,
    this.isPrimaryAction = false,
    this.badgeLabel,
  });

  final String label;
  final IconData icon;
  final IconData? selectedIcon;
  final bool isPrimaryAction;
  final String? badgeLabel;
}
