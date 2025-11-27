import 'package:flutter/material.dart';
import 'package:my_profile/widgets/service_section.dart';
import '../widgets/profile_header.dart';
import '../widgets/section_wrapper.dart';
import '../widgets/tutoring_section.dart';
import '../widgets/contact_section.dart';
import '../widgets/animated_fade_slide.dart';
import '../widgets/experience_dialog.dart';
import '../data/tile_details.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _scrollController = ScrollController();

  final _tutoringKey = GlobalKey();
  final _servicesKey = GlobalKey();
  final _contactKey = GlobalKey();

  void _scrollTo(GlobalKey key) {
    final ctx = key.currentContext;
    if (ctx == null) return;

    Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOutCubic,
    );
  }

  void _openDetail(TileDetail detail) {
    showDialog(
      context: context,
      builder: (_) => ExperienceDialog(detail: detail),
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _TopNavBar(
              onTutoringTap: () => _scrollTo(_tutoringKey),
              onServicesTap: () => _scrollTo(_servicesKey),
              onContactTap: () => _scrollTo(_contactKey),
            ),
            Expanded(
              child: SingleChildScrollView(
                controller: _scrollController,
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1200),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AnimatedFadeSlide(
                          child: ProfileHeader(
                            onBookLessonTap: () => _scrollTo(_contactKey),
                            onViewServicesTap: () => _scrollTo(_servicesKey),
                          ),
                        ),
                        const SizedBox(height: 32),
                        KeyedSubtree(
                          key: _tutoringKey,
                          child: AnimatedFadeSlide(
                            delay: const Duration(milliseconds: 150),
                            child: SectionWrapper(
                              title: 'Tutoring in Mathematics & Physical Sciences (NSC)',
                              subtitle:
                                  'CAPS-aligned support for Grades 10–12 with a focus on NSC exam preparation.',
                              child: TutoringSection(onTileTap: _openDetail),
                            ),
                          ),
                        ),
                        const SizedBox(height: 32),
                        KeyedSubtree(
                          key: _servicesKey,
                          child: AnimatedFadeSlide(
                            delay: const Duration(milliseconds: 250),
                            child: ServicesSection(onTileTap: _openDetail),
                          ),
                        ),
                        const SizedBox(height: 32),
                        KeyedSubtree(
                          key: _contactKey,
                          child: AnimatedFadeSlide(
                            delay: const Duration(milliseconds: 350),
                            child: LayoutBuilder(
                              builder: (context, constraints) {
                                final isWide = constraints.maxWidth > 900;
                                return SectionWrapper(
                                  title: 'Book a Lesson',
                                  subtitle:
                                      'Tell me what you’re studying and I’ll respond with times, options and next steps.',
                                  child: ContactSection(isWide: isWide),
                                );
                              },
                            ),
                          ),
                        ),
                        const SizedBox(height: 32),
                        const _Footer(),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TopNavBar extends StatelessWidget {
  final VoidCallback onTutoringTap;
  final VoidCallback onServicesTap;
  final VoidCallback onContactTap;

  const _TopNavBar({
    required this.onTutoringTap,
    required this.onServicesTap,
    required this.onContactTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      decoration: const BoxDecoration(
        color: Color(0xFF020617),
        border: Border(
          bottom: BorderSide(color: Colors.white10),
        ),
      ),
      child: Row(
        children: [
          Text(
            'My Tutor Profile',
            style: theme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const Spacer(),
          _NavButton(label: 'Tutoring', onTap: onTutoringTap),
          _NavButton(label: 'Services', onTap: onServicesTap),
          _NavButton(label: 'Contact', onTap: onContactTap),
        ],
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _NavButton({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onTap,
      child: Text(
        label,
        style: const TextStyle(color: Colors.white70),
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) {
    return Text(
      '© ${DateTime.now().year} NSC Maths & Physical Sciences Tutor',
      style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Colors.white70,
          ),
    );
  }
}
