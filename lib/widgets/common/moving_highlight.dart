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

/// Renders display [text] with the theme gradient and a gentle moving light
/// sweep across the letterforms.
class MovingGradientText extends StatefulWidget {
  final String text;
  final TextStyle style;

  const MovingGradientText(this.text, {super.key, required this.style});

  @override
  State<MovingGradientText> createState() => _MovingGradientTextState();
}

class _MovingGradientTextState extends State<MovingGradientText>
    with SingleTickerProviderStateMixin {
  late final AnimationController _shine = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 3600),
  )..repeat();

  @override
  void dispose() {
    _shine.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _shine,
        builder: (context, child) {
          final sweep = const Interval(
            0.0,
            0.62,
            curve: Curves.easeInOutCubic,
          ).transform(_shine.value);
          final center = -0.35 + sweep * 1.7;
          double clampStop(double v) => v.clamp(0.0, 1.0);
          return ShaderMask(
            blendMode: BlendMode.srcIn,
            shaderCallback: (bounds) => LinearGradient(
              colors: const [
                AppColors.accent,
                AppColors.accent,
                Colors.white,
                AppColors.accentWarm,
                AppColors.accentWarm,
              ],
              stops: [
                0.0,
                clampStop(center - 0.14),
                clampStop(center),
                clampStop(center + 0.16),
                1.0,
              ],
            ).createShader(Offset.zero & bounds.size),
            child: child,
          );
        },
        child: Text(widget.text, style: widget.style),
      ),
    );
  }
}
