import 'dart:math' as math;
import 'dart:ui' show ImageFilter;
import 'package:flutter/material.dart';
import 'package:arun_portfolio/theme/app_theme.dart';

/// Sweeps a periodic diagonal highlight sheen across [child] inside a
/// rounded clip without blocking taps or hover.
class MovingHighlight extends StatefulWidget {
  final Widget child;
  final double borderRadius;
  final Duration duration;
  final double intensity;

  const MovingHighlight({
    super.key,
    required this.child,
    this.borderRadius = 12,
    this.duration = const Duration(milliseconds: 3000),
    this.intensity = 1.0,
  });

  @override
  State<MovingHighlight> createState() => _MovingHighlightState();
}

class _MovingHighlightState extends State<MovingHighlight>
    with SingleTickerProviderStateMixin {
  late final AnimationController _sheen = AnimationController(
    vsync: this,
    duration: widget.duration,
  )..repeat();

  @override
  void dispose() {
    _sheen.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final k = widget.intensity.clamp(0.0, 1.5);
    return ClipRRect(
      borderRadius: BorderRadius.circular(widget.borderRadius),
      child: Stack(
        alignment: Alignment.center,
        children: [
          widget.child,
          Positioned.fill(
            child: IgnorePointer(
              child: RepaintBoundary(
                child: AnimatedBuilder(
                  animation: _sheen,
                  builder: (context, _) {
                    final sweep = const Interval(
                      0.0,
                      0.58,
                      curve: Curves.easeInOutCubic,
                    ).transform(_sheen.value);
                    final x = -1.9 + sweep * 3.8;
                    return DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment(x - 0.55, -0.7),
                          end: Alignment(x + 0.55, 0.7),
                          colors: [
                            Colors.white.withValues(alpha: 0.0),
                            AppColors.accentWarm.withValues(alpha: 0.16 * k),
                            Colors.white.withValues(alpha: 0.34 * k),
                            AppColors.accentWarm.withValues(alpha: 0.14 * k),
                            Colors.white.withValues(alpha: 0.0),
                          ],
                          stops: const [0.0, 0.34, 0.5, 0.66, 1.0],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Renders display [text] with a continuous flowing aurora gradient, a diagonal
/// specular light sweep, a layered color-matched bloom, and subtle cursor
/// spotlight interactivity on hover.
class MovingGradientText extends StatefulWidget {
  final String text;
  final TextStyle style;

  const MovingGradientText(this.text, {super.key, required this.style});

  @override
  State<MovingGradientText> createState() => _MovingGradientTextState();
}

class _MovingGradientTextState extends State<MovingGradientText>
    with TickerProviderStateMixin {
  static const int _stopCount = 25;
  static const List<Color> _auroraSpectrum = [
    Color(0xFF027DFD), // Flutter Sky
    Color(0xFF7C4DFF), // Electric Violet
    Color(0xFF54C5F8), // Flutter Light Sky
    Color(0xFF1CDAC5), // Flutter Teal
    Color(0xFF7DF9FF), // Ice Cyan
    Color(0xFF38BDF8), // Electric Sky
    Color(0xFF027DFD), // Seamless wrap
  ];

  late final AnimationController _shine = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 3800),
  )..repeat();

  late final AnimationController _hoverController = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 200),
  );

  final ValueNotifier<double> _hoverX = ValueNotifier<double>(0.5);

  @override
  void dispose() {
    _shine.dispose();
    _hoverController.dispose();
    _hoverX.dispose();
    super.dispose();
  }

  Color _sampleSpectrum(double t) {
    final wrapped = ((t % 1.0) + 1.0) % 1.0;
    final scaled = wrapped * (_auroraSpectrum.length - 1);
    final idx = scaled.floor().clamp(0, _auroraSpectrum.length - 2);
    return Color.lerp(
      _auroraSpectrum[idx],
      _auroraSpectrum[idx + 1],
      scaled - idx,
    )!;
  }

  double _gaussian(double x, double center, double width) {
    final d = (x - center) / width;
    return math.exp(-(d * d));
  }

  Shader _buildAuroraShader(
    Rect bounds, {
    required double flowPhase,
    required double sheenCenter,
    required double hoverLevel,
    required bool includeSpecular,
  }) {
    final colors = <Color>[];
    final stops = <double>[];

    for (var i = 0; i < _stopCount; i++) {
      final s = i / (_stopCount - 1);
      var color = _sampleSpectrum(s * 1.15 - flowPhase);

      if (includeSpecular) {
        final primaryGlint = _gaussian(s, sheenCenter, 0.055);
        final echoGlint = _gaussian(s, sheenCenter - 0.14, 0.04) * 0.42;
        final hoverSpot = hoverLevel > 0.01
            ? _gaussian(s, _hoverX.value, 0.13) * hoverLevel * 0.85
            : 0.0;
        final highlight =
            (primaryGlint * 0.96 + echoGlint + hoverSpot).clamp(0.0, 0.98);
        if (highlight > 0.005) {
          color = Color.lerp(color, Colors.white, highlight)!;
        }
      }

      colors.add(color);
      stops.add(s);
    }

    // Slightly expand the shader rect so anti-aliased glyph edges never clip.
    final padded = Rect.fromLTWH(
      -4,
      -4,
      bounds.width + 8,
      bounds.height + 8,
    );

    return LinearGradient(
      begin: const Alignment(-1.0, -0.5),
      end: const Alignment(1.0, 0.5),
      colors: colors,
      stops: stops,
    ).createShader(padded);
  }

  void _updateHover(Offset localPosition) {
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.hasSize || box.size.width <= 0) return;
    _hoverX.value = (localPosition.dx / box.size.width).clamp(0.0, 1.0);
  }

  Widget _maskedText({
    required Widget child,
    required double flowPhase,
    required double sheenCenter,
    required double hoverLevel,
    required bool includeSpecular,
  }) {
    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (bounds) => _buildAuroraShader(
        bounds,
        flowPhase: flowPhase,
        sheenCenter: sheenCenter,
        hoverLevel: hoverLevel,
        includeSpecular: includeSpecular,
      ),
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    final baseText = Text(
      widget.text,
      style: widget.style.copyWith(color: Colors.white),
    );
    final depthShadowText = Text(
      widget.text,
      style: widget.style.copyWith(color: const Color(0x99020917)),
    );

    return MouseRegion(
      onEnter: (e) {
        _hoverController.forward();
        _updateHover(e.localPosition);
      },
      onHover: (e) => _updateHover(e.localPosition),
      onExit: (_) => _hoverController.reverse(),
      child: RepaintBoundary(
        child: AnimatedBuilder(
          animation: Listenable.merge([_shine, _hoverController, _hoverX]),
          builder: (context, child) {
            final t = _shine.value;
            final sweep = const Interval(
              0.0,
              0.68,
              curve: Curves.easeInOutCubic,
            ).transform(t);
            final sheenCenter = -0.35 + sweep * 1.7;
            final hoverLevel = Curves.easeOut.transform(_hoverController.value);
            final sheenActive = sheenCenter >= -0.15 && sheenCenter <= 1.15
                ? (1.0 - ((sheenCenter - 0.5).abs() / 0.65)).clamp(0.0, 1.0)
                : 0.0;

            return Transform.scale(
              scale: 1.0 + 0.018 * hoverLevel,
              alignment: Alignment.centerLeft,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  // Soft, wide color-matched aurora aura behind the letters.
                  IgnorePointer(
                    child: Opacity(
                      opacity: 0.28 + 0.14 * sheenActive + 0.20 * hoverLevel,
                      child: ImageFiltered(
                        imageFilter: ImageFilter.blur(sigmaX: 22, sigmaY: 18),
                        child: _maskedText(
                          child: child!,
                          flowPhase: t,
                          sheenCenter: sheenCenter,
                          hoverLevel: hoverLevel,
                          includeSpecular: false,
                        ),
                      ),
                    ),
                  ),
                  // Crisp dark 3D elevation shadow beneath the letterforms.
                  IgnorePointer(
                    child: Transform.translate(
                      offset: Offset(0, 3 + 1.5 * hoverLevel),
                      child: depthShadowText,
                    ),
                  ),
                  // Razor-sharp foreground letterforms with rich prism sweep.
                  _maskedText(
                    child: child,
                    flowPhase: t,
                    sheenCenter: sheenCenter,
                    hoverLevel: hoverLevel,
                    includeSpecular: true,
                  ),
                  // Delicate 4-point specular star flares synced to the light sweep.
                  Positioned.fill(
                    child: IgnorePointer(
                      child: CustomPaint(
                        painter: _SparkleFlaresPainter(
                          sheenCenter: sheenCenter,
                          hoverLevel: hoverLevel,
                          hoverX: _hoverX.value,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
          child: baseText,
        ),
      ),
    );
  }
}

class _SparkleFlaresPainter extends CustomPainter {
  final double sheenCenter;
  final double hoverLevel;
  final double hoverX;

  const _SparkleFlaresPainter({
    required this.sheenCenter,
    required this.hoverLevel,
    required this.hoverX,
  });

  static const List<({double x, double y, double heightRatio})> _flares = [
    (x: 0.22, y: 0.18, heightRatio: 0.17),
    (x: 0.58, y: 0.78, heightRatio: 0.14),
    (x: 0.84, y: 0.20, heightRatio: 0.18),
  ];

  void _drawStar(Canvas canvas, Offset center, double radius, double alpha) {
    if (alpha <= 0.02 || radius <= 0.5) return;

    final haloPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          Colors.white.withValues(alpha: 0.55 * alpha),
          AppColors.accentWarm.withValues(alpha: 0.28 * alpha),
          Colors.transparent,
        ],
      ).createShader(Rect.fromCircle(center: center, radius: radius * 1.4));
    canvas.drawCircle(center, radius * 1.4, haloPaint);

    final inner = radius * 0.18;
    final star = Path()
      ..moveTo(center.dx, center.dy - radius)
      ..quadraticBezierTo(center.dx, center.dy, center.dx + radius, center.dy)
      ..quadraticBezierTo(center.dx, center.dy, center.dx, center.dy + radius)
      ..quadraticBezierTo(center.dx, center.dy, center.dx - radius, center.dy)
      ..quadraticBezierTo(center.dx, center.dy, center.dx, center.dy - radius)
      ..close();

    final starPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.92 * alpha);
    canvas.drawPath(star, starPaint);

    canvas.drawCircle(
      center,
      inner,
      Paint()..color = Colors.white.withValues(alpha: alpha),
    );
  }

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;

    for (final flare in _flares) {
      final dist = (flare.x - sheenCenter) / 0.11;
      final sweepIntensity = math.exp(-(dist * dist));
      final hoverDist = (flare.x - hoverX) / 0.16;
      final hoverIntensity =
          hoverLevel * math.exp(-(hoverDist * hoverDist)) * 0.85;
      final alpha = math.max(sweepIntensity, hoverIntensity).clamp(0.0, 1.0);
      final scale = 0.45 + 0.55 * alpha;
      final radius = (size.height * flare.heightRatio).clamp(5.0, 14.0);
      _drawStar(
        canvas,
        Offset(size.width * flare.x, size.height * flare.y),
        radius * scale,
        alpha,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _SparkleFlaresPainter oldDelegate) =>
      oldDelegate.sheenCenter != sheenCenter ||
      oldDelegate.hoverLevel != hoverLevel ||
      oldDelegate.hoverX != hoverX;
}
