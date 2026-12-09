import 'package:flutter/material.dart';
import 'package:arun_portfolio/data/portfolio_data.dart';
import 'package:arun_portfolio/theme/app_theme.dart';
import 'package:arun_portfolio/widgets/common/portfolio_primitives.dart';

/// About section with bio summary, key career metrics, and Flutter highlight.
class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final wide = AppLayout.isWide(context);
    const intro = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeading(
          PortfolioData.aboutTag,
          PortfolioData.aboutBefore,
          PortfolioData.aboutHighlight,
        ),
        SizedBox(height: 16),
        Text(
          PortfolioData.aboutBioLead,
          style: TextStyle(
            color: Colors.white,
            fontSize: 15.5,
            fontWeight: FontWeight.w600,
            height: 1.55,
          ),
        ),
        SizedBox(height: 12),
        Text(
          PortfolioData.aboutBio,
          style: TextStyle(color: AppColors.muted, height: 1.65),
        ),
      ],
    );

    final stats = [
      for (final item in PortfolioData.aboutStats) _StatTile(item: item),
    ];

    final metricsColumn = Column(
      children: [
        if (wide)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < stats.length; i++) ...[
                  Expanded(child: stats[i]),
                  if (i < stats.length - 1) const SizedBox(width: 14),
                ],
              ],
            ),
          )
        else
          ResponsiveGrid(minWidth: 130, children: stats),
        const SizedBox(height: 14),
        const _FlutterExperienceCard(),
      ],
    );

    const helpColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          PortfolioData.aboutHelpHeading,
          style: TextStyle(
            color: AppColors.accentWarm,
            fontSize: 14,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.4,
          ),
        ),
        SizedBox(height: 14),
        _HelpPointsList(),
      ],
    );

    const collaborationColumn = _CollaborationCard();

    return GlassCard(
      padding: EdgeInsets.all(wide ? 44 : 26),
      radius: 28,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (wide)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Expanded(flex: 5, child: intro),
                const SizedBox(width: 36),
                Expanded(flex: 6, child: metricsColumn),
              ],
            )
          else ...[
            intro,
            const SizedBox(height: 24),
            metricsColumn,
          ],
          const SizedBox(height: 28),
          Container(height: 1, color: AppColors.line),
          const SizedBox(height: 28),
          if (wide)
            const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 6, child: helpColumn),
                SizedBox(width: 32),
                Expanded(flex: 5, child: collaborationColumn),
              ],
            )
          else ...const [
            helpColumn,
            SizedBox(height: 24),
            collaborationColumn,
          ],
        ],
      ),
    );
  }
}

class _HelpPointsList extends StatelessWidget {
  const _HelpPointsList();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final point in PortfolioData.aboutHelpPoints)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 2),
                  child: Icon(
                    Icons.check_circle_outline,
                    size: 16,
                    color: AppColors.accent,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    point,
                    style: const TextStyle(color: AppColors.muted, height: 1.5),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _CollaborationCard extends StatelessWidget {
  const _CollaborationCard();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          PortfolioData.aboutDesignNote,
          style: TextStyle(color: AppColors.muted, height: 1.6),
        ),
        const SizedBox(height: 18),
        const Text(
          PortfolioData.aboutCoreTechHeading,
          style: TextStyle(
            color: Colors.white,
            fontSize: 13.5,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.4,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (final tech in PortfolioData.aboutCoreTech) SkillChip(tech),
          ],
        ),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: AppColors.accentSoft,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.accent.withValues(alpha: 0.5)),
          ),
          child: const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(top: 3),
                child: Icon(
                  Icons.circle,
                  size: 8,
                  color: AppColors.accentWarm,
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  PortfolioData.aboutAvailability,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w500,
                    height: 1.45,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _StatTile extends StatelessWidget {
  final StatItem item;
  const _StatTile({required this.item});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 10),
      radius: 16,
      hoverHighlight: true,
      child: Column(
        children: [
          Icon(item.icon, color: AppColors.accent, size: 24),
          const SizedBox(height: 8),
          Text(
            item.label,
            style: const TextStyle(color: AppColors.muted, fontSize: 13),
          ),
          const SizedBox(height: 4),
          Text(
            item.value,
            textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 17),
          ),
        ],
      ),
    );
  }
}

class _FlutterExperienceCard extends StatelessWidget {
  const _FlutterExperienceCard();

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(20),
      radius: 16,
      hoverHighlight: true,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const IconTile(Icons.flutter_dash, size: 46),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 10,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    const Text(
                      PortfolioData.flutterExpTitle,
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.accentSoft,
                        borderRadius: BorderRadius.circular(99),
                        border: Border.all(color: AppColors.accent),
                      ),
                      child: const Text(
                        PortfolioData.flutterExpDuration,
                        style: TextStyle(
                          color: AppColors.accentWarm,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  PortfolioData.flutterExpDetail,
                  style: TextStyle(
                    color: AppColors.muted,
                    fontSize: 13.5,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final tag in PortfolioData.flutterExpTags)
                      SkillChip(tag),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
