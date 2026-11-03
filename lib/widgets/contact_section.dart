import 'package:flutter/material.dart';

class ContactSection extends StatefulWidget {
  final bool isDarkMode;
  final bool isDesktop;

  const ContactSection({
    Key? key,
    required this.isDarkMode,
    this.isDesktop = true,
  }) : super(key: key);

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _messageCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _messageCtrl.dispose();
    super.dispose();
  }

  InputDecoration _fieldDecoration(
    String label,
    Color accent,
    Color foreground,
    Color secondaryText,
  ) {
    return InputDecoration(
      labelText: label.toUpperCase(),
      labelStyle: TextStyle(
        color: secondaryText,
        fontSize: 12,
        letterSpacing: 2,
        fontWeight: FontWeight.w600,
      ),
      floatingLabelStyle: TextStyle(
        color: accent,
        fontSize: 12,
        letterSpacing: 2,
        fontWeight: FontWeight.w600,
      ),
      enabledBorder: UnderlineInputBorder(
        borderSide: BorderSide(color: secondaryText.withOpacity(0.4)),
      ),
      focusedBorder: UnderlineInputBorder(
        borderSide: BorderSide(color: accent, width: 1.5),
      ),
      contentPadding: const EdgeInsets.symmetric(vertical: 18),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = widget.isDesktop;
    final isDarkMode = widget.isDarkMode;

    const darkBackground = Color(0xFF141414);
    const lightBackground = Color(0xFFFAF8F5);
    const darkForeground = Color(0xFFF2EFE9);
    const lightForeground = Color(0xFF141414);

    final background = isDarkMode ? lightBackground : darkBackground;
    final foreground = isDarkMode ? lightForeground : darkForeground;
    final secondaryText = isDarkMode ? Colors.black54 : Colors.white54;

    final accent = Colors.deepOrange.shade400;
    final slant = isDesktop ? 90.0 : 40.0;

    // ---------------- LABEL ----------------
    final label = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(width: 50, height: 1.5, color: accent),
        const SizedBox(width: 20),
        Flexible(
          child: Text(
            'AVAILABLE FOR SELECT PROJECTS',
            style: TextStyle(
              color: secondaryText,
              fontSize: isDesktop ? 13 : 10,
              fontWeight: FontWeight.w600,
              letterSpacing: isDesktop ? 6 : 3,
            ),
          ),
        ),
      ],
    );

    // ---------------- HEADING ----------------
    final heading = Text.rich(
      TextSpan(
        children: [
          TextSpan(text: "LET'S BUILD\nSOMETHING\nTOGETHER"),
          TextSpan(
            text: '.',
            style: TextStyle(color: accent),
          ),
        ],
      ),
      style: TextStyle(
        color: foreground,
        fontSize: isDesktop ? 86 : 40,
        fontWeight: FontWeight.w900,
        letterSpacing: isDesktop ? -3 : -1,
        height: 1.0,
      ),
    );

    // ---------------- CONTACT INFO ----------------
    Widget infoRow(IconData icon, String text) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Row(
          children: [
            Icon(icon, size: 18, color: accent),
            const SizedBox(width: 14),
            Flexible(
              child: Text(
                text,
                style: TextStyle(color: foreground, fontSize: 16),
              ),
            ),
          ],
        ),
      );
    }

    final info = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Have a project in mind, or just want to say hello? '
          'Send me a message and I will get back to you.',
          style: TextStyle(color: secondaryText, fontSize: 16, height: 1.7),
        ),
        const SizedBox(height: 32),
        infoRow(Icons.mail_outline, 'debasish.rabha725@gmail.com'),
        infoRow(Icons.location_on_outlined, 'Assam, India'),
      ],
    );

    // ---------------- FORM ----------------
    final form = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: _nameCtrl,
          style: TextStyle(color: foreground, fontSize: 16),
          cursorColor: accent,
          decoration: _fieldDecoration(
            'Name',
            accent,
            foreground,
            secondaryText,
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _emailCtrl,
          keyboardType: TextInputType.emailAddress,
          style: TextStyle(color: foreground, fontSize: 16),
          cursorColor: accent,
          decoration: _fieldDecoration(
            'Email',
            accent,
            foreground,
            secondaryText,
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _messageCtrl,
          maxLines: 4,
          style: TextStyle(color: foreground, fontSize: 16),
          cursorColor: accent,
          decoration: _fieldDecoration(
            'Your Message',
            accent,
            foreground,
            secondaryText,
          ),
        ),
        const SizedBox(height: 32),
        ElevatedButton(
          onPressed: () {
            // TODO: Connect your email service or backend API.
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: accent,
            foregroundColor: Colors.white,
            elevation: 0,
            shape: const RoundedRectangleBorder(),
            padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 22),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'SEND MESSAGE',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                  fontSize: 13,
                ),
              ),
              SizedBox(width: 12),
              Icon(Icons.north_east, size: 18),
            ],
          ),
        ),
      ],
    );

    // ---------------- SECTION LAYOUT ----------------
    return SizedBox(
      width: double.infinity,
      child: ClipPath(
        clipper: _SlantClipper(slant),
        child: Container(
          width: double.infinity,
          color: background,
          padding: EdgeInsets.fromLTRB(
            isDesktop ? 100 : 24,
            slant + (isDesktop ? 90 : 50),
            isDesktop ? 100 : 24,
            isDesktop ? 80 : 50,
          ),
          child: Align(
            alignment: Alignment.topLeft,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1200),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  label,
                  SizedBox(height: isDesktop ? 40 : 24),

                  if (isDesktop)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Left column: heading and contact details
                        Expanded(
                          flex: 7,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              heading,
                              const SizedBox(height: 48),
                              info,
                            ],
                          ),
                        ),

                        const SizedBox(width: 100),

                        // Right column: form
                        Expanded(flex: 4, child: form),
                      ],
                    )
                  else ...[
                    heading,
                    const SizedBox(height: 32),
                    info,
                    const SizedBox(height: 32),
                    form,
                  ],

                  SizedBox(height: isDesktop ? 100 : 60),

                  Divider(color: secondaryText.withOpacity(0.2), height: 1),

                  const SizedBox(height: 24),

                  Text(
                    '© 2026 DEBASISH RABHA',
                    style: TextStyle(
                      color: secondaryText.withOpacity(0.6),
                      fontSize: 12,
                      letterSpacing: 2,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------- SLANTED TOP EDGE ----------------
class _SlantClipper extends CustomClipper<Path> {
  final double slant;

  const _SlantClipper(this.slant);

  @override
  Path getClip(Size size) {
    return Path()
      ..moveTo(0, slant)
      ..lineTo(size.width, 0)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
  }

  @override
  bool shouldReclip(covariant _SlantClipper oldClipper) {
    return oldClipper.slant != slant;
  }
}
