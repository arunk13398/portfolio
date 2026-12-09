import 'dart:ui';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:arun_portfolio/data/portfolio_data.dart';
import 'package:arun_portfolio/theme/app_theme.dart';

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
                          InkWell(
                            onTap: () => onNavigate(SectionIds.top),
                            borderRadius: BorderRadius.circular(8),
                            child: const Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 4,
                                vertical: 6,
                              ),
                              child: Row(
                                children: [
                                  FlutterLogo(size: 26),
                                  SizedBox(width: 10),
                                  Text(
                                    PortfolioData.brandName,
                                    style: TextStyle(
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: 0.5,
                                      fontSize: 16,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const Spacer(),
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
  bool _hovered = false;
  late final AnimationController _sheen = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2800),
  )..repeat();

  @override
  void dispose() {
    _sheen.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedScale(
        scale: _hovered ? 1.03 : 1.0,
        duration: const Duration(milliseconds: 140),
        child: InkWell(
          onTap: widget.onTap,
          borderRadius: BorderRadius.circular(99),
          child: AnimatedBuilder(
            animation: _sheen,
            builder: (context, child) {
              final sweep = const Interval(
                0.0,
                0.58,
                curve: Curves.easeInOutCubic,
              ).transform(_sheen.value);
              final sheenX = -1.9 + sweep * 3.8;
              final glowStrength =
                  _hovered ? 0.58 : (0.28 + 0.14 * (1.0 - (sweep - 0.5).abs() * 2));

              return Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(99),
                  gradient: AppColors.pillGradient,
                  border: Border.all(
                    color: Colors.white.withValues(alpha: _hovered ? 0.35 : 0.16),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.accent.withValues(
                        alpha: glowStrength.clamp(0.22, 0.65),
                      ),
                      blurRadius: _hovered ? 22 : 14,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(99),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Positioned.fill(
                        child: IgnorePointer(
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment(sheenX - 0.55, -0.7),
                                end: Alignment(sheenX + 0.55, 0.7),
                                colors: [
                                  Colors.white.withValues(alpha: 0.0),
                                  AppColors.accentWarm.withValues(alpha: 0.22),
                                  Colors.white.withValues(alpha: 0.48),
                                  AppColors.accentWarm.withValues(alpha: 0.18),
                                  Colors.white.withValues(alpha: 0.0),
                                ],
                                stops: const [0.0, 0.34, 0.5, 0.66, 1.0],
                              ),
                            ),
                          ),
                        ),
                      ),
                      child!,
                    ],
                  ),
                ),
              );
            },
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 22, vertical: 10),
              child: Text(
                'Hire Me',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
