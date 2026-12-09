import 'dart:ui' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:arun_portfolio/theme/app_theme.dart';

/// Adds a 60fps cursor glow, trailing ring, and click ripple over desktop
/// mouse interactions without blocking clicks, hover, or scrolling.
class MousePointerOverlay extends StatefulWidget {
  final Widget child;

  const MousePointerOverlay({super.key, required this.child});

  @override
  State<MousePointerOverlay> createState() => _MousePointerOverlayState();
}

class _MousePointerOverlayState extends State<MousePointerOverlay>
    with SingleTickerProviderStateMixin {
  final _PointerState _state = _PointerState();
  late final Ticker _ticker;
  Duration _lastElapsed = Duration.zero;

  @override
  void initState() {
    super.initState();
    _ticker = createTicker(_onTick);
  }

  @override
  void dispose() {
    _ticker.dispose();
    _state.dispose();
    super.dispose();
  }

  void _ensureTicking() {
    if (!_ticker.isActive) {
      _lastElapsed = Duration.zero;
      _ticker.start();
    }
  }

  void _onTick(Duration elapsed) {
    final dt = _lastElapsed == Duration.zero
        ? 0.016
        : ((elapsed - _lastElapsed).inMicroseconds / 1000000.0)
            .clamp(0.001, 0.05);
    _lastElapsed = elapsed;

    final needsMoreFrames = _state.step(dt);
    if (!needsMoreFrames) {
      _ticker.stop();
    }
  }

  void _handlePointerMove(PointerEvent event) {
    if (event.kind != PointerDeviceKind.mouse) return;
    _state.moveTo(event.localPosition);
    _ensureTicking();
  }

  void _handlePointerDown(PointerDownEvent event) {
    if (event.kind != PointerDeviceKind.mouse) return;
    _state.triggerClick(event.localPosition);
    _ensureTicking();
  }

  void _handlePointerUp(PointerEvent event) {
    if (event.kind != PointerDeviceKind.mouse) return;
    _state.setPressed(false);
    _ensureTicking();
  }

  void _handleExit(PointerEvent event) {
    _state.hide();
    _ensureTicking();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      opaque: false,
      onExit: _handleExit,
      child: Listener(
        behavior: HitTestBehavior.translucent,
        onPointerHover: _handlePointerMove,
        onPointerMove: _handlePointerMove,
        onPointerDown: _handlePointerDown,
        onPointerUp: _handlePointerUp,
        onPointerCancel: _handlePointerUp,
        child: Stack(
          children: [
            widget.child,
            Positioned.fill(
              child: IgnorePointer(
                child: RepaintBoundary(
                  child: CustomPaint(
                    painter: _MousePointerPainter(_state),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ClickRipple {
  final Offset position;
  double progress = 0.0;
  _ClickRipple(this.position);
}

class _PointerState extends ChangeNotifier {
  Offset _target = Offset.zero;
  Offset _ring = Offset.zero;
  bool _hasPosition = false;
  bool _visible = false;
  bool _pressed = false;
  double _opacity = 0.0;
  double _pressScale = 0.0;
  final List<_ClickRipple> _ripples = [];

  void moveTo(Offset pos) {
    _target = pos;
    if (!_hasPosition) {
      _ring = pos;
      _hasPosition = true;
    }
    _visible = true;
  }

  void triggerClick(Offset pos) {
    moveTo(pos);
    _pressed = true;
    _ripples.add(_ClickRipple(pos));
    if (_ripples.length > 4) {
      _ripples.removeAt(0);
    }
  }

  void setPressed(bool pressed) {
    _pressed = pressed;
  }

  void hide() {
    _visible = false;
    _pressed = false;
  }

  bool step(double dt) {
    var active = false;

    final targetOpacity = _visible ? 1.0 : 0.0;
    final opacityDelta = targetOpacity - _opacity;
    if (opacityDelta.abs() > 0.005) {
      _opacity += opacityDelta * (dt * 12).clamp(0.0, 1.0);
      active = true;
    } else {
      _opacity = targetOpacity;
    }

    if (_hasPosition) {
      final followFactor = (dt * 14).clamp(0.0, 1.0);
      final delta = _target - _ring;
      if (delta.distanceSquared > 0.25) {
        _ring += delta * followFactor;
        active = true;
      } else {
        _ring = _target;
      }
    }

    final targetPress = _pressed ? 1.0 : 0.0;
    final pressDelta = targetPress - _pressScale;
    if (pressDelta.abs() > 0.005) {
      _pressScale += pressDelta * (dt * 16).clamp(0.0, 1.0);
      active = true;
    } else {
      _pressScale = targetPress;
    }

    if (_ripples.isNotEmpty) {
      for (final ripple in _ripples) {
        ripple.progress += dt * 2.2;
      }
      _ripples.removeWhere((r) => r.progress >= 1.0);
      if (_ripples.isNotEmpty) {
        active = true;
      }
    }

    notifyListeners();
    return active;
  }
}

class _MousePointerPainter extends CustomPainter {
  final _PointerState state;

  _MousePointerPainter(this.state) : super(repaint: state);

  @override
  void paint(Canvas canvas, Size size) {
    if (!state._hasPosition || (state._opacity <= 0.01 && state._ripples.isEmpty)) {
      return;
    }

    // 1. Soft warm ambient spotlight around cursor
    if (state._opacity > 0.01) {
      const glowRadius = 210.0;
      final glowRect = Rect.fromCircle(
        center: state._ring,
        radius: glowRadius,
      );
      final glowPaint = Paint()
        ..shader = RadialGradient(
          colors: [
            AppColors.accent.withValues(alpha: 0.13 * state._opacity),
            AppColors.accentWarm.withValues(alpha: 0.05 * state._opacity),
            Colors.transparent,
          ],
          stops: const [0.0, 0.45, 1.0],
        ).createShader(glowRect);
      canvas.drawCircle(state._ring, glowRadius, glowPaint);

      // 2. Trailing outer ring
      final ringRadius = 16.0 - 3.5 * state._pressScale;
      final ringRect = Rect.fromCircle(
        center: state._ring,
        radius: ringRadius,
      );
      final ringPaint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6
        ..shader = LinearGradient(
          colors: [
            AppColors.accent.withValues(alpha: 0.85 * state._opacity),
            AppColors.accentWarm.withValues(alpha: 0.85 * state._opacity),
          ],
        ).createShader(ringRect);
      canvas.drawCircle(state._ring, ringRadius, ringPaint);

      // 3. Crisp inner dot tightly tracking pointer
      final dotRadius = 3.2 + 1.0 * state._pressScale;
      final dotPaint = Paint()
        ..color = Colors.white.withValues(alpha: 0.9 * state._opacity);
      canvas.drawCircle(state._target, dotRadius, dotPaint);
    }

    // 4. Tactile click ripples
    for (final ripple in state._ripples) {
      final eased = Curves.easeOut.transform(ripple.progress.clamp(0.0, 1.0));
      final radius = 12.0 + 34.0 * eased;
      final alpha = (1.0 - eased) * 0.65;
      final ripplePaint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..color = AppColors.accentWarm.withValues(alpha: alpha);
      canvas.drawCircle(ripple.position, radius, ripplePaint);
    }
  }

  @override
  bool shouldRepaint(covariant _MousePointerPainter oldDelegate) =>
      oldDelegate.state != state;
}
