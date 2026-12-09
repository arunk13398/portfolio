import 'package:flutter/material.dart';
import 'package:arun_portfolio/data/portfolio_data.dart';
import 'package:arun_portfolio/theme/app_theme.dart';
import 'package:arun_portfolio/widgets/common/portfolio_primitives.dart';

/// Academic background, certifications, and spoken languages.
class EducationSection extends StatelessWidget {
  const EducationSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeading(
          PortfolioData.educationTag,
          PortfolioData.educationBefore,
          PortfolioData.educationHighlight,
        ),
        const SizedBox(height: 30),
        ResponsiveGrid(
          minWidth: 320,
          maxColumns: 2,
          children: [
            for (final degree in PortfolioData.degrees)
              _EducationCard(item: degree),
          ],
        ),
        const SizedBox(height: 18),
        ResponsiveGrid(
          minWidth: 230,
          maxColumns: 3,
          children: [
            for (final cred in PortfolioData.credentials)
              _EducationCard(item: cred),
          ],
        ),
      ],
    );
  }
}

class _EducationCard extends StatelessWidget {
  final EducationItem item;
  const _EducationCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      hoverHighlight: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconTile(item.icon),
          const SizedBox(height: 14),
          Text(item.title, style: AppTypography.cardTitle),
          if (item.subtitle.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(item.subtitle, style: const TextStyle(color: AppColors.muted)),
          ],
          if (item.chips.isNotEmpty) ...[
            const SizedBox(height: 14),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final chip in item.chips)
                  SkillChip(chip.label, highlighted: chip.highlighted),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
