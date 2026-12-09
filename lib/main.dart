import 'package:flutter/material.dart';
import 'package:arun_portfolio/data/portfolio_data.dart';
import 'package:arun_portfolio/pages/portfolio_page.dart';
import 'package:arun_portfolio/theme/app_theme.dart';

void main() => runApp(const PortfolioApp());

/// Root application widget for Arun K's responsive SPA portfolio.
class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: PortfolioData.pageTitle,
      theme: AppTheme.darkTheme,
      home: const PortfolioPage(),
    );
  }
}
