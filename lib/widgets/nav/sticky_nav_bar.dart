import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:arun_portfolio/data/portfolio_data.dart';
import 'package:arun_portfolio/theme/app_theme.dart';
import 'package:arun_portfolio/widgets/common/moving_highlight.dart';
import 'package:arun_portfolio/widgets/common/portfolio_primitives.dart';

/// Sticky frosted-glass navigation bar with active section indicator
/// and scroll progress hairline.
class StickyNavBar extends StatelessWidget {
  final ValueChanged<String> onNavigate;
  final ValueListenable<String> activeSection;
  final ValueListenable<double> scrollProgress;

  const StickyNavBar({
    super.key,
    required this.onNavigate,
    required this.activeSection,
    required this.scrollProgress,
  });

  @override
  Widget build(BuildContext context) {
    final wide = AppLayout.isWide(context);
    return RepaintBoundary(
      child: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Container(
            height: AppLayout.navBarHeight,
            decoration: const BoxDecoration(
              color: AppColors.navBackdrop,
              border: Border(bottom: BorderSide(color: AppColors.line)),
            ),
            child: Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppLayout.horizontalPadding,
                  ),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: AppLayout.maxContentWidth,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: InkWell(
                                onTap: () => onNavigate(SectionIds.top),
                                borderRadius: BorderRadius.circular(8),
                                child: const Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 4,
                                    vertical: 4,
                                  ),
                                  child: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    alignment: Alignment.centerLeft,
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        FlutterLogo(size: 26),
                                        SizedBox(width: 10),
                                        Column(
                                          mainAxisSize: MainAxisSize.min,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              PortfolioData.brandName,
                                              style: TextStyle(
                                                fontWeight: FontWeight.w800,
                                                letterSpacing: 0.5,
                                                fontSize: 16,
                                                height: 1.1,
                                              ),
                                            ),
                                            SizedBox(height: 2),
                                            BuiltWithFlutterBadge(
                                              compact: true,
                                              showLogo: false,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          if (wide)
                            ValueListenableBuilder<String>(
                              valueListenable: activeSection,
                              builder: (context, current, _) => Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  for (final item in PortfolioData.navLinks)
                                    _NavLinkButton(
                                      label: item.label,
                                      isActive: current == item.sectionId,
                                      onTap: () => onNavigate(item.sectionId),
                                    ),
                                ],
                              ),
                            ),
                          const SizedBox(width: 12),
                          _HireMeButton(
                            onTap: () => onNavigate(SectionIds.contact),
                          ),
                          if (!wide) ...[
                            const SizedBox(width: 4),
                            ValueListenableBuilder<String>(
                              valueListenable: activeSection,
                              builder: (context, current, _) =>
                                  PopupMenuButton<String>(
                                icon: const Icon(Icons.menu),
                                tooltip: 'Navigation menu',
                                color: AppColors.bgElevated,
                                onSelected: onNavigate,
                                itemBuilder: (_) => [
                                  for (final item in PortfolioData.navLinks)
                                    PopupMenuItem<String>(
                                      value: item.sectionId,
                                      child: Row(
                                        children: [
                                          Icon(
                                            Icons.circle,
                                            size: 7,
                                            color: current == item.sectionId
                                                ? AppColors.accent
                                                : Colors.transparent,
                                          ),
                                          const SizedBox(width: 8),
                                          Text(
                                            item.label,
                                            style: TextStyle(
                                              color: current == item.sectionId
                                                  ? Colors.white
                                                  : AppColors.muted,
                                              fontWeight:
                                                  current == item.sectionId
                                                      ? FontWeight.w700
                                                      : FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  height: 2,
                  child: ValueListenableBuilder<double>(
                    valueListenable: scrollProgress,
                    builder: (context, progress, _) {
                      if (progress <= 0.005) return const SizedBox.shrink();
                      return Align(
                        alignment: Alignment.centerLeft,
                        child: FractionallySizedBox(
                          widthFactor: progress.clamp(0.0, 1.0),
                          child: Container(
                            decoration: const BoxDecoration(
                              gradient: AppColors.accentGradient,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavLinkButton extends StatefulWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _NavLinkButton({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  State<_NavLinkButton> createState() => _NavLinkButtonState();
}

class _NavLinkButtonState extends State<_NavLinkButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final highlighted = widget.isActive || _hovered;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: TextButton(
        onPressed: widget.onTap,
        style: TextButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          overlayColor: AppColors.accentSoft,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              widget.label.toUpperCase(),
              style: AppTypography.navLink.copyWith(
                color: highlighted ? Colors.white : AppColors.muted,
              ),
            ),
            const SizedBox(height: 3),
            AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              height: 2,
              width: widget.isActive ? 18 : 0,
              decoration: BoxDecoration(
                color: AppColors.accent,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HireMeButton extends StatefulWidget {
  final VoidCallback onTap;
  const _HireMeButton({required this.onTap});

  @override
  State<_HireMeButton> createState() => _HireMeButtonState();
}

class _HireMeButtonState extends State<_HireMeButton>
    with SingleTickerProviderStateMixin {
  static const List<Color> _spectrumColors = [
    AppColors.accent,
    AppColors.accentWarm,
    Color(0xFF7C4DFF),
    Color(0xFFFF4D9D),
    Color(0xFF54C5F8),
    AppColors.accent,
  ];

  bool _hovered = false;
  late final AnimationController _spectrum = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 4200),
  )..repeat();

  @override
  void dispose() {
    _spectrum.dispose();
    super.dispose();
  }

  Color _sampleSpectrum(double t) {
    final scaled = (t % 1.0) * (_spectrumColors.length - 1);
    final idx = scaled.floor();
    return Color.lerp(
      _spectrumColors[idx],
      _spectrumColors[idx + 1],
      scaled - idx,
    )!;
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedScale(
        scale: _hovered ? 1.04 : 1.0,
        duration: const Duration(milliseconds: 140),
        child: RepaintBoundary(
          child: AnimatedBuilder(
            animation: _spectrum,
            builder: (context, child) {
              final t = _spectrum.value;
              final primary = _sampleSpectrum(t);
              final secondary = _sampleSpectrum(t + 0.35);
              return Container(
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(99),
                  gradient: SweepGradient(
                    colors: _spectrumColors,
                    transform: GradientRotation(t * 2 * math.pi),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: primary.withValues(alpha: _hovered ? 0.55 : 0.32),
                      blurRadius: _hovered ? 22 : 14,
                      offset: const Offset(-2, 3),
                    ),
                    BoxShadow(
                      color: secondary.withValues(alpha: _hovered ? 0.45 : 0.24),
                      blurRadius: _hovered ? 22 : 14,
                      offset: const Offset(2, 3),
                    ),
                  ],
                ),
                child: MovingHighlight(
                  borderRadius: 99,
                  child: InkWell(
                    onTap: widget.onTap,
                    borderRadius: BorderRadius.circular(99),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 21,
                        vertical: 9,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(99),
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Color.lerp(AppColors.buttonEnd, primary, 0.35)!,
                            Color.lerp(AppColors.bgElevated, secondary, 0.42)!,
                          ],
                        ),
                      ),
                      child: child,
                    ),
                  ),
                ),
              );
            },
            child: const Text(
              'Hire Me',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
