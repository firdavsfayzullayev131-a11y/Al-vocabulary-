import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

// ======================= THEME =======================

class C {
  static const ink = Color(0xFF1E1B4B);
  static const primary = Color(0xFF5B3FE0);
  static const indigo = Color(0xFF2A1FA6);
  static const lavender = Color(0xFFEEEBFF);
  static const pill = Color(0xFFDCD6FF);
  static const muted = Color(0xFF8C89B5);
  static const subtle = Color(0xFF6B6896);
}

const headerGradient = LinearGradient(
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  colors: [Color(0xFF2A1FA6), Color(0xFF4B35D4), C.lavender],
  stops: [0.0, 0.45, 1.0],
);

const brandGradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [Color(0xFF2F3FD0), Color(0xFF7B3FE4), Color(0xFF9B4DF0)],
);

List<BoxShadow> softShadow(Color c, [int alpha = 60]) => [
      BoxShadow(
        color: c.withAlpha(alpha),
        blurRadius: 16,
        offset: const Offset(0, 8),
      ),
    ];

// ======================= WIDGETS =======================

class SectionHeader extends StatelessWidget {
  final String emoji, title;
  final VoidCallback? onSeeAll;
  const SectionHeader(this.emoji, this.title, {super.key, this.onSeeAll});

  @override
  Widget build(BuildContext context) => Row(children: [
        Text(emoji, style: const TextStyle(fontSize: 28)),
        const SizedBox(width: 8),
        Text(title,
            style: const TextStyle(
                fontSize: 21, fontWeight: FontWeight.w800, color: C.ink)),
        const Spacer(),
        GestureDetector(
          onTap: onSeeAll,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
                color: C.pill, borderRadius: BorderRadius.circular(20)),
            child: const Row(mainAxisSize: MainAxisSize.min, children: [
              Text('See All',
                  style: TextStyle(
                      color: C.primary,
                      fontWeight: FontWeight.w700,
                      fontSize: 14)),
              SizedBox(width: 4),
              Icon(Icons.arrow_forward_rounded, size: 16, color: C.primary),
            ]),
          ),
        ),
      ]);
}

class PillButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final bool filled, arrow;
  const PillButton(this.label,
      {super.key, this.onTap, this.filled = false, this.arrow = true});

  @override
  Widget build(BuildContext context) {
    final fg = filled ? Colors.white : C.ink;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        decoration: BoxDecoration(
          color: filled ? C.primary : Colors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: softShadow(C.indigo, 40),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Text(label,
              style: TextStyle(
                  color: fg, fontWeight: FontWeight.w800, fontSize: 15)),
          if (arrow) ...[
            const SizedBox(width: 6),
            Icon(Icons.arrow_forward_rounded, size: 16, color: fg),
          ],
        ]),
      ),
    );
  }
}

class CircleBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  const CircleBtn(this.icon, {super.key, this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white.withAlpha(40),
            border: Border.all(color: Colors.white.withAlpha(70)),
          ),
          child: Icon(icon, color: Colors.white, size: 26),
        ),
      );
}

class Avatar extends StatelessWidget {
  final double size, radius;
  const Avatar({super.key, required this.size, required this.radius});

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: const Color(0xFFCFC8FF),
          borderRadius: BorderRadius.circular(radius),
          border: Border.all(color: Colors.white, width: 2),
        ),
        child: Text('🧑‍💻', style: TextStyle(fontSize: size * 0.52)),
      );
}

class PremiumChip extends StatelessWidget {
  final bool glass;
  const PremiumChip({super.key, this.glass = false});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: glass ? Colors.white.withAlpha(50) : C.primary,
          borderRadius: BorderRadius.circular(14),
        ),
        child: const Row(mainAxisSize: MainAxisSize.min, children: [
          Text('👑', style: TextStyle(fontSize: 12)),
          SizedBox(width: 4),
          Text('Premium',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w700)),
        ]),
      );
}

Widget tileGrid(List<Widget> children) => GridView.count(
      crossAxisCount: 3,
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      childAspectRatio: 1.0,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      children: children,
    );

class GradientTile extends StatelessWidget {
  final String emoji, title, subtitle;
  final List<Color> colors;
  final Color textColor;
  const GradientTile({
    super.key,
    required this.emoji,
    required this.title,
    required this.subtitle,
    required this.colors,
    this.textColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: colors),
          borderRadius: BorderRadius.circular(24),
          boxShadow: softShadow(colors.last),
        ),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text(emoji, style: const TextStyle(fontSize: 36)),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(title,
                style: TextStyle(
                    color: textColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w800)),
          ),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(subtitle,
                style: TextStyle(color: textColor.withAlpha(215), fontSize: 11)),
          ),
        ]),
      );
}

