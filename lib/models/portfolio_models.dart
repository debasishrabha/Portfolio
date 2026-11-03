import 'package:flutter/material.dart';

class DomainItem {
  final String title;
  final String description;
  final IconData icon;

  DomainItem({
    required this.title,
    required this.description,
    required this.icon,
  });
}

class SkillCardData {
  final String title;
  final String desc;
  final IconData icon;

  SkillCardData(this.title, this.desc, this.icon);
}

class ProjectItem {
  final String title;
  final String tech;
  final Color color;
  final IconData icon;
  final String badge;
  final double width;
  final double height;

  ProjectItem({
    required this.title,
    required this.tech,
    required this.color,
    required this.icon,
    required this.badge,
    required this.width,
    required this.height,
  });
}
