import 'package:flutter/material.dart';
import '../models/portfolio_models.dart';

class AboutSection extends StatefulWidget {
  final bool isDarkMode;
  final bool isDesktop;

  const AboutSection({
    Key? key,
    required this.isDarkMode,
    required this.isDesktop,
  }) : super(key: key);

  @override
  State<AboutSection> createState() => _AboutSectionState();
}

class _AboutSectionState extends State<AboutSection> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textColor = theme.colorScheme.onSurface;
    final accent = Colors.deepOrange.shade400;

    final aboutParagraphs = [
      "I'm a Computer Science and Engineering graduate with a passion for building practical software solutions and exploring new technologies. I enjoy turning ideas into functional, user-friendly applications while continuously improving my problem-solving and development skills.",
      "My technical experience includes Flutter, Dart, JavaScript, Node.js, Express.js, Python, and PostgreSQL. I've worked on projects ranging from cross-platform mobile applications to backend APIs and AI-powered applications, including a news quiz app that uses generative AI and a tea leaf disease detection system.",
      "I believe in learning by building, understanding how things work under the hood, and improving through consistent practice. I'm currently looking for opportunities where I can contribute to real-world projects, learn from experienced developers, and grow as a software engineer.",
    ];

    // Right side: label, heading, paragraphs
    final aboutHeader = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'ABOUT ME',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                letterSpacing: 3,
                color: accent,
              ),
            ),
            const SizedBox(width: 12),
            Container(width: 40, height: 1.5, color: accent),
          ],
        ),
        const SizedBox(height: 20),
        Text(
          'PASSIONATE ABOUT BUILDING SCALABLE SOFTWARE & AI SOLUTIONS.',
          style: TextStyle(
            fontSize: widget.isDesktop ? 34 : 24,
            fontWeight: FontWeight.w300,
            letterSpacing: -0.5,
            color: textColor,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 28),
        for (int i = 0; i < aboutParagraphs.length; i++) ...[
          Text(
            aboutParagraphs[i],
            style: TextStyle(
              fontSize: 15,
              color: textColor.withOpacity(0.75),
              height: 1.7,
            ),
          ),
          if (i != aboutParagraphs.length - 1) const SizedBox(height: 16),
        ],
      ],
    );

    final workspaceImageFrame = Container(
      height: widget.isDesktop ? 380 : 230,
      width: double.infinity,
      decoration: BoxDecoration(
        color: widget.isDarkMode
            ? const Color(0xFF222220)
            : const Color(0xFF333330),
        borderRadius: BorderRadius.circular(24),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/About.png',
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Center(
              child: Icon(
                Icons.laptop_mac,
                size: 50,
                color: Colors.white.withOpacity(0.7),
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.center,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Colors.black.withOpacity(0.6)],
              ),
            ),
          ),
          Positioned(
            left: 20,
            bottom: 20,
            child: Text(
              'DEV WORKSPACE',
              style: TextStyle(
                color: accent,
                fontSize: 12,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
              ),
            ),
          ),
        ],
      ),
    );

    final domainItems = [
      DomainItem(
        title: 'ANDROID DEVELOPMENT',
        description: 'Crafting intuitive digital app experiences...',
        icon: Icons.phone_android,
      ),
      // Keep the rest of your domain items here.
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.isDesktop)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 4, child: workspaceImageFrame),
              const SizedBox(width: 80),
              Expanded(flex: 5, child: aboutHeader),
            ],
          )
        else ...[
          aboutHeader,
          const SizedBox(height: 32),
          workspaceImageFrame,
        ],
        const SizedBox(height: 100),

        // "What I Do" heading and lists...
      ],
    );
  }
}
