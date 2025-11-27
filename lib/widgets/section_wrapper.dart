import 'package:flutter/material.dart';

class SectionWrapper extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget child;

  const SectionWrapper({
    super.key,
    required this.title,
    required this.child,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 8),
          Text(
            subtitle!,
            style: textTheme.bodyMedium?.copyWith(
              color: Colors.white70,
            ),
          ),
        ],
        const SizedBox(height: 20),
        child,
      ],
    );
  }
}
