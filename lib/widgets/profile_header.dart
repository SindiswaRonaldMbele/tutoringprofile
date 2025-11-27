import 'package:flutter/material.dart';
import '../data/profile_data.dart';
import 'primary_button.dart';
import 'social_links_row.dart';

class ProfileHeader extends StatelessWidget {
  final VoidCallback? onBookLessonTap;
  final VoidCallback? onViewServicesTap;

  const ProfileHeader({
    super.key,
    this.onBookLessonTap,
    this.onViewServicesTap,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth > 800;

        if (isWide) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                flex: 2,
                child: _ProfileTextColumn(
                  textTheme: textTheme,
                  onBookLessonTap: onBookLessonTap,
                  onViewServicesTap: onViewServicesTap,
                ),
              ),
              const SizedBox(width: 24),
              const _ProfileAvatar(),
            ],
          );
        } else {
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _ProfileTextColumn(
                textTheme: textTheme,
                onBookLessonTap: onBookLessonTap,
                onViewServicesTap: onViewServicesTap,
              ),
              const SizedBox(height: 24),
              const _ProfileAvatar(),
            ],
          );
        }
      },
    );
  }
}

class _ProfileTextColumn extends StatelessWidget {
  final TextTheme? textTheme;
  final VoidCallback? onBookLessonTap;
  final VoidCallback? onViewServicesTap;

  const _ProfileTextColumn({
    this.textTheme,
    this.onBookLessonTap,
    this.onViewServicesTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = textTheme ?? Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Hi, I'm ${ProfileData.name}",
          style: theme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          ProfileData.title,
          style: theme.titleLarge?.copyWith(
            color: Colors.blue[300],
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: ProfileData.degrees
              .map(
                (degree) => Chip(
                  label: Text(
                    degree,
                    style: const TextStyle(fontSize: 12),
                  ),
                  backgroundColor: Colors.blueGrey[900],
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 16),
        Text(
          ProfileData.tagline,
          style: theme.bodyMedium?.copyWith(color: Colors.white70),
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 12,
          runSpacing: 8,
          children: [
            PrimaryButton(
              label: 'Book a lesson',
              onPressed: onBookLessonTap ?? () {},
            ),
            OutlinedButton(
              onPressed: onViewServicesTap ?? () {},
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                side: const BorderSide(color: Colors.white24),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 14,
                ),
              ),
              child: const Text('View services'),
            ),
          ],
        ),
        const SizedBox(height: 20),
        const SocialLinksRow(),
      ],
    );
  }
}

class _ProfileAvatar extends StatelessWidget {
  const _ProfileAvatar();

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 800;

    return Align(
      alignment: isWide ? Alignment.centerRight : Alignment.centerLeft,
      child: CircleAvatar(
        radius: isWide ? 70 : 60,
        backgroundColor: Colors.blue[800],
        child: const Icon(
          Icons.person,
          size: 60,
          color: Colors.white,
        ),
      ),
    );
  }
}
