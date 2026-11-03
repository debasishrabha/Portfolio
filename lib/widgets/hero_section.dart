import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HeroSection extends StatelessWidget {
  final bool isDarkMode;
  final bool isDesktop;
  final VoidCallback onViewWorkPressed;
  final VoidCallback onContactPressed;

  const HeroSection({
    Key? key,
    required this.isDarkMode,
    required this.isDesktop,
    required this.onViewWorkPressed,
    required this.onContactPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textColor = isDarkMode
        ? const Color(0xFFF5F5F5) // light text on dark background
        : const Color.fromARGB(255, 0, 0, 0); // dark text on light background

    final double buttonHorizontalPadding = isDesktop ? 28 : 20;
    final double buttonVerticalPadding = isDesktop ? 20 : 16;
    final double fontSize = isDesktop ? 12 : 11; // Fixed variable casing

    final textContent = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Top Tagline / Accent Line
        const SizedBox(height: 50),
        Row(
          children: [
            Container(
              width: 24,
              height: 2,
              color: const Color(0xFFFF4D30), // Red accent bar
            ),
            const SizedBox(width: 12),
            Text(
              "PORTFOLIO '26",
              style: TextStyle(
                fontSize: isDesktop ? 12 : 8,
                fontWeight: FontWeight.bold,
                letterSpacing: 2.5,
                color: textColor.withOpacity(0.7),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),

        // Main Name Heading with Red Accent Square Period
        RichText(
          text: TextSpan(
            // FIXED: Removed conflicting `fontFamily: 'Changa One'` from GoogleFonts
            style: GoogleFonts.archivoBlack(
              fontSize: isDesktop ? 110 : 32,
              fontWeight: FontWeight.bold,
              letterSpacing: -1.5,
              color: textColor,
              height: 0.95,
            ),
            children: [
              const TextSpan(text: 'DEBASISH\nRABHA'),
              WidgetSpan(
                alignment: PlaceholderAlignment.baseline,
                baseline: TextBaseline.alphabetic,
                child: Container(
                  width: isDesktop ? 16 : 10,
                  height: isDesktop ? 16 : 10,
                  margin: const EdgeInsets.only(left: 4),
                  color: const Color(0xFFFF4D30), // Accent red block
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // Role Title
        Text(
          'SOFTWARE DEVELOPER',
          style: GoogleFonts.inter(
            fontSize: isDesktop ? 16 : 10,
            fontWeight: FontWeight.bold,
            letterSpacing: 3,
            color: textColor.withOpacity(0.9),
          ),
        ),
        const SizedBox(height: 14),

        // Description Paragraph
        Text(
          'Building mobile applications, backend APIs, and AI-powered solutions.',
          style: GoogleFonts.inter(
            fontSize: isDesktop ? 16 : 10,
            fontWeight: FontWeight.normal,
            color: textColor.withOpacity(0.75),
            height: 1.5,
          ),
        ),
        const SizedBox(height: 32),

        // Action Buttons
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            ElevatedButton(
              onPressed: onViewWorkPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFF4D30), // Red primary button
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(2),
                ),
                padding: EdgeInsets.symmetric(
                  horizontal: buttonHorizontalPadding,
                  vertical: buttonVerticalPadding,
                ),
                elevation: 0,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'EXPLORE MY WORK',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: fontSize,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.arrow_downward, size: 14),
                ],
              ),
            ),
            OutlinedButton(
              onPressed: onContactPressed,
              style: OutlinedButton.styleFrom(
                foregroundColor: textColor,
                side: BorderSide(color: textColor.withOpacity(0.4), width: 1.2),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(2),
                ),
                padding: EdgeInsets.symmetric(
                  horizontal: buttonHorizontalPadding,
                  vertical: buttonVerticalPadding,
                ),
              ),
              child: Text(
                'GET IN TOUCH',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: fontSize,
                  letterSpacing: 1.5,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 25),
        Container(
          height: 0.5,
          width: isDesktop ? 720 : 400, // line length
          color: textColor.withOpacity(0.5),
        ),
        const SizedBox(height: 25),
        // Location & Availability Status Line
        Text(
          'ASSAM, INDIA — OPEN TO OPPORTUNITIES',
          style: GoogleFonts.inter(
            fontSize: isDesktop ? 12 : 8,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
            color: textColor.withOpacity(0.6),
          ),
        ),
      ],
    );

    final portraitBox = Align(
      alignment: isDesktop ? Alignment.centerRight : Alignment.center,
      child: Stack(
        children: [
          Container(
            height: isDesktop ? 550 : 400,
            width: isDesktop ? 480 : 380,
            // width: double.infinity,
            decoration: BoxDecoration(
              color: isDarkMode
                  ? const Color(0xFF262624)
                  : const Color(0xFFD1CDCE),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: textColor.withOpacity(0.1)),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(28),
              child: Image.asset(
                'assets/images/MDeba.jpeg',
                fit: BoxFit.cover,
                alignment: const Alignment(0, 0.8),
                //First number (x = 0): horizontal position. 0 means centered left-to-right.
                //Second number (y = 0.6): vertical position. 0.6 means 60% of the way from the center toward the bottom.
                errorBuilder: (context, error, stackTrace) => Center(
                  child: Icon(
                    Icons.person_outline,
                    size: 80,
                    color: textColor.withOpacity(0.4),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 20,
            left: 20,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              decoration: BoxDecoration(
                color: isDarkMode ? Colors.white : Colors.black,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                'Software Developer',
                style: TextStyle(
                  color: isDarkMode ? Colors.black : Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: fontSize,
                ),
              ),
            ),
          ),
        ],
      ),
    );
    if (isDesktop) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(flex: 7, child: textContent),
          const SizedBox(width: 90),
          Expanded(flex: 5, child: portraitBox),
        ],
      );
    } else {
      return Column(
        children: [textContent, const SizedBox(height: 40), portraitBox],
      );
    }
  }

  Widget _buildTechBadge(String label, BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2B2B28) : const Color(0xFFE4DFD5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
      ),
    );
  }
}
