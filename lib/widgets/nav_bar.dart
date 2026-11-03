import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:ui';

class NavBar extends StatelessWidget implements PreferredSizeWidget {
  final bool isDarkMode;
  final bool isDesktop;
  final VoidCallback onToggleTheme;
  final VoidCallback onScrollToAbout;
  final VoidCallback onScrollToSkills;
  final VoidCallback onScrollToProjects;
  final VoidCallback onScrollToContact;

  const NavBar({
    Key? key,
    required this.isDarkMode,
    required this.isDesktop,
    required this.onToggleTheme,
    required this.onScrollToAbout,
    required this.onScrollToSkills,
    required this.onScrollToProjects,
    required this.onScrollToContact,
  }) : super(key: key);

  @override
  Size get preferredSize => const Size.fromHeight(80);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // final textColor = theme.colorScheme.onSurface;
    final textColor = isDarkMode ? Colors.white : Colors.black;

    return Container(
      color: theme.scaffoldBackgroundColor.withOpacity(0.3),

      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 32 : 16,
        vertical: 16,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Logo
          Text(
            'DR.',
            style: GoogleFonts.pacifico(
              textStyle: TextStyle(
                fontSize: isDesktop ? 28 : 18,
                fontWeight: FontWeight.w100,
                color: textColor,
                letterSpacing: -2,
              ),
            ),
          ),

          // Navigation (Desktop)
          if (isDesktop)
            Row(
              children: [
                _NavButton(label: 'About', onPressed: onScrollToAbout),
                _NavButton(label: 'Skills', onPressed: onScrollToSkills),
                _NavButton(label: 'Work', onPressed: onScrollToProjects),
                _NavButton(label: 'Contact', onPressed: onScrollToContact),
              ],
            ),

          // Right Actions
          Row(
            children: [
              IconButton(
                onPressed: onToggleTheme,
                icon: Icon(
                  isDarkMode ? Icons.wb_sunny_outlined : Icons.nightlight_round,
                  color: textColor,
                ),
                tooltip: 'Toggle Theme',
              ),
              SizedBox(width: isDesktop ? 12 : 4),

              // "Hire me" button: desktop only (mobile uses the menu)
              if (isDesktop)
                ElevatedButton(
                  onPressed: onScrollToContact,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isDarkMode ? Colors.white : Colors.black,
                    foregroundColor: isDarkMode ? Colors.black : Colors.white,
                    shape: const StadiumBorder(),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 14,
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Hire me',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                ),

              // Mobile menu
              if (!isDesktop)
                PopupMenuButton<String>(
                  icon: Icon(Icons.menu_rounded, color: textColor),
                  tooltip: 'Menu',
                  offset: const Offset(0, 48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  color: theme.colorScheme.surface,
                  onSelected: (value) {
                    switch (value) {
                      case 'about':
                        onScrollToAbout();
                        break;
                      case 'skills':
                        onScrollToSkills();
                        break;
                      case 'work':
                        onScrollToProjects();
                        break;
                      case 'contact':
                        onScrollToContact();
                        break;
                    }
                  },
                  itemBuilder: (context) => [
                    _menuItem(
                      'about',
                      'About',
                      Icons.person_outline,
                      textColor,
                    ),
                    _menuItem(
                      'skills',
                      'Skills',
                      Icons.bolt_outlined,
                      textColor,
                    ),
                    _menuItem('work', 'Work', Icons.work_outline, textColor),
                    _menuItem(
                      'contact',
                      'Contact',
                      Icons.mail_outline,
                      textColor,
                    ),
                  ],
                ),
            ],
          ),
        ],
      ),
    );
  }

  PopupMenuItem<String> _menuItem(
    String value,
    String label,
    IconData icon,
    Color color,
  ) {
    return PopupMenuItem<String>(
      value: value,
      child: Row(
        children: [
          Icon(icon, size: 20, color: color.withOpacity(0.8)),
          const SizedBox(width: 12),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const _NavButton({Key? key, required this.label, required this.onPressed})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    final textColor = Theme.of(context).colorScheme.onSurface;
    return TextButton(
      onPressed: onPressed,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0),
        child: Text(
          label,
          style: GoogleFonts.inter(
            textStyle: TextStyle(
              color: textColor,
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }
}
