import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:arun_portfolio/data/portfolio_data.dart';
import 'package:arun_portfolio/theme/app_theme.dart';
import 'package:arun_portfolio/widgets/common/moving_highlight.dart';

/// Constrains section width and applies consistent vertical/horizontal spacing.
class SectionWrapper extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;

  const SectionWrapper({
    super.key,
    required this.child,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding ??
          const EdgeInsets.symmetric(
            vertical: AppLayout.sectionVerticalPadding,
            horizontal: AppLayout.horizontalPadding,
          ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppLayout.maxContentWidth,
          ),
          child: child,
        ),
      ),
    );
  }
}

/// Section header with eyebrow tag and two-tone title.
class SectionHeading extends StatelessWidget {
  final String tag;
  final String before;
  final String highlight;

  const SectionHeading(
    this.tag,
    this.before,
    this.highlight, {
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final wide = AppLayout.isWide(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: AppColors.accent,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              tag.toUpperCase(),
              style: AppTypography.sectionTag,
            ),
          ],
        ),
        const SizedBox(height: 10),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(text: '$before '),
              TextSpan(
                text: highlight,
                style: const TextStyle(color: AppColors.accentWarm),
              ),
            ],
          ),
          style: AppTypography.sectionTitle(wide),
        ),
      ],
    );
  }
}

/// Translucent card container with optional hover highlight and tap handler.
class GlassCard extends StatefulWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final VoidCallback? onTap;
  final bool hoverHighlight;
  final Color? hoverBorderColor;
  final bool frosted;
  final bool showBorder;

  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(26),
    this.radius = 20,
    this.onTap,
    this.hoverHighlight = false,
    this.hoverBorderColor,
    this.frosted = false,
    this.showBorder = true,
  });

  @override
  State<GlassCard> createState() => _GlassCardState();
}

class _GlassCardState extends State<GlassCard> {
  bool _hovered = false;
  Alignment _spot = Alignment.center;

  void _updateSpot(Offset localPosition) {
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return;
    final size = box.size;
    if (size.width <= 0 || size.height <= 0) return;
    final nx = (localPosition.dx / size.width).clamp(0.0, 1.0) * 2 - 1;
    final ny = (localPosition.dy / size.height).clamp(0.0, 1.0) * 2 - 1;
    setState(() {
      _hovered = true;
      _spot = Alignment(nx, ny);
    });
  }

  @override
  Widget build(BuildContext context) {
    final enableHover = widget.hoverHighlight || widget.onTap != null;
    final active = _hovered && enableHover;
    final frostedRest = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        Colors.white.withValues(alpha: 0.11),
        Colors.white.withValues(alpha: 0.03),
      ],
    );
    final box = AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOut,
      padding: widget.padding,
      decoration: BoxDecoration(
        color: active || widget.frosted ? null : AppColors.cardBg,
        gradient: active
            ? RadialGradient(
                center: _spot,
                radius: 1.4,
                colors: [
                  AppColors.accent.withValues(alpha: widget.frosted ? 0.18 : 0.15),
                  AppColors.accentWarm.withValues(alpha: widget.frosted ? 0.08 : 0.06),
                  widget.frosted
                      ? Colors.white.withValues(alpha: 0.04)
                      : AppColors.cardBg,
                ],
                stops: const [0.0, 0.5, 1.0],
              )
            : (widget.frosted ? frostedRest : null),
        borderRadius: BorderRadius.circular(widget.radius),
        border: widget.showBorder
            ? Border.all(
                color: active
                    ? (widget.hoverBorderColor ??
                        Colors.white.withValues(alpha: 0.24))
                    : AppColors.line,
                width: active && widget.hoverBorderColor != null ? 1.3 : 1.0,
              )
            : null,
        boxShadow: active && !widget.frosted
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.34),
                  blurRadius: 28,
                  offset: const Offset(0, 12),
                ),
              ]
            : null,
      ),
      child: widget.child,
    );

    final surface = widget.frosted
        ? AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOut,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(widget.radius),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: active ? 0.38 : 0.24),
                  blurRadius: active ? 36 : 28,
                  offset: const Offset(0, 14),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(widget.radius),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                child: box,
              ),
            ),
          )
        : box;

    if (!enableHover) return surface;

    return MouseRegion(
      cursor: widget.onTap != null
          ? SystemMouseCursors.click
          : SystemMouseCursors.basic,
      onEnter: (e) => _updateSpot(e.localPosition),
      onHover: (e) => _updateSpot(e.localPosition),
      onExit: (_) => setState(() {
        _hovered = false;
        _spot = Alignment.center;
      }),
      child: widget.onTap != null
          ? InkWell(
              onTap: widget.onTap,
              borderRadius: BorderRadius.circular(widget.radius),
              child: surface,
            )
          : surface,
    );
  }
}

/// Soft accent square container for section icons.
class IconTile extends StatelessWidget {
  final IconData icon;
  final double size;
  final bool highlighted;

  const IconTile(
    this.icon, {
    super.key,
    this.size = 48,
    this.highlighted = false,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 160),
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: highlighted
            ? AppColors.accent.withValues(alpha: 0.34)
            : AppColors.accentSoft,
        borderRadius: BorderRadius.circular(size * 0.29),
        border: highlighted
            ? Border.all(color: AppColors.accentWarm.withValues(alpha: 0.65))
            : null,
      ),
      child: Icon(
        icon,
        color: highlighted ? AppColors.accentWarm : AppColors.accent,
        size: size * 0.5,
      ),
    );
  }
}

