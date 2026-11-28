import 'package:flutter/material.dart';

class AppStaggeredColumn extends StatefulWidget {
  const AppStaggeredColumn({
    super.key,
    required this.children,
    this.duration = const Duration(milliseconds: 260),
    this.staggerDelay = const Duration(milliseconds: 55),
    this.crossAxisAlignment = CrossAxisAlignment.stretch,
    this.mainAxisSize = MainAxisSize.min,
  }) : assert(duration > Duration.zero),
       assert(staggerDelay >= Duration.zero);

  final List<Widget> children;
  final Duration duration;
  final Duration staggerDelay;
  final CrossAxisAlignment crossAxisAlignment;
  final MainAxisSize mainAxisSize;

  @override
  State<AppStaggeredColumn> createState() => _AppStaggeredColumnState();
}

class _AppStaggeredColumnState extends State<AppStaggeredColumn>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _hasStarted = false;

  Duration get _totalDuration => Duration(
    milliseconds:
        widget.duration.inMilliseconds +
        widget.staggerDelay.inMilliseconds *
            (widget.children.isEmpty ? 0 : widget.children.length - 1),
  );

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: _totalDuration);
  }

  @override
  void didUpdateWidget(covariant AppStaggeredColumn oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.children.length != widget.children.length ||
        oldWidget.duration != widget.duration ||
        oldWidget.staggerDelay != widget.staggerDelay) {
      _controller
        ..duration = _totalDuration
        ..reset();
      _hasStarted = false;
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.of(context).disableAnimations && _controller.isAnimating) {
      _controller.stop();
      _hasStarted = false;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final disabled = MediaQuery.of(context).disableAnimations;
    if (disabled) {
      return Column(
        crossAxisAlignment: widget.crossAxisAlignment,
        mainAxisSize: widget.mainAxisSize,
        children: widget.children,
      );
    }

    if (!_hasStarted && widget.children.isNotEmpty) {
      _hasStarted = true;
      _controller.forward();
    }
    if (widget.children.isEmpty) return const SizedBox.shrink();

    final totalMs = _totalDuration.inMilliseconds;
    return Column(
      crossAxisAlignment: widget.crossAxisAlignment,
      mainAxisSize: widget.mainAxisSize,
      children: [
        for (var index = 0; index < widget.children.length; index++)
          _buildChild(index, totalMs),
      ],
    );
  }

  Widget _buildChild(int index, int totalMs) {
    final startMs = widget.staggerDelay.inMilliseconds * index;
    final endMs = (startMs + widget.duration.inMilliseconds).clamp(0, totalMs);
    final animation = CurvedAnimation(
      parent: _controller,
      curve: Interval(
        startMs / totalMs,
        endMs / totalMs,
        curve: Curves.easeOutCubic,
      ),
    );

    return FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, .04),
          end: Offset.zero,
        ).animate(animation),
        child: widget.children[index],
      ),
    );
  }
}
