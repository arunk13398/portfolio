import 'package:flutter/material.dart';
import 'package:arun_portfolio/data/portfolio_data.dart';
import 'package:arun_portfolio/theme/app_theme.dart';
import 'package:arun_portfolio/utils/url_helper.dart';
import 'package:arun_portfolio/widgets/common/portfolio_primitives.dart';
import 'package:arun_portfolio/widgets/common/scroll_reveal.dart';

/// Alternating showcase rows highlighting shipped apps with phone mockups.
class ShowcaseSection extends StatelessWidget {
  const ShowcaseSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const ScrollReveal(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SectionHeading(
                PortfolioData.showcaseTag,
                PortfolioData.showcaseBefore,
                PortfolioData.showcaseHighlight,
              ),
              SizedBox(height: 6),
              Text(
                PortfolioData.showcaseSubtitle,
                style: TextStyle(color: AppColors.muted),
              ),
            ],
          ),
        ),
        for (var i = 0; i < PortfolioData.showcaseItems.length; i++)
          Padding(
            padding: EdgeInsets.only(top: i == 0 ? 32 : 28),
            child: ScrollReveal(
              child: ShowcaseRow(
                item: PortfolioData.showcaseItems[i],
                reversed: i.isOdd,
              ),
            ),
          ),
      ],
    );
  }
}

class ShowcaseRow extends StatefulWidget {
  final ShowcaseItem item;
  final bool reversed;

  const ShowcaseRow({
    super.key,
    required this.item,
    required this.reversed,
  });

  @override
  State<ShowcaseRow> createState() => _ShowcaseRowState();
}