class GlassTile extends StatelessWidget {
  final String emoji, label;
  const GlassTile(this.emoji, this.label, {super.key});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white.withAlpha(170),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: Colors.white),
          boxShadow: softShadow(C.primary, 28),
        ),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text(emoji, style: const TextStyle(fontSize: 36)),
          const SizedBox(height: 6),
          Text(label,
              textAlign: TextAlign.center,
              maxLines: 2,
              style: const TextStyle(
                  color: C.ink,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  height: 1.15)),
        ]),
      );
}

class AppBottomNav extends StatelessWidget {
  final int index;
  final ValueChanged<int> onTap;
  const AppBottomNav({super.key, required this.index, required this.onTap});

  Widget _item(int i, IconData icon, String label) {
    final on = index == i;
    final color = on ? C.primary : C.muted;
    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => onTap(i),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(icon, size: 28, color: color),
          const SizedBox(height: 2),
          Text(label,
              style: TextStyle(
                  fontSize: 12,
                  color: color,
                  fontWeight: on ? FontWeight.w800 : FontWeight.w500)),
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.of(context).padding.bottom;
    final learnOn = index == 2;
    return SizedBox(
      height: 112 + bottom,
      child: Stack(clipBehavior: Clip.none, children: [
        Positioned(
          left: 12,
          right: 12,
          bottom: 10 + bottom,
          height: 74,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white.withAlpha(242),
              borderRadius: BorderRadius.circular(34),
              boxShadow: softShadow(C.primary, 50),
            ),
            child: Row(children: [
              _item(0, Icons.home_rounded, 'Home'),
              _item(1, Icons.menu_book_rounded, 'Library'),
              Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => onTap(2),
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Text('Learn',
                          style: TextStyle(
                              fontSize: 12,
                              color: learnOn ? C.primary : C.muted,
                              fontWeight:
                                  learnOn ? FontWeight.w800 : FontWeight.w500)),
                    ),
                  ),
                ),
              ),
              _item(3, Icons.sports_mma_rounded, 'Battle'),
              _item(4, Icons.person_rounded, 'Profile'),
            ]),
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 38 + bottom,
          child: Center(
            child: GestureDetector(
              onTap: () => onTap(2),
              child: Container(
                width: 66,
                height: 66,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF8B5CFF), Color(0xFF4B35D4)],
                  ),
                  border: Border.all(color: Colors.white, width: 4),
                  boxShadow: softShadow(C.primary, 110),
                ),
                child: const Icon(Icons.school_rounded,
                    color: Colors.white, size: 32),
              ),
            ),
          ),
        ),
      ]),
    );
  }
}

// ======================= HOME =======================

