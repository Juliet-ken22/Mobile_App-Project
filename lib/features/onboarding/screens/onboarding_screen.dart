import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

// ── Theme Constants ──────────────────────────────────────────────────────────
const _kBg = Color(0xFF0D0E1A);
const _kCardBg = Color(0xFF1A1B2E);
const _kPurple = Color(0xFF5B4FE8);
const _kPurpleLight = Color(0xFF7B6FF0);
const _kTextMuted = Color(0xFF8B8FA8);

// ── Data Models ───────────────────────────────────────────────────────────────
class PlatformTile {
  final IconData icon;
  final Color color;
  final String label;
  const PlatformTile({
    required this.icon,
    required this.color,
    required this.label,
  });
}

class OnboardingSlide {
  final String title;
  final String description;
  final List<PlatformTile> platforms;
  final IconData leftBadgeIcon;
  final Color leftBadgeColor;
  final IconData rightBadgeIcon;
  final Color rightBadgeColor;

  const OnboardingSlide({
    required this.title,
    required this.description,
    required this.platforms,
    required this.leftBadgeIcon,
    required this.leftBadgeColor,
    required this.rightBadgeIcon,
    required this.rightBadgeColor,
  });
}

// ── Reusable Creova Logo Widget ─────────────────────────────────────────────
class CreovaLogo extends StatelessWidget {
  final double size;
  const CreovaLogo({super.key, this.size = 36});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(size * 0.18),
      decoration: BoxDecoration(
        color: Colors.white, // White background
        borderRadius: BorderRadius.circular(size * 0.25),
      ),
      child: Image.asset(
        'assets/images/creova_logo.png',
        fit: BoxFit.contain,
        errorBuilder: (_, __, ___) => const Icon(
          Icons.hub_rounded,
          color: Colors.black,
        ),
      ),
    );
  }
}

// ── Screen ────────────────────────────────────────────────────────────────────
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  static const List<OnboardingSlide> _slides = [
    OnboardingSlide(
      title: 'All-in-One Growth',
      description:
          'Manage all your social accounts\nfrom a single dashboard.',
      platforms: [
        PlatformTile(
            icon: Icons.emoji_events_rounded,
            color: Color(0xFF1877F2),
            label: 'Facebook'),
        PlatformTile(
            icon: Icons.camera_alt_rounded,
            color: Color(0xFFE1306C),
            label: 'Instagram'),
        PlatformTile(icon: Icons.close_rounded, color: Colors.white, label: 'X'),
        PlatformTile(
            icon: Icons.movie_filter_rounded, color: Colors.white, label: 'TikTok'),
      ],
      leftBadgeIcon: Icons.bar_chart_rounded,
      leftBadgeColor: Color(0xFF5B4FE8),
      rightBadgeIcon: Icons.trending_up_rounded,
      rightBadgeColor: Color(0xFF5B4FE8),
    ),
    OnboardingSlide(
      title: 'Create & Schedule\nWith Ease',
      description:
          'Write once, publish everywhere.\nSchedule posts at the perfect time.',
      platforms: [
        PlatformTile(
            icon: Icons.edit_rounded, color: Color(0xFF5B4FE8), label: 'Compose'),
        PlatformTile(
            icon: Icons.schedule_rounded,
            color: Color(0xFF00B4D8),
            label: 'Schedule'),
        PlatformTile(
            icon: Icons.image_rounded, color: Color(0xFFFF6B6B), label: 'Media'),
        PlatformTile(
            icon: Icons.auto_awesome_rounded,
            color: Color(0xFFFFD166),
            label: 'AI'),
      ],
      leftBadgeIcon: Icons.bar_chart_rounded,
      leftBadgeColor: Color(0xFF5B4FE8),
      rightBadgeIcon: Icons.auto_awesome_rounded,
      rightBadgeColor: Color(0xFFFFD166),
    ),
    OnboardingSlide(
      title: 'Track Your\nGrowth Daily',
      description:
          'Monitor reach, engagement and\nperformance across all platforms.',
      platforms: [
        PlatformTile(icon: Icons.people_rounded, color: Color(0xFF1877F2), label: 'Reach'),
        PlatformTile(icon: Icons.favorite_rounded, color: Color(0xFFE1306C), label: 'Likes'),
        PlatformTile(icon: Icons.repeat_rounded, color: Color(0xFF00B4D8), label: 'Shares'),
        PlatformTile(icon: Icons.visibility_rounded, color: Color(0xFF5B4FE8), label: 'Views'),
      ],
      leftBadgeIcon: Icons.bar_chart_rounded,
      leftBadgeColor: Color(0xFF5B4FE8),
      rightBadgeIcon: Icons.insights_rounded,
      rightBadgeColor: Color(0xFF06D6A0),
    ),
  ];

  Future<void> _finishOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('hasSeenOnboarding', true);
    if (!mounted) return;
    context.go('/register');
  }

  void _nextPage() {
    if (_currentPage < _slides.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      _finishOnboarding();
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _kBg,
      body: SafeArea(
        child: Column(
          children: [
            // ── Top logo bar ──────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // ✅ Reusable logo with white background
                  const CreovaLogo(size: 36),
                  const SizedBox(width: 10),
                  const Text(
                    'Creova',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.3,
                    ),
                  ),
                ],
              ),
            ),

            // ── PageView — Expanded so it fills all remaining space ────────
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (i) => setState(() => _currentPage = i),
                itemCount: _slides.length,
                itemBuilder: (_, i) => _SlidePage(slide: _slides[i]),
              ),
            ),

            // ── Dot indicators ────────────────────────────────────────────
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _slides.length,
                (i) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: _currentPage == i ? 28 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: _currentPage == i
                        ? _kPurple
                        : Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // ── Button ────────────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: _nextPage,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _kPurple,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Text(
                    _currentPage == _slides.length - 1
                        ? 'Get Started'
                        : 'Next',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 14),

            // ── Log In link ───────────────────────────────────────────────
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Already have an account? ',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.45),
                    fontSize: 14,
                  ),
                ),
                GestureDetector(
                  onTap: () => context.go('/login'),
                  child: const Text(
                    'Log In',
                    style: TextStyle(
                      color: _kPurpleLight,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

// ── Slide Page ────────────────────────────────────────────────────────────────
class _SlidePage extends StatelessWidget {
  final OnboardingSlide slide;
  const _SlidePage({required this.slide});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          // Phone mockup with floating badges — Expanded to use space
          Expanded(
            flex: 6,
            child: Center(
              child: _PhoneWithBadges(slide: slide),
            ),
          ),

          // Text section — fixed, no overflow
          Expanded(
            flex: 4,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  slide.title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    height: 1.2,
                    letterSpacing: -0.3,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  slide.description,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: _kTextMuted,
                    fontSize: 15,
                    height: 1.6,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Phone Mockup with Side Badges ─────────────────────────────────────────────
class _PhoneWithBadges extends StatelessWidget {
  final OnboardingSlide slide;
  const _PhoneWithBadges({required this.slide});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final maxH = constraints.maxHeight;
        final phoneH = maxH.clamp(200.0, 320.0);
        final phoneW = phoneH * 0.68;

        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // LEFT badge
            _SideBadge(icon: slide.leftBadgeIcon, color: slide.leftBadgeColor),
            const SizedBox(width: 12),
            // Phone frame
            _PhoneFrame(
              width: phoneW,
              height: phoneH,
              platforms: slide.platforms,
            ),
            const SizedBox(width: 12),
            // RIGHT badge
            _SideBadge(icon: slide.rightBadgeIcon, color: slide.rightBadgeColor),
          ],
        );
      },
    );
  }
}

