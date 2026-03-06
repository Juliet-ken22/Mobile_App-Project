import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

// ── Theme Constants ──────────────────────────────────────────────────────────
const _kBg = Color(0xFF1E1F29);
const _kCardBg = Color(0xFF2C2E3E);
const _kPurple = Color(0xFF5B4FE8);
const _kPurpleLight = Color(0xFF7B6FF0);
const _kTextMuted = Color(0xFF8B8FA8);

// ── Public Data Models ───────────────────────────────────────────────────────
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

class FloatingIconData {
  final IconData icon;
  final Color color;
  final double xAlignment; 
  final double yAlignment;

  const FloatingIconData({
    required this.icon,
    required this.color,
    required this.xAlignment,
    required this.yAlignment,
  });
}

class OnboardingData {
  final String tag;
  final String title;
  final String description;
  final List<PlatformTile> platforms;
  final List<FloatingIconData> floatingIcons;

  const OnboardingData({
    required this.tag,
    required this.title,
    required this.description,
    required this.platforms,
    required this.floatingIcons,
  });
}

// ── Screen ───────────────────────────────────────────────────────────────────
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  static const List<OnboardingData> _pages = [
    OnboardingData(
      tag: 'ALL-IN-ONE',
      title: 'All-in-One Growth',
      description: 'Manage all your social accounts\nfrom a single dashboard.',
      platforms: [
        PlatformTile(icon: Icons.star_rounded, color: Color(0xFF1877F2), label: 'Facebook'),
        PlatformTile(icon: Icons.camera_alt_rounded, color: Color(0xFFE1306C), label: 'Instagram'),
        PlatformTile(icon: Icons.close_rounded, color: Colors.white, label: 'X'),
        PlatformTile(icon: Icons.movie_filter_rounded, color: Colors.white, label: 'TikTok'),
      ],
      floatingIcons: [
        FloatingIconData(icon: Icons.trending_up_rounded, color: Color(0xFF5B4FE8), xAlignment: 0.8, yAlignment: -0.3),
        FloatingIconData(icon: Icons.bar_chart_rounded, color: Color(0xFF5B4FE8), xAlignment: -0.8, yAlignment: 0.2),
      ],
    ),
    OnboardingData(
      tag: 'CREATE',
      title: 'Create & Schedule\nWith Ease',
      description: 'Write once, publish everywhere.\nSchedule posts at the perfect time.',
      platforms: [
        PlatformTile(icon: Icons.edit_rounded, color: Color(0xFF5B4FE8), label: 'Compose'),
        PlatformTile(icon: Icons.schedule_rounded, color: Color(0xFF00B4D8), label: 'Schedule'),
        PlatformTile(icon: Icons.image_rounded, color: Color(0xFFFF6B6B), label: 'Media'),
        PlatformTile(icon: Icons.auto_awesome_rounded, color: Color(0xFFFFD166), label: 'AI'),
      ],
      floatingIcons: [
        FloatingIconData(icon: Icons.auto_awesome_rounded, color: Color(0xFFFFD166), xAlignment: 0.8, yAlignment: -0.3),
        FloatingIconData(icon: Icons.check_circle_rounded, color: Color(0xFF06D6A0), xAlignment: -0.8, yAlignment: 0.2),
      ],
    ),
    OnboardingData(
      tag: 'ANALYTICS',
      title: 'Track Your\nGrowth Daily',
      description: 'Monitor reach, engagement and\nperformance across all platforms.',
      platforms: [
        PlatformTile(icon: Icons.people_rounded, color: Color(0xFF1877F2), label: 'Reach'),
        PlatformTile(icon: Icons.favorite_rounded, color: Color(0xFFE1306C), label: 'Likes'),
        PlatformTile(icon: Icons.repeat_rounded, color: Color(0xFF00B4D8), label: 'Shares'),
        PlatformTile(icon: Icons.visibility_rounded, color: Color(0xFF5B4FE8), label: 'Views'),
      ],
      floatingIcons: [
        FloatingIconData(icon: Icons.trending_up_rounded, color: Color(0xFF06D6A0), xAlignment: 0.8, yAlignment: -0.3),
        FloatingIconData(icon: Icons.insights_rounded, color: Color(0xFF5B4FE8), xAlignment: -0.8, yAlignment: 0.2),
      ],
    ),
  ];

  Future<void> _finishOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('hasSeenOnboarding', true);
    if (!mounted) return;
    context.go('/register');
  }

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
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
            // ── Top bar ───────────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/creova_logo.png',
                    width: 28,
                    height: 28,
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) => Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: _kPurple,
                        borderRadius: BorderRadius.circular(7),
                      ),
                      child: const Icon(Icons.hub_rounded,
                          size: 16, color: Colors.white),
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'Creova',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.3,
                    ),
                  ),
                ],
              ),
            ),

            // ── Page content — Expanded prevents overflow ─────────────────
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (i) => setState(() => _currentPage = i),
                itemCount: _pages.length,
                itemBuilder: (_, i) => _OnboardingPage(data: _pages[i]),
              ),
            ),

            // ── Dot indicators ────────────────────────────────────────────
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _pages.length,
                (i) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: _currentPage == i ? 24 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: _currentPage == i
                        ? _kPurple
                        : Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // ── Get Started button ────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: SizedBox(
                width: double.infinity,
                height: 54,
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
                    _currentPage == _pages.length - 1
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

            const SizedBox(height: 16),

            // ── Already have an account ───────────────────────────────────
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Already have an account? ',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.5),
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

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