class _ShowcaseRowState extends State<ShowcaseRow> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final wide = AppLayout.isWide(context);
    final isLive = item.tag.toLowerCase().contains('live');
    final angle = _hovered ? 0.025 : 0.055;
    final leftDy = _hovered ? -12.0 : -8.0;
    final rightDy = _hovered ? 18.0 : 12.0;

    final mockups = item.screenshotAssets.length >= 2
        ? (
            StoreScreenshotCard(
              assetPath: item.screenshotAssets[0],
              angle: -angle,
              dy: leftDy,
            ),
            StoreScreenshotCard(
              assetPath: item.screenshotAssets[1],
              angle: angle,
              dy: rightDy,
            ),
          )
        : _buildMockupPair(item.mockupKind, angle, leftDy, rightDy);

    final visual = RepaintBoundary(
      child: MouseRegion(
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: Container(
          height: 360,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: _hovered ? AppColors.borderHover : AppColors.line,
            ),
            gradient: AppColors.showcaseRadial,
          ),
          child: Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: AnimatedScale(
                scale: _hovered ? 1.03 : 1.0,
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 18,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      mockups.$1,
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 220),
                        curve: Curves.easeOutCubic,
                        width: _hovered ? 22 : 16,
                      ),
                      mockups.$2,
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );

    final details = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 7,
              height: 7,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isLive ? AppColors.accentWarm : AppColors.accent,
                boxShadow: [
                  BoxShadow(
                    color: (isLive ? AppColors.accentWarm : AppColors.accent)
                        .withValues(alpha: 0.6),
                    blurRadius: 6,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Text(
              item.tag.toUpperCase(),
              style: AppTypography.sectionTag.copyWith(
                color: isLive ? AppColors.accentWarm : AppColors.accent,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            if (item.iconAsset != null) ...[
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.16),
                  ),
                  color: Colors.white,
                  boxShadow: const [
                    BoxShadow(
                      color: AppColors.phoneShadow,
                      blurRadius: 14,
                      offset: Offset(0, 6),
                    ),
                  ],
                ),
                clipBehavior: Clip.antiAlias,
                child: Image.asset(item.iconAsset!, fit: BoxFit.cover),
              ),
              const SizedBox(width: 14),
            ],
            Expanded(
              child: Text(item.title, style: AppTypography.showcaseTitle),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          item.description,
          style: AppTypography.bodyMuted.copyWith(height: 1.58),
        ),
        const SizedBox(height: 16),
        for (final bullet in item.bullets)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 3),
                  child: Icon(
                    Icons.check_circle_outline,
                    size: 15,
                    color: AppColors.accentWarm,
                  ),
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: Text(
                    bullet,
                    style: const TextStyle(
                      color: Color(0xFFD0DEEE),
                      height: 1.48,
                    ),
                  ),
                ),
              ],
            ),
          ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 7,
          runSpacing: 7,
          children: [
            for (var j = 0; j < item.tags.length; j++)
              SkillChip(item.tags[j], highlighted: j == 0),
          ],
        ),
        if (item.actions.isNotEmpty) ...[
          const SizedBox(height: 20),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              for (final action in item.actions)
                GradButton(
                  action.label,
                  () => openExternalUrl(action.url),
                  outline: true,
                  leadingIcon: action.icon,
                ),
            ],
          ),
        ],
      ],
    );

    final rowChildren = [
      Expanded(flex: 11, child: visual),
      const SizedBox(width: 36),
      Expanded(flex: 10, child: details),
    ];

    return GlassCard(
      padding: EdgeInsets.all(wide ? 32 : 22),
      radius: 28,
      hoverHighlight: true,
      child: wide
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: widget.reversed
                  ? rowChildren.reversed.toList()
                  : rowChildren,
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                visual,
                const SizedBox(height: 24),
                details,
              ],
            ),
    );
  }

  (Widget, Widget) _buildMockupPair(
    ShowcaseMockupKind kind,
    double angle,
    double leftDy,
    double rightDy,
  ) {
    switch (kind) {
      case ShowcaseMockupKind.equipoCare:
        return (
          MiniPhone(
            title: 'Equipo Care',
            angle: -angle,
            dy: leftDy,
            children: const [
              _MockGradBox('Next appointment', 'Tomorrow, 10:30'),
              _MockLineRow('Care plan', '›'),
              _MockLineRow('Reminders', '›'),
              _MockLineRow('Messages', '›'),
            ],
          ),
          MiniPhone(
            title: 'Today',
            angle: angle,
            dy: rightDy,
            children: const [
              _MockLineRow('● Morning check-in', '✓'),
              _MockLineRow('● Medication', '✓'),
              _MockLineRow('● Evening review', '•••'),
              _MockPillButton('Book a visit'),
            ],
          ),
        );
      case ShowcaseMockupKind.contigo:
        return (
          MiniPhone(
            title: 'Contigo',
            angle: -angle,
            dy: leftDy,
            children: const [
              _MockGradBox('Welcome back', 'Hello 👋'),
              _MockLineRow('Updates', '›'),
              _MockLineRow('My account', '›'),
              _MockLineRow('Help', '›'),
            ],
          ),
          MiniPhone(
            title: 'Notifications',
            angle: angle,
            dy: rightDy,
            children: const [
              _MockBubble('New update available'),
              _MockBubble('Reminder for today'),
              _MockBubble('Got it', isMe: true),
            ],
          ),
        );
      case ShowcaseMockupKind.spenderPro:
        return (
          MiniPhone(
            title: 'Spender Pro',
            angle: -angle,
            dy: leftDy,
            children: const [
              _MockGradBox('Balance', '₹ 42,580'),
              _MockLineRow('Groceries', '₹ 3,200'),
              _MockLineRow('Travel', '₹ 1,850'),
              _MockBars(),
            ],
          ),
          MiniPhone(
            title: 'Budget plan',
            angle: angle,
            dy: rightDy,
            children: const [
              _MockLineRow('Food', '70%'),
              _MockLineRow('Rent', '100%'),
              _MockLineRow('Fun', '35%'),
              _MockPillButton('+ Add expense'),
            ],
          ),
        );
      case ShowcaseMockupKind.ammabhoj:
        return (
          MiniPhone(
            title: 'AmmaBhoj',
            angle: -angle,
            dy: leftDy,
            children: const [
              _MockGradBox('Today’s Kitchen', 'Fresh Home Meals'),
              _MockLineRow('South Indian Thali', '₹ 120'),
              _MockLineRow('Homemade Biryani', '₹ 180'),
              _MockLineRow('Chapati & Curry', '₹ 95'),
            ],
          ),
          MiniPhone(
            title: 'Order Tracking',
            angle: angle,
            dy: rightDy,
            children: const [
              _MockLineRow('● Chef Accepted', '✓'),
              _MockLineRow('● Freshly Prepared', '✓'),
              _MockLineRow('● Out for Delivery', '•••'),
              _MockPillButton('Track Order'),
            ],
          ),
        );
      case ShowcaseMockupKind.spread:
        return (
          MiniPhone(
            title: 'Campus chat',
            angle: -angle,
            dy: leftDy,
            children: const [
              _MockBubble('Fest meeting at 4?'),
              _MockBubble('Yes, see you there', isMe: true),
              _MockBubble('Bring the posters'),
              _MockBubble('On it 👍', isMe: true),
            ],
          ),
          MiniPhone(
            title: 'Events',
            angle: angle,
            dy: rightDy,
            children: const [
              _MockGradBox('Tech Fest', '12 Dec'),
              _MockLineRow('Hackathon', 'RSVP'),
              _MockLineRow('Workshop', 'RSVP'),
            ],
          ),
        );
      case ShowcaseMockupKind.mCare:
        return (
          MiniPhone(
            title: 'M-Care',
            angle: -angle,
            dy: leftDy,
            children: const [
              _MockGradBox('Welcome', 'Mothers & women'),
              _MockLineRow('♥ Health tips'),
              _MockLineRow('⌖ Nearby help'),
              _MockLineRow('☎ Support'),
            ],
          ),
          MiniPhone(
            title: 'Resources',
            angle: angle,
            dy: rightDy,
            children: const [
              _MockLineRow('Prenatal care', '›'),
              _MockLineRow('Nutrition', '›'),
              _MockLineRow('Community', '›'),
            ],
          ),
        );
    }
  }
}

