import 'dart:async';
import 'package:flutter/material.dart';
import 'package:arun_portfolio/data/portfolio_data.dart';
import 'package:arun_portfolio/theme/app_theme.dart';
import 'package:arun_portfolio/utils/url_helper.dart';
import 'package:arun_portfolio/widgets/common/moving_highlight.dart';
import 'package:arun_portfolio/widgets/common/portfolio_primitives.dart';

/// Above-the-fold hero section with staggered entrance animations, headline
/// copy, CTAs, interactive character, and quick-jump highlight cards.
class HeroSection extends StatefulWidget {
  final ValueChanged<String> onNavigate;

  const HeroSection({super.key, required this.onNavigate});

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with SingleTickerProviderStateMixin {
  late final AnimationController _entrance = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2400),
  )..forward();

  @override
  void dispose() {
    _entrance.dispose();
    super.dispose();
  }

  Widget _stagger({
    required double start,
    required double end,
    required Offset offset,
    double beginScale = 1.0,
    required Widget child,
  }) {
    final curve = CurvedAnimation(
      parent: _entrance,
      curve: Interval(start, end, curve: Curves.easeOutQuart),
    );
    return AnimatedBuilder(
      animation: curve,
      builder: (context, inner) {
        final t = curve.value;
        final scale = beginScale + (1.0 - beginScale) * t;
        return Opacity(
          opacity: t,
          child: Transform.translate(
            offset: offset * (1.0 - t),
            child: beginScale == 1.0
                ? inner
                : Transform.scale(scale: scale, child: inner),
          ),
        );
      },
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    final wide = AppLayout.isWide(context);
    final headlineStyle = AppTypography.heroHeadline(wide);

    final copy = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _stagger(
          start: 0.14,
          end: 0.52,
          offset: const Offset(0, 22),
          child: const Text(
            PortfolioData.heroGreeting,
            style: AppTypography.eyebrow,
          ),
        ),
        const SizedBox(height: 14),
        _stagger(
          start: 0.22,
          end: 0.64,
          offset: const Offset(0, 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(PortfolioData.heroLine1.trimRight(), style: headlineStyle),
              MovingGradientText(
                PortfolioData.heroLine2.trimRight(),
                style: headlineStyle,
              ),
              Text(PortfolioData.heroLine3, style: headlineStyle),
            ],
          ),
        ),
        const SizedBox(height: 18),
        _stagger(
          start: 0.34,
          end: 0.76,
          offset: const Offset(0, 24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: const Text(
              PortfolioData.heroSubtitle,
              style: AppTypography.lead,
            ),
          ),
        ),
        const SizedBox(height: 30),
        _stagger(
          start: 0.46,
          end: 0.88,
          offset: const Offset(0, 22),
          child: Wrap(
            spacing: 14,
            runSpacing: 14,
            children: [
              const ResumeDownloadButton(),
              GradButton(
                PortfolioData.heroSecondaryCta,
                () => openExternalUrl(PortfolioLinks.linkedinUrl),
                outline: true,
              ),
            ],
          ),
        ),
      ],
    );

    final highlightStep = PortfolioData.heroHighlights.length > 1
        ? 0.24 / (PortfolioData.heroHighlights.length - 1)
        : 0.0;

    final highlights = Column(
      children: [
        for (var i = 0; i < PortfolioData.heroHighlights.length; i++)
          _stagger(
            start: 0.46 + i * highlightStep,
            end: 0.76 + i * highlightStep,
            offset: const Offset(28, 0),
            child: Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: _HeroHighlightCard(
                item: PortfolioData.heroHighlights[i],
                onTap: () => widget.onNavigate(
                  PortfolioData.heroHighlights[i].targetSection,
                ),
              ),
            ),
          ),
      ],
    );

    final characterStage = _stagger(
      start: 0.20,
      end: 0.82,
      offset: const Offset(0, 34),
      beginScale: 0.94,
      child: const TiltCharacter(),
    );

    return Container(
      width: double.infinity,
      clipBehavior: Clip.hardEdge,
      decoration: const BoxDecoration(gradient: AppColors.heroRadial),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned.fill(
            child: IgnorePointer(
              child: RepaintBoundary(
                child: HeroFlutterBackdrop(wide: wide),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(
              AppLayout.horizontalPadding,
              AppLayout.navBarHeight + 30,
              AppLayout.horizontalPadding,
              wide ? 0 : 40,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: AppLayout.maxContentWidth,
                ),
                child: wide
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Expanded(
                            flex: 11,
                            child: Padding(
                              padding: const EdgeInsets.only(bottom: 100),
                              child: copy,
                            ),
                          ),
                          Expanded(
                            flex: 10,
                            child: SizedBox(
                              height: 650,
                              child: characterStage,
                            ),
                          ),
                          Expanded(
                            flex: 6,
                            child: Padding(
                              padding: const EdgeInsets.only(
                                bottom: 80,
                                left: 10,
                              ),
                              child: highlights,
                            ),
                          ),
                        ],
                      )
                    : Column(
                        children: [
                          copy,
                          SizedBox(height: 420, child: characterStage),
                          highlights,
                        ],
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroHighlightCard extends StatefulWidget {
  final HeroHighlightItem item;
  final VoidCallback onTap;

  const _HeroHighlightCard({required this.item, required this.onTap});

  @override
  State<_HeroHighlightCard> createState() => _HeroHighlightCardState();
}

class _HeroHighlightCardState extends State<_HeroHighlightCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedScale(
        scale: _hovered ? 1.03 : 1.0,
        duration: const Duration(milliseconds: 150),
        curve: Curves.easeOut,
        child: GlassCard(
          radius: 14,
          padding: const EdgeInsets.all(14),
          onTap: widget.onTap,
          hoverHighlight: true,
          hoverBorderColor: AppColors.accentWarm.withValues(alpha: 0.75),
          child: Row(
            children: [
              IconTile(
                widget.item.icon,
                size: 44,
                highlighted: _hovered,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 150),
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                    height: 1.35,
                    color: _hovered ? Colors.white : const Color(0xFFE6EEF8),
                  ),
                  child: Text(widget.item.label),
                ),
              ),
              AnimatedOpacity(
                opacity: _hovered ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 150),
                child: const Icon(
                  Icons.arrow_forward_rounded,
                  size: 16,
                  color: AppColors.accentWarm,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Subtle architectural Flutter vector logo backdrop with gentle ambient motion.
class HeroFlutterBackdrop extends StatefulWidget {
  final bool wide;

  const HeroFlutterBackdrop({super.key, required this.wide});

  @override
  State<HeroFlutterBackdrop> createState() => _HeroFlutterBackdropState();
}

class _HeroFlutterBackdropState extends State<HeroFlutterBackdrop>
    with SingleTickerProviderStateMixin {
  late final AnimationController _float = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 6500),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _float.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final wide = widget.wide;
    return AnimatedBuilder(
      animation: _float,
      builder: (context, _) {
        final wave = Curves.easeInOut.transform(_float.value);
        return Stack(
          children: [
            // Main luminous Flutter mark behind the character / hero center-right
            Align(
              alignment: wide
                  ? const Alignment(0.18, 0.12)
                  : const Alignment(0.0, 0.18),
              child: Transform.translate(
                offset: Offset(0, -10 * (wave - 0.5)),
                child: Transform.rotate(
                  angle: -0.08 + 0.03 * (wave - 0.5),
                  child: Container(
                    width: wide ? 440 : 280,
                    height: wide ? 440 : 280,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          AppColors.accent.withValues(alpha: 0.16),
                          Colors.transparent,
                        ],
                      ),
                    ),
                    child: Center(
                      child: CustomPaint(
                        size: Size(wide ? 290 : 190, wide ? 355 : 232),
                        painter: const _FlutterMarkPainter(opacity: 0.14),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            // Secondary subtle watermark on the top-left behind the headline
            Positioned(
              top: (wide ? 96 : 84) + 6 * (wave - 0.5),
              left: wide ? 48 : -24,
              child: Transform.rotate(
                angle: 0.18 - 0.02 * (wave - 0.5),
                child: CustomPaint(
                  size: Size(wide ? 120 : 88, wide ? 146 : 108),
                  painter: const _FlutterMarkPainter(opacity: 0.055),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _FlutterMarkPainter extends CustomPainter {
  final double opacity;

  const _FlutterMarkPainter({required this.opacity});

  @override
  void paint(Canvas canvas, Size size) {
    final sx = size.width / 166.0;
    final sy = size.height / 202.0;
    Offset pt(double x, double y) => Offset(x * sx, y * sy);

    final skyPaint = Paint()
      ..color = const Color(0xFF54C5F8).withValues(alpha: opacity);
    final midBluePaint = Paint()
      ..color = const Color(0xFF027DFD).withValues(alpha: opacity * 1.1);
    final deepBluePaint = Paint()
      ..color = const Color(0xFF0553B1).withValues(alpha: opacity * 1.25);

    // Upper diagonal bar
    final topBar = Path()
      ..moveTo(pt(100, 0).dx, pt(100, 0).dy)
      ..lineTo(pt(162, 0).dx, pt(162, 0).dy)
      ..lineTo(pt(31, 131).dx, pt(31, 131).dy)
      ..lineTo(pt(0, 100).dx, pt(0, 100).dy)
      ..close();
    canvas.drawPath(topBar, skyPaint);

    // Middle-lower chevron bar
    final lowerBar = Path()
      ..moveTo(pt(100, 93).dx, pt(100, 93).dy)
      ..lineTo(pt(162, 93).dx, pt(162, 93).dy)
      ..lineTo(pt(77.5, 177.5).dx, pt(77.5, 177.5).dy)
      ..lineTo(pt(46.5, 146.5).dx, pt(46.5, 146.5).dy)
      ..close();
    canvas.drawPath(lowerBar, skyPaint);

    // Bottom-right wing
    final bottomWing = Path()
      ..moveTo(pt(77.5, 177.5).dx, pt(77.5, 177.5).dy)
      ..lineTo(pt(108.5, 146.5).dx, pt(108.5, 146.5).dy)
      ..lineTo(pt(164, 202).dx, pt(164, 202).dy)
      ..lineTo(pt(102, 202).dx, pt(102, 202).dy)
      ..close();
    canvas.drawPath(bottomWing, deepBluePaint);

    // Overlapping diamond highlight
    final overlapDiamond = Path()
      ..moveTo(pt(77.5, 115.5).dx, pt(77.5, 115.5).dy)
      ..lineTo(pt(108.5, 146.5).dx, pt(108.5, 146.5).dy)
      ..lineTo(pt(77.5, 177.5).dx, pt(77.5, 177.5).dy)
      ..lineTo(pt(46.5, 146.5).dx, pt(46.5, 146.5).dy)
      ..close();
    canvas.drawPath(overlapDiamond, midBluePaint);
  }

  @override
  bool shouldRepaint(covariant _FlutterMarkPainter oldDelegate) =>
      oldDelegate.opacity != opacity;
}

enum ResumeFormat { pdf, word }

/// Split resume CTA button that defaults to PDF navigation and lets visitors
/// download either PDF or Word (.docx) format.
class ResumeDownloadButton extends StatefulWidget {
  const ResumeDownloadButton({super.key});

  @override
  State<ResumeDownloadButton> createState() => _ResumeDownloadButtonState();
}

class _ResumeDownloadButtonState extends State<ResumeDownloadButton> {
  ResumeFormat _format = ResumeFormat.pdf;
  bool _hovered = false;

  String get _formatTag => _format == ResumeFormat.pdf ? 'PDF' : 'DOCX';

  String _urlFor(ResumeFormat format) => format == ResumeFormat.pdf
      ? PortfolioLinks.resumePdfUrl
      : PortfolioLinks.resumeWordUrl;

  void _triggerDownload(ResumeFormat format) {
    setState(() => _format = format);
    openExternalUrl(_urlFor(format));
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedScale(
        scale: _hovered ? 1.02 : 1.0,
        duration: const Duration(milliseconds: 140),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: AppColors.buttonGradient,
            boxShadow: [
              BoxShadow(
                color: AppColors.buttonShadow,
                blurRadius: _hovered ? 30 : 24,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: MovingHighlight(
            borderRadius: 12,
            child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: InkWell(
                  onTap: () => _triggerDownload(_format),
                  borderRadius: const BorderRadius.horizontal(
                    left: Radius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 14, 12, 14),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Flexible(
                          child: Text(
                            PortfolioData.heroPrimaryCta,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0x33FFFFFF),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            _formatTag,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              letterSpacing: 0.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Container(width: 1, height: 28, color: const Color(0x33FFFFFF)),
              PopupMenuButton<ResumeFormat>(
                tooltip: 'Choose resume format',
                color: AppColors.bgElevated,
                initialValue: _format,
                onSelected: _triggerDownload,
                borderRadius: const BorderRadius.horizontal(
                  right: Radius.circular(12),
                ),
                itemBuilder: (context) => [
                  PopupMenuItem<ResumeFormat>(
                    value: ResumeFormat.pdf,
                    child: Row(
                      children: [
                        Icon(
                          Icons.picture_as_pdf_outlined,
                          size: 18,
                          color: _format == ResumeFormat.pdf
                              ? AppColors.accentWarm
                              : AppColors.muted,
                        ),
                        const SizedBox(width: 10),
                        const Expanded(child: Text('PDF (.pdf) · Default')),
                        if (_format == ResumeFormat.pdf)
                          const Icon(
                            Icons.check,
                            size: 16,
                            color: AppColors.accentWarm,
                          ),
                      ],
                    ),
                  ),
                  PopupMenuItem<ResumeFormat>(
                    value: ResumeFormat.word,
                    child: Row(
                      children: [
                        Icon(
                          Icons.description_outlined,
                          size: 18,
                          color: _format == ResumeFormat.word
                              ? AppColors.accentWarm
                              : AppColors.muted,
                        ),
                        const SizedBox(width: 10),
                        const Expanded(child: Text('Word (.docx)')),
                        if (_format == ResumeFormat.word)
                          const Icon(
                            Icons.check,
                            size: 16,
                            color: AppColors.accentWarm,
                          ),
                      ],
                    ),
                  ),
                ],
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                  child: Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: Colors.white,
                    size: 20,
                  ),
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

/// Character portrait that breathes gently, tilts toward the cursor,
/// and cycles speech bubbles on tap.
class TiltCharacter extends StatefulWidget {
  const TiltCharacter({super.key});

  @override
  State<TiltCharacter> createState() => _TiltCharacterState();
}

class _TiltCharacterState extends State<TiltCharacter>
    with SingleTickerProviderStateMixin {
  late final AnimationController _breath = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2250),
  )..repeat(reverse: true);

  Offset _tilt = Offset.zero;
  bool _hovered = false;
  bool _speaking = false;
  int _messageIndex = 0;
  Timer? _speechTimer;

  @override
  void dispose() {
    _speechTimer?.cancel();
    _breath.dispose();
    super.dispose();
  }

  void _onTap() {
    _speechTimer?.cancel();
    setState(() {
      _messageIndex =
          (_messageIndex + 1) % PortfolioData.characterSpeechLines.length;
      _speaking = true;
    });
    _speechTimer = Timer(const Duration(milliseconds: 1800), () {
      if (mounted) setState(() => _speaking = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: LayoutBuilder(
        builder: (context, box) {
          return MouseRegion(
            cursor: SystemMouseCursors.click,
            onHover: (event) => setState(() {
              _hovered = true;
              _tilt = Offset(
                (event.localPosition.dx / box.maxWidth - 0.5) * 2,
                (event.localPosition.dy / box.maxHeight - 0.5) * 2,
              );
            }),
            onExit: (_) => setState(() {
              _hovered = false;
              _tilt = Offset.zero;
            }),
            child: GestureDetector(
              onTap: _onTap,
              child: Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  AnimatedBuilder(
                    animation: _breath,
                    builder: (context, child) => Transform.translate(
                      offset: Offset(
                        0,
                        -5 * Curves.easeInOut.transform(_breath.value),
                      ),
                      child: child,
                    ),
                    child: TweenAnimationBuilder<Offset>(
                      tween: Tween(begin: Offset.zero, end: _tilt),
                      duration: const Duration(milliseconds: 150),
                      builder: (context, offset, child) => Transform(
                        alignment: Alignment.bottomCenter,
                        transform: Matrix4.identity()
                          ..setEntry(3, 2, 0.001)
                          ..rotateY(offset.dx * 0.2)
                          ..rotateX(-offset.dy * 0.1),
                        child: child,
                      ),
                      child: Image.asset(
                        PortfolioData.characterAsset,
                        fit: BoxFit.fitHeight,
                        height: box.maxHeight,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 30,
                    right: 20,
                    child: AnimatedOpacity(
                      opacity: (_hovered || _speaking) ? 1 : 0,
                      duration: const Duration(milliseconds: 250),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 9,
                        ),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(14),
                            topRight: Radius.circular(14),
                            bottomRight: Radius.circular(14),
                            bottomLeft: Radius.circular(4),
                          ),
                        ),
                        child: Text(
                          PortfolioData.characterSpeechLines[_messageIndex],
                          style: const TextStyle(
                            color: AppColors.speechText,
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
