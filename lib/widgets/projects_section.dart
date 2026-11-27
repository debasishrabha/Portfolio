import 'package:flutter/material.dart';

class _Project {
  final String title;
  final String category;
  final Color color;
  final IconData icon;
  final String? image; // e.g. 'assets/images/tea_leaf.png'

  const _Project({
    required this.title,
    required this.category,
    required this.color,
    required this.icon,
    this.image,
  });
}

// Layout of one desktop row (measured from the Hostinger template)
class _RowSpec {
  final int leftFlex;
  final int rightFlex;
  final double offset; // how much lower the right card starts (x section width)

  const _RowSpec(this.leftFlex, this.rightFlex, this.offset);
}

class ProjectsSection extends StatelessWidget {
  final bool isDesktop;

  const ProjectsSection({Key? key, required this.isDesktop}) : super(key: key);

  // Edit titles, categories, colors and icons. Add `image:` when you have
  // screenshots, e.g. image: 'assets/images/tea_leaf.png'
  static const _projects = [
    _Project(
      title: 'TEA LEAF DETECTION',
      category: 'MOBILE APP — 2026',
      color: Color(0xFFC25B5B),
      icon: Icons.eco,
      image: 'assets/images/Tea_Leaf_Disease.png',
    ),
    _Project(
      title: 'NEWS QUIZ APP',
      category: 'GENERATIVE AI — 2026',
      color: Color(0xFF4F83B5),
      icon: Icons.newspaper,
      image: 'assets/images/Quizy_AI-Powered.png',
    ),
    _Project(
      title: 'Restaurant Web-Tholua',
      category: 'WEB APP — 2025',
      color: Color(0xFF3A8486),
      icon: Icons.code,
      image: 'assets/images/Tholua.png',
    ),
    _Project(
      title: 'Waste Management System',
      category: 'Android App — 2026',
      color: Color(0xFF7A8C38),
      icon: Icons.cloud_done,
      image: 'assets/images/waste_management.png',
    ),
    _Project(
      title: 'Online Watch Movie', // <- change
      category: 'Web App — 2026', // <- change
      color: Color(0xFFB27BCB),
      icon: Icons.rocket_launch,
      image: 'assets/images/JustUs_ Watch.png',
    ),
    _Project(
      title: 'Community-Wallet', // <- change
      category: 'Backend — 2026', // <- change
      color: Color(0xFFD48A3C),
      icon: Icons.storage,
      image: 'assets/images/community-wallet.png',
    ),
  ];

  // Row 1: wide-left / narrow-right, Row 2: narrow-left / wide-right,
  // Row 3: equal. Repeats if you add more projects.
  static const _rows = [
    _RowSpec(95, 66, 0.095),
    _RowSpec(66, 95, 0.119),
    _RowSpec(1, 1, 0.089),
  ];

  @override
  Widget build(BuildContext context) {
    final textColor = Theme.of(context).colorScheme.onSurface;
    final accent = Colors.deepOrange.shade400;

    final header = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'FEATURED WORK',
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
        const SizedBox(height: 16),
        Text(
          'SELECTED WORK',
          style: TextStyle(
            fontSize: isDesktop ? 48 : 30,
            fontWeight: FontWeight.w800,
            letterSpacing: -1,
            color: textColor,
            height: 1.1,
          ),
        ),
      ],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        header,
        SizedBox(height: isDesktop ? 64 : 32),
        LayoutBuilder(
          builder: (context, constraints) {
            final w = constraints.maxWidth;
            final cut = isDesktop ? (w * 0.033).clamp(36.0, 60.0) : 36.0;

            Widget card(int i) => _ProjectCard(
              project: _projects[i],
              number: (i + 1).toString().padLeft(2, '0'),
              isDesktop: isDesktop,
              accent: accent,
              cut: cut,
            );

            // ---------- Mobile: single column ----------
            if (!isDesktop) {
              return Column(
                children: [
                  for (int i = 0; i < _projects.length; i++) ...[
                    card(i),
                    if (i != _projects.length - 1) const SizedBox(height: 32),
                  ],
                ],
              );
            }

            // ---------- Desktop: rows like the template ----------
            final gap = w * 0.042; // space between the two columns
            final rowGap = w * 0.014; // small space between rows
            final rowCount = (_projects.length / 2).ceil();

            return Column(
              children: [
                for (int r = 0; r < rowCount; r++)
                  Padding(
                    padding: EdgeInsets.only(top: r == 0 ? 0 : rowGap),
                    child: _buildRow(r, card, w, gap),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _buildRow(int r, Widget Function(int) card, double w, double gap) {
    final spec = _rows[r % _rows.length];
    final leftIndex = r * 2;
    final rightIndex = r * 2 + 1;
    final hasRight = rightIndex < _projects.length;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: spec.leftFlex, child: card(leftIndex)),
        SizedBox(width: gap),
        Expanded(
          flex: spec.rightFlex,
          child: hasRight
              ? Padding(
                  padding: EdgeInsets.only(top: w * spec.offset),
                  child: card(rightIndex),
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }
}

class _CutCornerClipper extends CustomClipper<Path> {
  final double cut;
  const _CutCornerClipper(this.cut);

  @override
  Path getClip(Size size) {
    return Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width, size.height - cut)
      ..lineTo(size.width - cut, size.height)
      ..lineTo(0, size.height)
      ..close();
  }

  @override
  bool shouldReclip(covariant _CutCornerClipper old) => old.cut != cut;
}

class _ProjectCard extends StatefulWidget {
  final _Project project;
  final String number;
  final bool isDesktop;
  final Color accent;
  final double cut;

  const _ProjectCard({
    required this.project,
    required this.number,
    required this.isDesktop,
    required this.accent,
    required this.cut,
  });

  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final p = widget.project;
    final cut = widget.cut;
    final pad = widget.isDesktop ? 30.0 : 20.0;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AspectRatio(
        aspectRatio: 1.5, // every card in the template is 3:2
        child: ClipPath(
          clipper: _CutCornerClipper(cut),
          child: Stack(
            fit: StackFit.expand,
            children: [
              AnimatedScale(
                scale: _hovered ? 1.05 : 1.0,
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeOut,
                child: p.image != null
                    ? Image.asset(
                        p.image!,
                        fit: BoxFit.contain,
                        errorBuilder: (_, __, ___) => _fallback(p),
                      )
                    : _fallback(p),
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.center,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.75),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: pad - 6,
                right: pad,
                child: Text(
                  widget.number,
                  style: TextStyle(
                    color: widget.accent,
                    fontSize: widget.isDesktop ? 20 : 16,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 2,
                  ),
                ),
              ),
              Positioned(
                left: pad,
                bottom: pad,
                right: pad + cut / 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      p.category,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.7),
                        fontSize: widget.isDesktop ? 13 : 11,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            p.title,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: widget.isDesktop ? 28 : 22,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.5,
                              height: 1.1,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        AnimatedSlide(
                          offset: _hovered
                              ? const Offset(0.25, -0.25)
                              : Offset.zero,
                          duration: const Duration(milliseconds: 250),
                          child: Icon(
                            Icons.north_east,
                            color: widget.accent,
                            size: widget.isDesktop ? 22 : 18,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _fallback(_Project p) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [p.color, Color.lerp(p.color, Colors.black, 0.45)!],
        ),
      ),
      child: Center(
        child: Icon(
          p.icon,
          size: widget.isDesktop ? 96 : 64,
          color: Colors.white.withOpacity(0.25),
        ),
      ),
    );
  }
}