// ── Onboarding Page ──────────────────────────────────────────────────────────
class _OnboardingPage extends StatelessWidget {
  final OnboardingData data;
  const _OnboardingPage({required this.data});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: LayoutBuilder(
        // ✅ FIX: Use LayoutBuilder to determine exact space available
        builder: (context, constraints) {
          final availableHeight = constraints.maxHeight;
          
          // Phone takes 50% of height, Text takes 40%
          final phoneHeight = availableHeight * 0.50;
          final textHeight = availableHeight * 0.40;

          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Phone Mockup - Fixed height based on percentage
              SizedBox(
                height: phoneHeight,
                child: const Center(child: PhoneMockupWidget()),
              ),

              const SizedBox(height: 16),

              // Text Section - Fixed height based on percentage
              SizedBox(
                height: textHeight,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      data.title,
                      textAlign: TextAlign.center,
                      maxLines: 3, // Prevent title from growing too big
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24, 
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      data.description,
                      textAlign: TextAlign.center,
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: _kTextMuted,
                        fontSize: 13,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

// ── Phone Mockup ─────────────────────────────────────────────────────────────
class PhoneMockupWidget extends StatelessWidget {
  const PhoneMockupWidget({super.key});

  @override
  Widget build(BuildContext context) {
    // We use a fixed width to ensure it looks like a phone, not a tablet
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 240),
      child: AspectRatio(
        aspectRatio: 0.73, 
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // Phone frame
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: _kCardBg,
                borderRadius: BorderRadius.circular(32),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.10),
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: _kPurple.withValues(alpha: 0.12),
                    blurRadius: 40,
                    spreadRadius: 4,
                  ),
                ],
              ),
              child: Column(
                children: [
                  const SizedBox(height: 14),
                  // Notch
                  Container(
                    width: 50,
                    height: 5,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                  const SizedBox(height: 20),
                  // 2×2 grid
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: const [
                            IconPlaceholder(color: Color(0xFF1877F2)),
                            IconPlaceholder(color: Color(0xFFE1306C)),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: const [
                            IconPlaceholder(color: Colors.white),
                            IconPlaceholder(color: Colors.white),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  // Home bar
                  Container(
                    width: 44,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: _kPurple.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Helper for static icons since we removed data access from widget
class IconPlaceholder extends StatelessWidget {
  final Color color;
  const IconPlaceholder({super.key, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 64,
      height: 64,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: color.withValues(alpha: 0.22),
          width: 1,
        ),
      ),
      child: Icon(Icons.apps, color: color, size: 28),
    );
  }
}