import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:arun_portfolio/data/portfolio_data.dart';
import 'package:arun_portfolio/theme/app_theme.dart';
import 'package:arun_portfolio/utils/url_helper.dart';
import 'package:arun_portfolio/widgets/common/portfolio_primitives.dart';

/// Contact section with direct email, phone, and social navigation.
class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    final wide = AppLayout.isWide(context);
    return Column(
      children: [
        const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.circle, color: AppColors.accent, size: 8),
            SizedBox(width: 8),
            Text(PortfolioData.contactTag, style: AppTypography.sectionTag),
          ],
        ),
        const SizedBox(height: 10),
        Text.rich(
          const TextSpan(
            children: [
              TextSpan(text: 'Let’s build something '),
              TextSpan(
                text: 'great',
                style: TextStyle(color: AppColors.accentWarm),
              ),
              TextSpan(text: ' together.'),
            ],
          ),
          textAlign: TextAlign.center,
          style: AppTypography.sectionTitle(wide),
        ),
        const SizedBox(height: 14),
        const Text(
          PortfolioData.contactSubtitle,
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.muted),
        ),
        const SizedBox(height: 28),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 14,
          runSpacing: 14,
          children: [
            GradButton(
              'Contact via Gmail ↗',
              () => openExternalUrl(PortfolioLinks.gmailComposeUrl()),
              leadingIcon: Icons.mail_outline,
            ),
            GradButton(
              'Open Mail App ↗',
              () => openExternalUrl(PortfolioLinks.mailtoUrl()),
              outline: true,
              leadingIcon: Icons.send_outlined,
            ),
          ],
        ),
        const SizedBox(height: 28),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: const _DirectChannelsPanel(),
        ),
      ],
    );
  }
}

class _DirectChannelsPanel extends StatefulWidget {
  const _DirectChannelsPanel();

  @override
  State<_DirectChannelsPanel> createState() => _DirectChannelsPanelState();
}

class _DirectChannelsPanelState extends State<_DirectChannelsPanel> {
  bool _copied = false;

  Future<void> _copyEmail() async {
    await Clipboard.setData(
      const ClipboardData(text: PortfolioLinks.emailAddress),
    );
    if (!mounted) return;
    setState(() => _copied = true);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Copied ${PortfolioLinks.emailAddress} to clipboard'),
        duration: Duration(seconds: 2),
      ),
    );
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => _copied = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      radius: 24,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _ChannelRow(
            icon: Icons.alternate_email,
            label: 'Direct Email',
            value: PortfolioLinks.emailAddress,
            trailing: IconButton(
              tooltip: 'Copy email',
              onPressed: _copyEmail,
              icon: Icon(
                _copied ? Icons.check : Icons.copy_outlined,
                size: 18,
                color: _copied ? AppColors.success : AppColors.muted,
              ),
            ),
            onTap: () => openExternalUrl(PortfolioLinks.mailtoUrl()),
          ),
          const SizedBox(height: 10),
          _ChannelRow(
            icon: Icons.phone_outlined,
            label: 'Phone',
            value: PortfolioLinks.phoneDisplay,
            onTap: () => openExternalUrl('tel:${PortfolioLinks.phoneNumber}'),
          ),
          const SizedBox(height: 20),
          Center(
            child: Wrap(
              alignment: WrapAlignment.center,
              spacing: 12,
              runSpacing: 12,
              children: [
                GradButton(
                  'LinkedIn ↗',
                  () => openExternalUrl(PortfolioLinks.linkedinUrl),
                  outline: true,
                ),
                GradButton(
                  'GitHub ↗',
                  () => openExternalUrl(PortfolioLinks.githubUrl),
                  outline: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ChannelRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final VoidCallback onTap;
  final Widget? trailing;

  const _ChannelRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.onTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.glassFill,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.line),
        ),
        child: Row(
          children: [
            Icon(icon, color: AppColors.accent, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      color: AppColors.muted,
                      fontSize: 11.5,
                    ),
                  ),
                  Text(
                    value,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            if (trailing != null) trailing!,
          ],
        ),
      ),
    );
  }
}
