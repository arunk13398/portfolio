import 'package:flutter/material.dart';
import 'package:arun_portfolio/data/portfolio_data.dart';
import 'package:arun_portfolio/theme/app_theme.dart';
import 'package:arun_portfolio/widgets/common/mouse_pointer_overlay.dart';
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
                    child: Column(
                      children: [
                        const Text(
                          PortfolioData.footerText,
                          textAlign: TextAlign.center,
                          style: TextStyle(color: AppColors.muted, fontSize: 13),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.cardBg,
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(color: AppColors.line),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              FlutterLogo(size: 15),
                              SizedBox(width: 8),
                              Text.rich(
                                TextSpan(
                                  children: [
                                    TextSpan(
                                      text: 'Built with ',
                                      style: TextStyle(color: AppColors.muted),
                                    ),
                                    TextSpan(
                                      text:
                                          'Flutter ${PortfolioData.builtWithFlutterVersion}',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                                style: TextStyle(fontSize: 12.5),
                              ),
                            ],
                          ),
                        ),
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
            right: 20,
            bottom: 20,
            child: ValueListenableBuilder<double>(
              valueListenable: _scrollProgress,
              builder: (context, progress, _) {
                final visible = progress > 0.12;
                return IgnorePointer(
                  ignoring: !visible,
                  child: AnimatedOpacity(
                    opacity: visible ? 1.0 : 0.0,
                    duration: const Duration(milliseconds: 200),
                    child: FloatingActionButton.small(
                      tooltip: 'Back to top',
                      backgroundColor: AppColors.bgElevated,
                      foregroundColor: AppColors.accent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: const BorderSide(color: AppColors.line),
                      ),
                      onPressed: () => _scrollToSection(SectionIds.top),
                      child: const Icon(Icons.arrow_upward_rounded),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
        ),
      ),
    );
  }
}
