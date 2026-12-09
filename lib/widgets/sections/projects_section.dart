import 'package:flutter/material.dart';
import 'package:arun_portfolio/data/portfolio_data.dart';
import 'package:arun_portfolio/theme/app_theme.dart';
import 'package:arun_portfolio/widgets/common/portfolio_primitives.dart';

/// Selected work grid showcasing personal, freelance, and academic projects.
class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeading(
          PortfolioData.projectsTag,
          PortfolioData.projectsBefore,
          PortfolioData.projectsHighlight,
        ),
        const SizedBox(height: 30),
        ResponsiveGrid(
          minWidth: 240,
          maxColumns: 4,
          children: [
            for (final project in PortfolioData.projects)
              WorkCard(item: project),
          ],
        ),
      ],
    );
  }
}

/// Reusable project card displaying category, title, summary, and tech stack.
class WorkCard extends StatelessWidget {
  final ProjectItem item;

  const WorkCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      hoverHighlight: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.category.toUpperCase(),
            style: const TextStyle(
              color: AppColors.accent,
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 6),
          Text(item.title, style: AppTypography.cardTitle),
          const SizedBox(height: 6),
          Text(
            item.description,
            style: const TextStyle(color: AppColors.muted, height: 1.5),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [for (final tag in item.tags) SkillChip(tag)],
          ),
        ],
      ),
    );
  }
}
