import 'package:flutter/material.dart';

/// Reveals its child with a smooth fade and upward slide once it enters
/// the viewport, then stops listening to scroll updates.
class ScrollReveal extends StatefulWidget {
  final Widget child;
  final Duration duration;
  final double offsetY;

  const ScrollReveal({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 1100),
    this.offsetY = 34,
  });

  @override
  State<ScrollReveal> createState() => _ScrollRevealState();
}

class _ScrollRevealState extends State<ScrollReveal>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: widget.duration,
  );
  late final Animation<double> _opacity = CurvedAnimation(
    parent: _controller,
    curve: Curves.easeOutQuart,
  );
  late final Animation<Offset> _slide = Tween<Offset>(
    begin: Offset(0, widget.offsetY),
    end: Offset.zero,
  ).animate(
    CurvedAnimation(parent: _controller, curve: Curves.easeOutQuart),
  );

  ScrollPosition? _scrollPosition;
  bool _revealed = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _attachScrollListener();
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkVisibility());
  }

  @override
  void dispose() {
    _detachScrollListener();
    _controller.dispose();
    super.dispose();
  }

  void _attachScrollListener() {
    if (_revealed) return;
    final nextPosition = Scrollable.maybeOf(context)?.position;
    if (nextPosition == _scrollPosition) return;
    _detachScrollListener();
    _scrollPosition = nextPosition;
    _scrollPosition?.addListener(_checkVisibility);
  }

  void _detachScrollListener() {
    _scrollPosition?.removeListener(_checkVisibility);
    _scrollPosition = null;
  }

  void _checkVisibility() {
    if (!mounted || _revealed) return;
    final renderObj = context.findRenderObject();
    if (renderObj is! RenderBox || !renderObj.hasSize) return;

    final viewportHeight = MediaQuery.sizeOf(context).height;
    final top = renderObj.localToGlobal(Offset.zero).dy;
    if (top <= viewportHeight * 0.92) {
      _revealed = true;
      _detachScrollListener();
      _controller.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) => Opacity(
          opacity: _opacity.value,
          child: Transform.translate(
            offset: _slide.value,
            child: child,
          ),
        ),
        child: widget.child,
      ),
    );
  }
}