class HomeScreen extends StatelessWidget {
  final VoidCallback onSeeAll;
  const HomeScreen({super.key, required this.onSeeAll});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Stack(children: [
        const Positioned(
          top: 0,
          left: 0,
          right: 0,
          height: 400,
          child: DecoratedBox(
              decoration: BoxDecoration(gradient: headerGradient)),
        ),
        SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 120),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              _header(),
              const SizedBox(height: 16),
              _profileCard(),
              const SizedBox(height: 16),
              _premiumBanner(),
              const SizedBox(height: 12),
              _dots(),
              const SizedBox(height: 18),
              SectionHeader('🚀', 'Learning Tools', onSeeAll: onSeeAll),
              const SizedBox(height: 12),
              tileGrid(const [
                GradientTile(
                    emoji: '🗂️',
                    title: 'Flashcards',
                    subtitle: 'Learn words',
                    colors: [Color(0xFF5B9DFF), Color(0xFF3B5BDB)]),
                GradientTile(
                    emoji: '📖',
                    title: 'Articles',
                    subtitle: 'Read & Learn',
                    colors: [Color(0xFF34D6B0), Color(0xFF0E9F85)]),
                GradientTile(
                    emoji: '▶️',
                    title: 'Idiom Clips',
                    subtitle: 'Learn Idioms',
                    colors: [Color(0xFFB07BFF), Color(0xFF7C3AED)]),
                GradientTile(
                    emoji: '🎮',
                    title: 'Word Games',
                    subtitle: 'Play & Learn',
                    colors: [Color(0xFFFFA340), Color(0xFFF26A1B)]),
                GradientTile(
                    emoji: '⚡',
                    title: 'Daily Quiz',
                    subtitle: 'Test your skills',
                    colors: [Color(0xFFA6E84F), Color(0xFF4CAF1F)]),
                GradientTile(
                    emoji: '🐝',
                    title: 'Spelling Bee',
                    subtitle: 'Spell correctly',
                    textColor: C.ink,
                    colors: [Color(0xFFFFDE59), Color(0xFFF5B400)]),
              ]),
              const SizedBox(height: 18),
              SectionHeader('🏆', 'Tests', onSeeAll: onSeeAll),
              const SizedBox(height: 12),
              _cefrCard(),
            ]),
          ),
        ),
      ]),
    );
  }

  Widget _header() => Row(children: [
        const Text('🎓', style: TextStyle(fontSize: 50)),
        const SizedBox(width: 10),
        const Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('AI Vocabulary\nMaster',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 23,
                    fontWeight: FontWeight.w800,
                    height: 1.1)),
            SizedBox(height: 4),
            Text('Learn • Practice • Excel',
                style: TextStyle(color: Color(0xCCFFFFFF), fontSize: 13)),
          ]),
        ),
        Stack(clipBehavior: Clip.none, children: [
          const CircleBtn(Icons.notifications_rounded),
          Positioned(
            right: -2,
            top: -4,
            child: Container(
              width: 22,
              height: 22,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                  color: Color(0xFFFF4D5E), shape: BoxShape.circle),
              child: const Text('2',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w800)),
            ),
          ),
        ]),
        const SizedBox(width: 10),
        const Avatar(size: 48, radius: 24),
        const Icon(Icons.keyboard_arrow_down_rounded, color: Colors.white),
      ]);

  Widget _stat(String emoji, String value, String label) => Row(children: [
        Text(emoji, style: const TextStyle(fontSize: 26)),
        const SizedBox(width: 6),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(value,
              style: const TextStyle(
                  fontSize: 18, fontWeight: FontWeight.w800, color: C.ink)),
          Text(label, style: const TextStyle(fontSize: 12, color: C.subtle)),
        ]),
      ]);

  Widget _profileCard() => Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white.withAlpha(215),
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: Colors.white),
          boxShadow: softShadow(C.primary, 40),
        ),
        child: Row(children: [
          const Avatar(size: 70, radius: 22),
          const SizedBox(width: 14),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Row(children: [
                Flexible(
                  child: Text('Firdavs Fayzullayev',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          color: C.ink)),
                ),
                SizedBox(width: 8),
                PremiumChip(),
              ]),
              const SizedBox(height: 8),
              Row(children: [
                _stat('🔥', '83', 'Streak'),
                Container(
                    width: 1,
                    height: 30,
                    margin: const EdgeInsets.symmetric(horizontal: 14),
                    color: C.pill),
                _stat('💎', '10', 'XP'),
              ]),
            ]),
          ),
          const Icon(Icons.chevron_right_rounded, color: C.muted),
        ]),
      );

  Widget _premiumBanner() => Container(
        height: 250,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: brandGradient,
          borderRadius: BorderRadius.circular(30),
          boxShadow: softShadow(C.primary, 90),
        ),
        child: Stack(children: [
          Positioned(
            right: -20,
            top: 40,
            child: Container(
              width: 190,
              height: 190,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                    colors: [Colors.white.withAlpha(60), Colors.transparent]),
              ),
            ),
          ),
          Positioned(
            right: 14,
            top: 60,
            child: Transform.rotate(
                angle: 0.12,
                child: const Text('👑', style: TextStyle(fontSize: 96))),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const PremiumChip(glass: true),
              const SizedBox(height: 14),
              const Text('Unlock Your\nFull Learning Power',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 27,
                      fontWeight: FontWeight.w800,
                      height: 1.15)),
              const SizedBox(height: 8),
              Text('Get access to advanced features\nand achieve more!',
                  style: TextStyle(
                      color: Colors.white.withAlpha(220), fontSize: 14)),
              const Spacer(),
              const PillButton('Go Premium ✨', arrow: false),
            ]),
          ),
        ]),
      );

  Widget _dots() => Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        Container(
            width: 24,
            height: 8,
            decoration: BoxDecoration(
                color: C.primary, borderRadius: BorderRadius.circular(4))),
        for (var i = 0; i < 4; i++)
          Container(
              width: 8,
              height: 8,
              margin: const EdgeInsets.only(left: 6),
              decoration: const BoxDecoration(
                  color: Color(0xFFC9C2F5), shape: BoxShape.circle)),
      ]);

  Widget _cefrCard() => Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
        
