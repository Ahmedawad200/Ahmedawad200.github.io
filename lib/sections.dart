import 'package:flutter/material.dart';

import 'app_theme.dart';
import 'portfolio_data.dart';
import 'widgets.dart';

// ───────────────────────────── Hero ─────────────────────────────

class HeroSection extends StatelessWidget {
  const HeroSection({
    super.key,
    required this.onProject,
    required this.onContact,
  });

  final VoidCallback onProject;
  final VoidCallback onContact;

  @override
  Widget build(BuildContext context) {
    final wide = isWide(context);

    final text = Column(
      crossAxisAlignment: wide
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.center,
      children: [
        const _AvailabilityBadge(),
        const SizedBox(height: 20),
        Text(
          "Hi, I'm",
          style: TextStyle(
            fontSize: wide ? 22 : 18,
            color: AppColors.muted,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          Profile.name,
          textAlign: wide ? TextAlign.start : TextAlign.center,
          style: TextStyle(
            fontSize: wide ? 64 : 44,
            fontWeight: FontWeight.w900,
            height: 1.05,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          Profile.role,
          style: TextStyle(
            fontSize: wide ? 30 : 22,
            fontWeight: FontWeight.w700,
            color: AppColors.accent,
          ),
        ),
        const SizedBox(height: 20),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Text(
            Profile.tagline,
            textAlign: wide ? TextAlign.start : TextAlign.center,
            style: const TextStyle(
              fontSize: 17,
              height: 1.6,
              color: AppColors.muted,
            ),
          ),
        ),
        const SizedBox(height: 28),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          alignment: wide ? WrapAlignment.start : WrapAlignment.center,
          children: [
            FilledButton.icon(
              onPressed: onProject,
              icon: const Icon(Icons.rocket_launch, size: 18),
              label: const Text('View my project'),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 18,
                ),
              ),
            ),
            OutlinedButton.icon(
              onPressed: onContact,
              icon: const Icon(Icons.mail_outline, size: 18),
              label: const Text('Get in touch'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.text,
                side: const BorderSide(color: AppColors.border),
                padding: const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 18,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 28),
        Wrap(
          spacing: 20,
          runSpacing: 8,
          alignment: wide ? WrapAlignment.start : WrapAlignment.center,
          children: const [
            _Fact(Icons.location_on_outlined, Profile.location),
            _Fact(Icons.school_outlined, 'BSc Computer Science, 2026'),
            _Fact(Icons.translate, 'English B2'),
          ],
        ),
      ],
    );

    final photo = _PhotoFrame(size: wide ? 400 : 260);

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1100),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: wide ? 32 : 20,
            vertical: wide ? 64 : 36,
          ),
          child: FadeIn(
            child: wide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(child: text),
                      const SizedBox(width: 48),
                      photo,
                    ],
                  )
                : Column(children: [photo, const SizedBox(height: 32), text]),
          ),
        ),
      ),
    );
  }
}

class _AvailabilityBadge extends StatelessWidget {
  const _AvailabilityBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.accentSoft,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppColors.accent),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.circle, size: 9, color: Color(0xFF4ADE80)),
          SizedBox(width: 8),
          Flexible(
            child: Text(
              'Available now · open to internships & junior roles',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.accent,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Fact extends StatelessWidget {
  const _Fact(this.icon, this.label);

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18, color: AppColors.muted),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(color: AppColors.muted)),
      ],
    );
  }
}

class _PhotoFrame extends StatelessWidget {
  const _PhotoFrame({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(36),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.accent, Color(0xFF3B5BDB)],
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x40F5B841),
            blurRadius: 60,
            offset: Offset(0, 20),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(32),
        child: Image.asset(
          Profile.photo,
          fit: BoxFit.cover,
          alignment: Alignment.topCenter,
        ),
      ),
    );
  }
}

// ───────────────────────────── About ─────────────────────────────

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Section(
      eyebrow: 'About',
      title: 'A bit about me',
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 780),
        child: Text(
          Profile.about,
          style: const TextStyle(
            fontSize: 18,
            height: 1.75,
            color: AppColors.muted,
          ),
        ),
      ),
    );
  }
}

