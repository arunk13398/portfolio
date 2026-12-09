import 'package:flutter/material.dart';
import 'package:arun_portfolio/data/portfolio_data.dart';
import 'package:arun_portfolio/theme/app_theme.dart';
import 'package:arun_portfolio/widgets/common/portfolio_primitives.dart';

/// Chronological work experience timeline.
class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeading(
          PortfolioData.experienceTag,
          PortfolioData.experienceBefore,
          PortfolioData.experienceHighlight,
        ),
        const SizedBox(height: 30),
        Container(
          padding: const EdgeInsets.only(left: 28),
          decoration: const BoxDecoration(
            border: Border(
              left: BorderSide(color: AppColors.line, width: 2),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var i = 0; i < PortfolioData.experiences.length; i++) ...[
                _ExperienceEntry(item: PortfolioData.experiences[i]),
                if (i < PortfolioData.experiences.length - 1)
                  const SizedBox(height: 28),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _ExperienceEntry extends StatelessWidget {
  final ExperienceItem item;
  const _ExperienceEntry({required this.item});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned(
          left: -36,
          top: 7,
          child: Container(
            width: 14,
            height: 14,
            decoration: const BoxDecoration(
              color: AppColors.accent,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(color: AppColors.accentSoft, spreadRadius: 5),
              ],
            ),
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              item.role,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 2),
            Text(
              item.meta,
              style: const TextStyle(color: AppColors.accentWarm, fontSize: 14),
            ),
            const SizedBox(height: 8),
            for (final bullet in item.bullets) BulletPoint(bullet),
          ],
        ),
      ],
    );
  }
}
