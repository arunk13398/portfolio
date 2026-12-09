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
        SizedBox(height: 14),
        Text(
          PortfolioData.aboutBio,
          style: TextStyle(color: AppColors.muted, height: 1.6),
        ),
      ],
    );

    final stats = [
      for (final item in PortfolioData.aboutStats) _StatTile(item: item),
    ];

    return GlassCard(
      padding: EdgeInsets.all(wide ? 44 : 26),
      radius: 28,
      child: wide
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Expanded(flex: 4, child: intro),
                const SizedBox(width: 36),
                Expanded(
                  flex: 6,
                  child: Column(
                    children: [
                      IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            for (var i = 0; i < stats.length; i++) ...[
                              Expanded(child: stats[i]),
                              if (i < stats.length - 1)
                                const SizedBox(width: 14),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      const _FlutterExperienceCard(),
                    ],
                  ),
                ),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                intro,
                const SizedBox(height: 24),
                ResponsiveGrid(minWidth: 130, children: stats),
                const SizedBox(height: 14),
                const _FlutterExperienceCard(),
              ],
            ),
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