// ── Side Badge ────────────────────────────────────────────────────────────────
class _SideBadge extends StatelessWidget {
  final IconData icon;
  final Color color;
  const _SideBadge({required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 52,
      height: 52,
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withOpacity(0.3), width: 1),
      ),
      child: Icon(icon, color: color, size: 24),
    );
  }
}

// ── Phone Frame ───────────────────────────────────────────────────────────────
class _PhoneFrame extends StatelessWidget {
  final double width;
  final double height;
  final List<PlatformTile> platforms;
  const _PhoneFrame({
    required this.width,
    required this.height,
    required this.platforms,
  });

  @override
  Widget build(BuildContext context) {
    final iconSize = (width * 0.27).clamp(44.0, 68.0);

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: _kCardBg,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(
          color: Colors.white.withOpacity(0.08),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: _kPurple.withOpacity(0.18),
            blurRadius: 40,
            spreadRadius: 4,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Background image
            Image.asset(
              'assets/images/avatar.png',
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF1A2535), Color(0xFF0D1520)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
            ),
            // Dark overlay so icons are visible over image
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withOpacity(0.15),
                    Colors.black.withOpacity(0.45),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
            Column(
              children: [
                const SizedBox(height: 14),
                Container(
                  width: 48,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.25),
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                const Spacer(),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.08),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _AppIcon(tile: platforms[0], size: iconSize),
                          _AppIcon(tile: platforms[1], size: iconSize),
                        ],
                      ),
                      SizedBox(height: height * 0.04),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _AppIcon(tile: platforms[2], size: iconSize),
                          _AppIcon(tile: platforms[3], size: iconSize),
                        ],
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                Container(
                  width: 44,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 14),
                  decoration: BoxDecoration(
                    color: _kPurple.withOpacity(0.6),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ── App Icon ──────────────────────────────────────────────────────────────────
class _AppIcon extends StatelessWidget {
  final PlatformTile tile;
  final double size;
  const _AppIcon({required this.tile, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: tile.color == Colors.white
            ? Colors.black.withOpacity(0.85)
            : tile.color.withOpacity(0.90),
        borderRadius: BorderRadius.circular(size * 0.22),
      ),
      child: Icon(tile.icon, color: Colors.white, size: size * 0.46),
    );
  }
}