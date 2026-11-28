import 'package:flutter/material.dart';

abstract final class AppBreakpoints {
  static const double tablet = 600;
  static const double desktop = 1024;
  static const double formMaxWidth = 520;
  static const double contentMaxWidth = 1200;
  static const double mobilePagePadding = 16;
  static const double tabletPagePadding = 24;
}

class Responsive extends StatelessWidget {
  final Widget mobile;
  final Widget? tablet;
  final Widget? desktop;

  const Responsive({
    super.key,
    required this.mobile,
    this.tablet,
    this.desktop,
  });

  static bool isMobile(BuildContext context) =>
      MediaQuery.sizeOf(context).width < AppBreakpoints.tablet;

  static bool isTablet(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= AppBreakpoints.tablet &&
      MediaQuery.sizeOf(context).width < AppBreakpoints.desktop;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= AppBreakpoints.desktop;

  static double screenWidth(BuildContext context) =>
      MediaQuery.sizeOf(context).width;

  static double screenHeight(BuildContext context) =>
      MediaQuery.sizeOf(context).height;

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;
    if (width >= AppBreakpoints.desktop && desktop != null) {
      return desktop!;
    } else if (width >= AppBreakpoints.tablet && tablet != null) {
      return tablet!;
    } else {
      return mobile;
    }
  }
}

class ResponsiveContent extends StatelessWidget {
  final Widget child;
  final double maxWidth;

  const ResponsiveContent({
    super.key,
    required this.child,
    this.maxWidth = AppBreakpoints.contentMaxWidth,
  });

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = Responsive.isMobile(context)
        ? AppBreakpoints.mobilePagePadding
        : AppBreakpoints.tabletPagePadding;

    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Padding(
          padding: EdgeInsetsDirectional.symmetric(
            horizontal: horizontalPadding,
          ),
          child: child,
        ),
      ),
    );
  }
}