/// Primary gradient CTA button or outline variant with hover feedback.
class GradButton extends StatefulWidget {
  final String label;
  final VoidCallback? onTap;
  final bool outline;
  final IconData? leadingIcon;

  const GradButton(
    this.label,
    this.onTap, {
    super.key,
    this.outline = false,
    this.leadingIcon,
  });

  @override
  State<GradButton> createState() => _GradButtonState();
}

class _GradButtonState extends State<GradButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onTap != null;
    return MouseRegion(
      cursor: enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedScale(
        scale: _hovered && enabled ? 1.02 : 1.0,
        duration: const Duration(milliseconds: 140),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: widget.outline && _hovered ? AppColors.accentSoft : null,
            gradient: widget.outline ? null : AppColors.buttonGradient,
            border: widget.outline ? Border.all(color: AppColors.accent) : null,
            boxShadow: widget.outline || !enabled
                ? null
                : [
                    BoxShadow(
                      color: AppColors.buttonShadow,
                      blurRadius: _hovered ? 30 : 24,
                      offset: const Offset(0, 8),
                    ),
                  ],
          ),
          child: MovingHighlight(
            borderRadius: 12,
            intensity: widget.outline ? 0.5 : 1.0,
            child: InkWell(
              onTap: widget.onTap,
              borderRadius: BorderRadius.circular(12),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 26,
                  vertical: 14,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (widget.leadingIcon != null) ...[
                      Icon(widget.leadingIcon, size: 18, color: Colors.white),
                      const SizedBox(width: 8),
                    ],
                    Flexible(
                      child: Text(
                        widget.label,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Responsive multi-column grid with equal-width columns and equal-height rows.
class ResponsiveGrid extends StatelessWidget {
  final List<Widget> children;
  final double minWidth;
  final double spacing;
  final int maxColumns;

  const ResponsiveGrid({
    super.key,
    required this.children,
    this.minWidth = 240,
    this.spacing = 18,
    this.maxColumns = 4,
  });

  @override
  Widget build(BuildContext context) {
    if (children.isEmpty) return const SizedBox.shrink();

    return LayoutBuilder(
      builder: (context, constraints) {
        final rawCols = ((constraints.maxWidth + spacing) / (minWidth + spacing))
            .floor()
            .clamp(1, maxColumns.clamp(1, children.length));

        // Avoid unbalanced orphan rows for 3-item and 4-item grids.
        var cols = rawCols;
        if (children.length == 4 && cols == 3) {
          cols = 2;
        } else if (children.length == 3 && cols == 2) {
          cols = 1;
        }

        if (cols == 1) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (var i = 0; i < children.length; i++) ...[
                children[i],
                if (i < children.length - 1) SizedBox(height: spacing),
              ],
            ],
          );
        }

        final rows = <List<Widget>>[];
        for (var i = 0; i < children.length; i += cols) {
          final end = (i + cols).clamp(0, children.length);
          rows.add(children.sublist(i, end));
        }

        return Column(
          children: [
            for (var r = 0; r < rows.length; r++) ...[
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (var c = 0; c < cols; c++) ...[
                      Expanded(
                        child: c < rows[r].length
                            ? rows[r][c]
                            : const SizedBox.shrink(),
                      ),
                      if (c < cols - 1) SizedBox(width: spacing),
                    ],
                  ],
                ),
              ),
              if (r < rows.length - 1) SizedBox(height: spacing),
            ],
          ],
        );
      },
    );
  }
}

/// Pill tag for technologies, dates, and languages.
class SkillChip extends StatelessWidget {
  final String label;
  final bool highlighted;

  const SkillChip(this.label, {super.key, this.highlighted = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(99),
        color: highlighted ? AppColors.accentSoft : null,
        border: Border.all(
          color: highlighted ? AppColors.accent : AppColors.line,
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12.5,
          color: highlighted ? Colors.white : AppColors.muted,
        ),
      ),
    );
  }
}

/// Bullet item with consistent vertical spacing.
class BulletPoint extends StatelessWidget {
  final String text;

  const BulletPoint(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('•  ', style: TextStyle(color: AppColors.muted)),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(color: AppColors.muted, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}

/// Label displaying the Flutter SDK version used to build the portfolio.
class BuiltWithFlutterBadge extends StatelessWidget {
  final bool showLogo;
  final bool showPrefix;
  final bool compact;
  final bool showBorder;

  const BuiltWithFlutterBadge({
    super.key,
    this.showLogo = true,
    this.showPrefix = true,
    this.compact = false,
    this.showBorder = false,
  });

  @override
  Widget build(BuildContext context) {
    final content = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showLogo) ...[
          FlutterLogo(size: compact ? 13 : 15),
          SizedBox(width: compact ? 6 : 8),
        ],
        Text.rich(
          TextSpan(
            children: [
              if (showPrefix)
                const TextSpan(
                  text: 'Built with ',
                  style: TextStyle(color: AppColors.muted),
                ),
              const TextSpan(
                text: 'Flutter ${PortfolioData.builtWithFlutterVersion}',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          style: TextStyle(fontSize: compact ? 11 : 12.5, height: 1.2),
        ),
      ],
    );

    if (!showBorder) return content;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 10 : 14,
        vertical: compact ? 5 : 7,
      ),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppColors.line),
      ),
      child: content,
    );
  }
}
