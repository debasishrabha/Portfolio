import 'package:flutter/material.dart';
import '../widgets/nav_bar.dart';
import '../widgets/hero_section.dart';
import '../widgets/about_section.dart';
import '../widgets/skills_section.dart';
import '../widgets/projects_section.dart';
import '../widgets/contact_section.dart';

/// Main portfolio page with responsive layout and section scrolling.
class PortfolioHomePage extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  const PortfolioHomePage({
    Key? key,
    required this.isDarkMode,
    required this.onToggleTheme,
  }) : super(key: key);

  @override
  State<PortfolioHomePage> createState() => _PortfolioHomePageState();
}

class _PortfolioHomePageState extends State<PortfolioHomePage> {
  final ScrollController _scrollController = ScrollController();

  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _skillsKey = GlobalKey();
  final GlobalKey _projectsKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  void _scrollToKey(GlobalKey key) {
    final targetContext = key.currentContext;

    if (targetContext != null) {
      Scrollable.ensureVisible(
        targetContext,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
        alignment: 0.05,
      );
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth >= 900;

    final theme = Theme.of(context);
    final textColor = theme.colorScheme.onSurface;

    final horizontalPadding = isDesktop ? 80.0 : 24.0;

    return Scaffold(
      appBar: NavBar(
        isDarkMode: widget.isDarkMode,
        isDesktop: isDesktop,
        onToggleTheme: widget.onToggleTheme,
        onScrollToAbout: () => _scrollToKey(_aboutKey),
        onScrollToSkills: () => _scrollToKey(_skillsKey),
        onScrollToProjects: () => _scrollToKey(_projectsKey),
        onScrollToContact: () => _scrollToKey(_contactKey),
      ),

      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // PORTFOLIO CONTENT
            Padding(
              padding: EdgeInsets.only(
                left: horizontalPadding,
                right: horizontalPadding,
                top: 24,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // HERO SECTION
                  HeroSection(
                    isDarkMode: widget.isDarkMode,
                    isDesktop: isDesktop,
                    onViewWorkPressed: () => _scrollToKey(_projectsKey),
                    onContactPressed: () => _scrollToKey(_contactKey),
                  ),

                  SizedBox(height: isDesktop ? 180 : 100),

                  // ABOUT SECTION
                  Container(key: _aboutKey),

                  AboutSection(
                    isDarkMode: widget.isDarkMode,
                    isDesktop: isDesktop,
                  ),

                  // ABOUT TO SKILLS SPACING
                  SizedBox(height: isDesktop ? 80 : 5),

                  // SKILLS SECTION
                  Container(key: _skillsKey),

                  SkillsSection(isDesktop: isDesktop),

                  // SKILLS TO PROJECTS SPACING
                  SizedBox(height: isDesktop ? 180 : 60),

                  // PROJECTS SECTION
                  Container(key: _projectsKey),

                  ProjectsSection(isDesktop: isDesktop),

                  // PROJECTS TO CONTACT SPACING
                  SizedBox(height: isDesktop ? 180 : 60),
                ],
              ),
            ),

            // CONTACT SECTION
            ContactSection(
              key: _contactKey,
              isDarkMode: widget.isDarkMode,
              isDesktop: isDesktop,
            ),

            // FOOTER
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: Center(
                child: Text(
                  '© 2026 Debasish. All rights reserved.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: textColor.withOpacity(0.5),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
