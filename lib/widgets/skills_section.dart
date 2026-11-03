import 'package:flutter/material.dart';
import '../models/portfolio_models.dart';

class SkillsSection extends StatelessWidget {
  final bool isDesktop;

  const SkillsSection({Key? key, required this.isDesktop}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textColor = theme.colorScheme.onSurface;

    final screenWidth = MediaQuery.of(context).size.width;

    final crossAxisCount = screenWidth >= 1100
        ? 4
        : screenWidth >= 700
        ? 2
        : 1;

    final skills = [
      SkillCardData(
        'Mobile Development',
        'Flutter, Dart, Riverpod, and BLoC for building Android applications and managing application state.',
        Icons.smartphone,
      ),
      SkillCardData(
        'Backend Systems',
        'Node.js, Express, Fast Api, REST APIs, and database orchestration.',
        Icons.storage,
      ),
      SkillCardData(
        'Cloud Services',
        'AWS deployment, GCP deployment, Docker containerization, and CI/CD automation.',
        Icons.cloud,
      ),
      SkillCardData(
        'Web Frontend',
        'JavaScript, Typescript, HTML, CSS, and responsive layouts.',
        Icons.devices,
      ),
    ];

    return Column(
      children: [
        const Text(
          'CAPABILITIES',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
            color: Color.fromARGB(255, 230, 250, 255),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Technical Expertise',
          style: TextStyle(
            fontSize: screenWidth >= 700 ? 32 : 26,
            fontWeight: FontWeight.w300,
            color: textColor,
          ),
        ),
        const SizedBox(height: 40),

        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: skills.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            mainAxisExtent: screenWidth >= 1100 ? 230 : 220,
          ),
          itemBuilder: (context, index) {
            final skill = skills[index];

            return Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: textColor.withOpacity(0.08)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    skill.icon,
                    size: 32,
                    color: const Color.fromARGB(255, 230, 250, 255),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    skill.title,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    skill.desc,
                    style: TextStyle(
                      fontSize: 12,
                      color: textColor.withOpacity(0.6),
                      height: 1.3,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}
