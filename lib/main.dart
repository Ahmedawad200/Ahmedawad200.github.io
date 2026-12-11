import 'package:flutter/material.dart';

import 'app_theme.dart';
import 'nav_bar.dart';
import 'portfolio_data.dart';
import 'sections.dart';

void main() => runApp(const PortfolioApp());

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '${Profile.name} · ${Profile.role}',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      home: const PortfolioPage(),
    );
  }
}

class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final _scroll = ScrollController();
  final _homeKey = GlobalKey();
  final _aboutKey = GlobalKey();
  final _skillsKey = GlobalKey();
  final _projectKey = GlobalKey();
  final _experienceKey = GlobalKey();
  final _contactKey = GlobalKey();

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _go(GlobalKey key) {
    final target = key.currentContext;
    if (target == null) return;
    Scrollable.ensureVisible(
      target,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SingleChildScrollView(
            controller: _scroll,
            child: Column(
              children: [
                const SizedBox(height: 68),
                KeyedSubtree(
                  key: _homeKey,
                  child: HeroSection(
                    onProject: () => _go(_projectKey),
                    onContact: () => _go(_contactKey),
                  ),
                ),
                KeyedSubtree(key: _aboutKey, child: const AboutSection()),
                KeyedSubtree(key: _skillsKey, child: const SkillsSection()),
                KeyedSubtree(key: _projectKey, child: const ProjectSection()),
                KeyedSubtree(
                  key: _experienceKey,
                  child: const ExperienceSection(),
                ),
                KeyedSubtree(key: _contactKey, child: const ContactSection()),
                const Footer(),
              ],
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: NavBar(
              onHome: () => _go(_homeKey),
              items: {
                'About': () => _go(_aboutKey),
                'Skills': () => _go(_skillsKey),
                'Project': () => _go(_projectKey),
                'Training': () => _go(_experienceKey),
                'Contact': () => _go(_contactKey),
              },
            ),
          ),
        ],
      ),
    );
  }
}