/// Framed real store screenshot card matching the tilted showcase layout.
class StoreScreenshotCard extends StatelessWidget {
  final String assetPath;
  final double angle;
  final double dy;

  const StoreScreenshotCard({
    super.key,
    required this.assetPath,
    this.angle = 0,
    this.dy = 0,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      transform: Matrix4.identity()
        ..translateByDouble(0.0, dy, 0.0, 1.0)
        ..rotateZ(angle),
      transformAlignment: Alignment.center,
      width: 162,
      height: 294,
      decoration: BoxDecoration(
        color: AppColors.phoneSurface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.18),
          width: 2,
        ),
        boxShadow: const [
          BoxShadow(
            color: AppColors.phoneShadow,
            blurRadius: 30,
            offset: Offset(0, 14),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Image.asset(
          assetPath,
          fit: BoxFit.cover,
          alignment: Alignment.topCenter,
        ),
      ),
    );
  }
}

/// Stylized miniature phone frame for showcasing app screens.
class MiniPhone extends StatelessWidget {
  final String title;
  final List<Widget> children;
  final double angle;
  final double dy;

  const MiniPhone({
    super.key,
    required this.title,
    required this.children,
    this.angle = 0,
    this.dy = 0,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      transform: Matrix4.identity()
        ..translateByDouble(0.0, dy, 0.0, 1.0)
        ..rotateZ(angle),
      transformAlignment: Alignment.center,
      width: 158,
      height: 294,
      padding: const EdgeInsets.fromLTRB(10, 14, 10, 10),
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        color: AppColors.phoneSurface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.phoneBezel, width: 3.5),
        boxShadow: const [
          BoxShadow(
            color: AppColors.phoneShadow,
            blurRadius: 34,
            offset: Offset(0, 16),
          ),
        ],
      ),
      child: SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 8),
            ...children,
          ],
        ),
      ),
    );
  }
}

class _MockGradBox extends StatelessWidget {
  final String label;
  final String value;
  const _MockGradBox(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: AppColors.accentGradient,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 10)),
          Text(
            value,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }
}

class _MockLineRow extends StatelessWidget {
  final String left;
  final String right;
  const _MockLineRow(this.left, [this.right = '']);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 6),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppColors.glassFill,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Text(
              left,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 10),
            ),
          ),
          if (right.isNotEmpty) ...[
            const SizedBox(width: 6),
            Text(
              right,
              style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700),
            ),
          ],
        ],
      ),
    );
  }
}

class _MockBubble extends StatelessWidget {
  final String text;
  final bool isMe;
  const _MockBubble(this.text, {this.isMe = false});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(top: 6),
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
        decoration: BoxDecoration(
          color: isMe ? AppColors.accent : AppColors.bubbleFill,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(text, style: const TextStyle(fontSize: 10)),
      ),
    );
  }
}

class _MockPillButton extends StatelessWidget {
  final String text;

  const _MockPillButton(this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(9),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.accent,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
      ),
    );
  }
}

class _MockBars extends StatelessWidget {
  const _MockBars();

  @override
  Widget build(BuildContext context) {
    const heights = [0.4, 0.75, 0.55, 0.9, 0.65];
    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: SizedBox(
        height: 70,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            for (final factor in heights)
              Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  height: 70 * factor,
                  decoration: const BoxDecoration(
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(5)),
                    gradient: AppColors.barGradient,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
