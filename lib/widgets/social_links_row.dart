import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../data/profile_data.dart';

class SocialLinksRow extends StatelessWidget {
  const SocialLinksRow({super.key});

  Future<void> _openUrl(String url) async {
    final uri = Uri.parse(url);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).textTheme.bodyMedium;

    return Wrap(
      spacing: 16,
      runSpacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        _SocialLinkChip(
          icon: Icons.work_outline,
          label: 'LinkedIn',
          onTap: () => _openUrl(ProfileData.linkedInUrl),
          style: textStyle,
        ),
        _SocialLinkChip(
          icon: Icons.facebook,
          label: 'Facebook',
          onTap: () => _openUrl(ProfileData.facebookUrl),
          style: textStyle,
        ),
        _SocialLinkChip(
          icon: Icons.photo_camera_back_outlined,
          label: 'Instagram',
          onTap: () => _openUrl(ProfileData.instagramUrl),
          style: textStyle,
        ),
        _SocialLinkChip(
          icon: Icons.chat,
          label: 'WhatsApp',
          onTap: () => _openUrl(ProfileData.whatsappUrl),
          style: textStyle,
        ),
      ],
    );
  }
}

class _SocialLinkChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final TextStyle? style;

  const _SocialLinkChip({
    required this.icon,
    required this.label,
    required this.onTap,
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(999),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white10,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: Colors.white24),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 18, color: Colors.blue[300]),
            const SizedBox(width: 8),
            Text(label, style: style),
          ],
        ),
      ),
    );
  }
}