// ───────────────────────────── Skills ─────────────────────────────

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final wide = isWide(context);
    return Section(
      eyebrow: 'Skills',
      title: 'Tools I work with',
      child: LayoutBuilder(
        builder: (context, constraints) {
          final columns = wide ? 3 : 1;
          const gap = 20.0;
          final width = (constraints.maxWidth - gap * (columns - 1)) / columns;
          return Wrap(
            spacing: gap,
            runSpacing: gap,
            children: [
              for (final group in skillGroups)
                SizedBox(
                  width: width,
                  child: AppCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: AppColors.accentSoft,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                group.icon,
                                color: AppColors.accent,
                                size: 22,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                group.title,
                                style: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [for (final s in group.items) Pill(s)],
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

// ───────────────────────────── Project ─────────────────────────────

class ProjectSection extends StatelessWidget {
  const ProjectSection({super.key});

  @override
  Widget build(BuildContext context) {
    final wide = isWide(context);
    return Section(
      eyebrow: 'Graduation project',
      title: 'A-Mobile-app-System-for-student-performance-monitoring-QR-code-based-Attendance',
      child: AppCard(
        padding: wide ? 36 : 22,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final b in Project.badges) Pill(b, highlighted: true),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              Project.title,
              style: TextStyle(
                fontSize: wide ? 24 : 20,
                fontWeight: FontWeight.w800,
                height: 1.3,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              Project.summary,
              style: const TextStyle(
                fontSize: 16,
                height: 1.7,
                color: AppColors.muted,
              ),
            ),
            const SizedBox(height: 28),
            LayoutBuilder(
              builder: (context, constraints) {
                final columns = wide ? 4 : 2;
                const gap = 14.0;
                final width =
                    (constraints.maxWidth - gap * (columns - 1)) / columns;
                return Wrap(
                  spacing: gap,
                  runSpacing: gap,
                  children: [
                    for (final m in Project.metrics)
                      SizedBox(width: width, child: _MetricTile(m)),
                  ],
                );
              },
            ),
            const SizedBox(height: 32),
            const Text(
              'What I did',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 10),
            Text(
              Project.myRole,
              style: const TextStyle(
                fontSize: 16,
                height: 1.7,
                color: AppColors.muted,
              ),
            ),
            const SizedBox(height: 24),
            for (final h in Project.highlights)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(top: 3),
                      child: Icon(
                        Icons.check_circle,
                        size: 18,
                        color: AppColors.accent,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        h,
                        style: const TextStyle(fontSize: 15, height: 1.6),
                      ),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [for (final s in Project.stack) Pill(s)],
            ),
          ],
        ),
      ),
    );
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile(this.metric);

  final Metric metric;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surfaceHigh,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              metric.value,
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w900,
                color: AppColors.accent,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            metric.label,
            style: const TextStyle(
              fontSize: 13,
              height: 1.4,
              color: AppColors.muted,
            ),
          ),
        ],
      ),
    );
  }
}

// ───────────────────────────── Experience ─────────────────────────────

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Section(
      eyebrow: 'Training & education',
      title: 'Where I learned',
      child: Column(
        children: [
          for (var i = 0; i < timeline.length; i++)
            _TimelineRow(entry: timeline[i], isLast: i == timeline.length - 1),
        ],
      ),
    );
  }
}

class _TimelineRow extends StatelessWidget {
  const _TimelineRow({required this.entry, required this.isLast});

  final TimelineEntry entry;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 28,
            child: Column(
              children: [
                const SizedBox(height: 6),
                Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    color: AppColors.accent,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.bg, width: 3),
                  ),
                ),
                if (!isLast)
                  Expanded(child: Container(width: 2, color: AppColors.border)),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 24),
              child: AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Pill(entry.period, highlighted: true),
                    const SizedBox(height: 14),
                    Text(
                      entry.title,
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      entry.org,
                      style: const TextStyle(color: AppColors.muted),
                    ),
                    const SizedBox(height: 14),
                    for (final p in entry.points)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Padding(
                              padding: EdgeInsets.only(top: 8),
                              child: Icon(
                                Icons.circle,
                                size: 6,
                                color: AppColors.accent,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                p,
                                style: const TextStyle(height: 1.55),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ───────────────────────────── Contact ─────────────────────────────

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Section(
      eyebrow: 'Contact',
      title: "Let's work together",
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: const Text(
              "I'm available immediately for internships and junior Flutter "
              'roles, on-site in Cairo or remote. Send me a message and I '
              'will get back to you.',
              style: TextStyle(
                fontSize: 17,
                height: 1.7,
                color: AppColors.muted,
              ),
            ),
          ),
          const SizedBox(height: 28),
          Wrap(
            spacing: 14,
            runSpacing: 14,
            children: [
              _ContactButton(
                icon: Icons.mail_outline,
                label: Profile.email,
                url: 'mailto:${Profile.email}',
                primary: true,
              ),
              _ContactButton(
                icon: Icons.phone_outlined,
                label: Profile.phone,
                url: 'tel:${Profile.phone.replaceAll(' ', '')}',
              ),
              const _ContactButton(
                icon: Icons.code,
                label: 'GitHub',
                url: Profile.github,
              ),
              const _ContactButton(
                icon: Icons.work_outline,
                label: 'LinkedIn',
                url: Profile.linkedin,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ContactButton extends StatelessWidget {
  const _ContactButton({
    required this.icon,
    required this.label,
    required this.url,
    this.primary = false,
  });

  final IconData icon;
  final String label;
  final String url;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    final padding = const EdgeInsets.symmetric(horizontal: 20, vertical: 18);
    Future<void> onPressed() => openLink(url);
    if (primary) {
      return FilledButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 18),
        label: Text(label),
        style: FilledButton.styleFrom(padding: padding),
      );
    }
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 18),
      label: Text(label),
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.text,
        side: const BorderSide(color: AppColors.border),
        padding: padding,
      ),
    );
  }
}

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 20),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: const Center(
        child: Text(
          '© 2026 Ahmed Awad · Built with Flutter & Dart',
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.muted, fontSize: 13),
        ),
      ),
    );
  }
}
