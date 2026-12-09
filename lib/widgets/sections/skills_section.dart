import 'package:flutter/material.dart';
import 'package:arun_portfolio/data/portfolio_data.dart';
import 'package:arun_portfolio/theme/app_theme.dart';
import 'package:arun_portfolio/widgets/common/portfolio_primitives.dart';

/// Skills section with highlighted core badges and categorized skill cards.
class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeading(
          PortfolioData.skillsTag,
          PortfolioData.skillsBefore,
          PortfolioData.skillsHighlight,
        ),
        const SizedBox(height: 26),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            for (final core in PortfolioData.coreSkills)
              _CoreSkillBadge(item: core),
          ],
        ),
        const SizedBox(height: 30),
        ResponsiveGrid(
          minWidth: 240,
          maxColumns: 4,
          children: [
            for (final category in PortfolioData.skillCategories)
              _SkillCategoryCard(item: category),
          ],
        ),
      ],
    );
  }
}

class _CoreSkillBadge extends StatelessWidget {
  final CoreSkillItem item;
  const _CoreSkillBadge({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(9, 9, 18, 9),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.line),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: AppColors.glassFill,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(item.icon, color: AppColors.accentWarm, size: 20),
          ),
          const SizedBox(width: 10),
          Text(
            item.label,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
          ),
        ],
      ),
    );
  }
}

class _SkillCategoryCard extends StatelessWidget {
  final SkillCategoryItem item;
  const _SkillCategoryCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      hoverHighlight: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconTile(item.icon),
          const SizedBox(height: 14),
          Text(
            item.title.toUpperCase(),
            style: const TextStyle(
              color: AppColors.accentWarm,
              fontWeight: FontWeight.w700,
              fontSize: 15,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final chip in item.chips)
                SkillChip(chip.label, highlighted: chip.highlighted),
            ],
          ),
        ],
      ),
    );
  }
}
