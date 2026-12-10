import 'package:flutter/material.dart';
import 'package:arun_portfolio/data/portfolio_data.dart';
import 'package:arun_portfolio/theme/app_theme.dart';
import 'package:arun_portfolio/widgets/common/mouse_pointer_overlay.dart';
import 'package:arun_portfolio/widgets/common/moving_highlight.dart';
import 'package:arun_portfolio/widgets/common/portfolio_primitives.dart';
import 'package:arun_portfolio/widgets/common/scroll_reveal.dart';
import 'package:arun_portfolio/widgets/nav/sticky_nav_bar.dart';
import 'package:arun_portfolio/widgets/sections/about_section.dart';
import 'package:arun_portfolio/widgets/sections/contact_section.dart';
import 'package:arun_portfolio/widgets/sections/education_section.dart';
import 'package:arun_portfolio/widgets/sections/experience_section.dart';
import 'package:arun_portfolio/widgets/sections/hero_section.dart';
import 'package:arun_portfolio/widgets/sections/projects_section.dart';
import 'package:arun_portfolio/widgets/sections/showcase_section.dart';
import 'package:arun_portfolio/widgets/sections/skills_section.dart';

/// Responsive single-page application (SPA) layout with sticky top bar,
/// active section tracking, and smooth offset-aware scrolling.
class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final ScrollController _scrollController = ScrollController();
  final ValueNotifier<String> _activeSection = ValueNotifier(SectionIds.top);
  final ValueNotifier<double> _scrollProgress = ValueNotifier(0.0);

  late final Map<String, GlobalKey> _sectionKeys = {
    for (final id in SectionIds.all) id: GlobalKey(),
  };

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _activeSection.dispose();
    _scrollProgress.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    final maxExtent = position.maxScrollExtent;
    final progress = maxExtent > 0
        ? (position.pixels / maxExtent).clamp(0.0, 1.0)
        : 0.0;
    if ((progress - _scrollProgress.value).abs() > 0.002) {
      _scrollProgress.value = progress;
    }

    const triggerOffset = AppLayout.navBarHeight + 80;
    String current = SectionIds.top;
    for (final id in SectionIds.all) {
      final ctx = _sectionKeys[id]?.currentContext;
      if (ctx == null) continue;
      final renderObj = ctx.findRenderObject();
      if (renderObj is RenderBox && renderObj.hasSize) {
        final dy = renderObj.localToGlobal(Offset.zero).dy;
        if (dy <= triggerOffset) {
          current = id;
        }
      }
    }
    if (_activeSection.value != current) {
      _activeSection.value = current;
    }
  }

  Future<void> _scrollToSection(String sectionId) async {
    if (!_scrollController.hasClients) return;
    if (sectionId == SectionIds.top) {
      await _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 550),
        curve: Curves.easeInOutCubic,
      );
      return;
    }

    final targetContext = _sectionKeys[sectionId]?.currentContext;
    if (targetContext == null) return;
    final renderObject = targetContext.findRenderObject();
    if (renderObject is! RenderBox) return;

    final viewportOffset = renderObject.localToGlobal(Offset.zero).dy;
    final desiredTop = sectionId == SectionIds.about
        ? AppLayout.navBarHeight + 24
        : AppLayout.navBarHeight;
    final rawTarget =
        _scrollController.offset + viewportOffset - desiredTop;
    final clampedTarget = rawTarget.clamp(
      0.0,
      _scrollController.position.maxScrollExtent,
    );

    await _scrollController.animateTo(
      clampedTarget,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MousePointerOverlay(
        child: Stack(
          children: [
          Scrollbar(
            controller: _scrollController,
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                children: [
                  HeroSection(
                    key: _sectionKeys[SectionIds.top],
                    onNavigate: _scrollToSection,
                  ),
                  SectionWrapper(
                    key: _sectionKeys[SectionIds.about],
                    child: const ScrollReveal(child: AboutSection()),
                  ),
                  SectionWrapper(
                    key: _sectionKeys[SectionIds.work],
                    child: const ScrollReveal(child: ExperienceSection()),
                  ),
                  SectionWrapper(
                    key: _sectionKeys[SectionIds.showcase],
                    child: const ShowcaseSection(),
                  ),
                  SectionWrapper(
                    key: _sectionKeys[SectionIds.projects],
                    child: const ScrollReveal(child: ProjectsSection()),
                  ),
                  SectionWrapper(
                    key: _sectionKeys[SectionIds.skills],
                    child: const ScrollReveal(child: SkillsSection()),
                  ),
                  SectionWrapper(
                    key: _sectionKeys[SectionIds.education],
                    child: const ScrollReveal(child: EducationSection()),
                  ),
                  SectionWrapper(
                    key: _sectionKeys[SectionIds.contact],
                    child: const ScrollReveal(child: ContactSection()),
                  ),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 28,
                    ),
                    decoration: const BoxDecoration(
                      border: Border(top: BorderSide(color: AppColors.line)),
                    ),
                    child: const Column(
                      children: [
                        Text(
                          PortfolioData.footerText,
                          textAlign: TextAlign.center,
                          style: TextStyle(color: AppColors.muted, fontSize: 13),
                        ),
                        SizedBox(height: 12),
                        BuiltWithFlutterBadge(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: StickyNavBar(
              onNavigate: _scrollToSection,
              activeSection: _activeSection,
              scrollProgress: _scrollProgress,
            ),
          ),
          Positioned(
            right: 22,
            bottom: 22,
            child: ValueListenableBuilder<double>(
              valueListenable: _scrollProgress,
              builder: (context, progress, _) => _ScrollToTopButton(
                progress: progress,
                visible: progress > 0.12,
                onPressed: () => _scrollToSection(SectionIds.top),
              ),
            ),
          ),
        ],
        ),
      ),
    );
  }
}

class _ScrollToTopButton extends StatefulWidget {
  final double progress;
  final bool visible;
  final VoidCallback onPressed;

  const _ScrollToTopButton({
    required this.progress,
    required this.visible,
    required this.onPressed,
  });

  @override
  State<_ScrollToTopButton> createState() => _ScrollToTopButtonState();
}

class _ScrollToTopButtonState extends State<_ScrollToTopButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: !widget.visible,
      child: AnimatedOpacity(
        opacity: widget.visible ? 1.0 : 0.0,
        duration: const Duration(milliseconds: 220),
        child: AnimatedScale(
          scale: widget.visible ? 1.0 : 0.82,
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutBack,
          child: MouseRegion(
            cursor: SystemMouseCursors.click,
            onEnter: (_) => setState(() => _hovered = true),
            onExit: (_) => setState(() => _hovered = false),
            child: AnimatedScale(
              scale: _hovered ? 1.08 : 1.0,
              duration: const Duration(milliseconds: 150),
              curve: Curves.easeOut,
              child: Tooltip(
                message: 'Back to top',
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: _hovered
                          ? const [Color(0xFF1E90FF), AppColors.accent]
                          : const [Color(0xFF0A84FF), AppColors.buttonEnd],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.accent.withValues(
                          alpha: _hovered ? 0.62 : 0.42,
                        ),
                        blurRadius: _hovered ? 26 : 18,
                        spreadRadius: _hovered ? 2 : 0,
                        offset: const Offset(0, 4),
                      ),
                      BoxShadow(
                        color: AppColors.accentWarm.withValues(
                          alpha: _hovered ? 0.42 : 0.24,
                        ),
                        blurRadius: _hovered ? 22 : 14,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: CustomPaint(
                    foregroundPainter: _ProgressBorderPainter(
                      progress: widget.progress,
                      radius: 14,
                      highlighted: _hovered,
                    ),
                    child: MovingHighlight(
                      borderRadius: 14,
                      intensity: _hovered ? 1.25 : 0.9,
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: widget.onPressed,
                          borderRadius: BorderRadius.circular(14),
                          child: Center(
                            child: AnimatedSlide(
                              offset: _hovered
                                  ? const Offset(0, -0.09)
                                  : Offset.zero,
                              duration: const Duration(milliseconds: 150),
                              curve: Curves.easeOut,
                              child: const Icon(
                                Icons.arrow_upward_rounded,
                                color: Colors.white,
                                size: 22,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ProgressBorderPainter extends CustomPainter {
  final double progress;
  final double radius;
  final bool highlighted;

  const _ProgressBorderPainter({
    required this.progress,
    required this.radius,
    required this.highlighted,
  });

  Path _clockwiseRoundedRect(Rect rect, double r) {
    final cx = rect.center.dx;
    return Path()
      ..moveTo(cx, rect.top)
      ..lineTo(rect.right - r, rect.top)
      ..arcToPoint(Offset(rect.right, rect.top + r), radius: Radius.circular(r))
      ..lineTo(rect.right, rect.bottom - r)
      ..arcToPoint(
        Offset(rect.right - r, rect.bottom),
        radius: Radius.circular(r),
      )
      ..lineTo(rect.left + r, rect.bottom)
      ..arcToPoint(
        Offset(rect.left, rect.bottom - r),
        radius: Radius.circular(r),
      )
      ..lineTo(rect.left, rect.top + r)
      ..arcToPoint(Offset(rect.left + r, rect.top), radius: Radius.circular(r))
      ..close();
  }

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final inset = rect.deflate(1.0);
    final r = (radius - 1.0).clamp(2.0, inset.shortestSide / 2);
    final fullPath = _clockwiseRoundedRect(inset, r);

    final trackPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..color = Colors.white.withValues(alpha: highlighted ? 0.42 : 0.28);
    canvas.drawPath(fullPath, trackPaint);

    final clamped = progress.clamp(0.0, 1.0);
    if (clamped <= 0.005) return;

    final progressPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          AppColors.accentWarm,
          Color(0xFF7DF9FF),
          Colors.white,
        ],
      ).createShader(rect);

    for (final metric in fullPath.computeMetrics()) {
      final activePath = metric.extractPath(0, metric.length * clamped);
      canvas.drawPath(activePath, progressPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _ProgressBorderPainter oldDelegate) =>
      oldDelegate.progress != progress ||
      oldDelegate.radius != radius ||
      oldDelegate.highlighted != highlighted;
}
