import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

// ── Theme Constants ──────────────────────────────────────────────────────────
const _kBg = Color(0xFF08090F);
const _kCardBg = Color(0xFF13141F);
const _kPurple = Color(0xFF5B4FE8);
const _kTextMuted = Color(0xFF8B8FA8);
const _kBorder = Color(0xFF2A2B3D);

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    _HomePage(),
    _PlanPage(),
    _StatsPage(),
    _ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _kBg,
      body: _pages[_currentIndex],
      floatingActionButton: _currentIndex == 0
          ? GestureDetector(
              onTap: () => context.go('/create-post'),
              child: Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF7B6FF0), _kPurple],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: _kPurple.withValues(alpha: 0.4),
                      blurRadius: 16,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: const Icon(Icons.add_rounded, color: Colors.white, size: 28),
              ),
            )
          : null,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: _BottomNav(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
      ),
    );
  }
}

// ── Bottom Navigation Bar ────────────────────────────────────────────────────
class _BottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  const _BottomNav({required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: _kCardBg,
        border: Border(top: BorderSide(color: _kBorder, width: 1)),
      ),
      child: SafeArea(
        child: SizedBox(
          height: 64,
          child: Row(
            children: [
              _NavItem(icon: Icons.grid_view_rounded, label: 'HOME', index: 0, currentIndex: currentIndex, onTap: onTap),
              _NavItem(icon: Icons.calendar_month_rounded, label: 'PLAN', index: 1, currentIndex: currentIndex, onTap: onTap),
              const Expanded(child: SizedBox()), // FAB space
              _NavItem(icon: Icons.show_chart_rounded, label: 'STATS', index: 2, currentIndex: currentIndex, onTap: onTap),
              _NavItem(icon: Icons.person_outline_rounded, label: 'PROFILE', index: 3, currentIndex: currentIndex, onTap: onTap),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final int index;
  final int currentIndex;
  final ValueChanged<int> onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.index,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isActive = index == currentIndex;
    return Expanded(
      child: GestureDetector(
        onTap: () => onTap(index),
        behavior: HitTestBehavior.opaque,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: isActive ? _kPurple : _kTextMuted, size: 22),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isActive ? _kPurple : _kTextMuted,
                fontSize: 10,
                fontWeight: isActive ? FontWeight.w700 : FontWeight.w400,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── HOME PAGE ────────────────────────────────────────────────────────────────
class _HomePage extends StatelessWidget {
  const _HomePage();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            // Header row
            Row(
              children: [
                // Avatar
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: _kPurple, width: 2),
                    image: const DecorationImage(
                      image: AssetImage('assets/images/avatar.png'),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                            color: const Color(0xFF00E676),
                            shape: BoxShape.circle,
                            border: Border.all(color: _kBg, width: 2),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome back,',
                      style: TextStyle(
                        color: _kTextMuted,
                        fontSize: 13,
                      ),
                    ),
                    const Text(
                      'Juma!',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                // Notification bell
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: _kCardBg,
                    shape: BoxShape.circle,
                    border: Border.all(color: _kBorder),
                  ),
                  child: const Icon(
                    Icons.notifications_outlined,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 28),

            // Stats Overview label
            const Text(
              'STATS OVERVIEW',
              style: TextStyle(
                color: _kTextMuted,
                fontSize: 11,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 12),

            // Stats cards row
            Row(
              children: [
                Expanded(
                  child: _StatCard(
                    label: 'Total Reach',
                    value: '42.8k',
                    bars: const [0.4, 0.6, 0.5, 0.8, 1.0],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _StatCard(
                    label: 'Active Posts',
                    value: '14',
                    bars: const [0.5, 0.3, 0.7, 0.4, 0.9],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 28),

            // Connected platforms
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'CONNECTED PLATFORMS',
                  style: TextStyle(
                    color: _kTextMuted,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.5,
                  ),
                ),
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: _kCardBg,
                    shape: BoxShape.circle,
                    border: Border.all(color: _kBorder),
                  ),
                  child: const Icon(Icons.add_rounded, color: Colors.white, size: 16),
                ),
              ],
            ),
            const SizedBox(height: 14),

            Row(
              children: [
                _PlatformChip(
                  icon: Icons.star_rounded,
                  color: const Color(0xFF1877F2),
                  label: 'Facebook',
                ),
                const SizedBox(width: 12),
                _PlatformChip(
                  icon: Icons.camera_alt_rounded,
                  color: const Color(0xFFE1306C),
                  label: 'Instagram',
                ),
                const SizedBox(width: 12),
                _PlatformChip(
                  icon: Icons.movie_filter_rounded,
                  color: Colors.white,
                  label: 'TikTok',
                ),
                const SizedBox(width: 12),
                _PlatformChip(
                  icon: Icons.close_rounded,
                  color: Colors.white,
                  label: 'X',
                ),
              ],
            ),

            const SizedBox(height: 28),

            // Upcoming schedule
            const Text(
              'UPCOMING SCHEDULE',
              style: TextStyle(
                color: _kTextMuted,
                fontSize: 11,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 16),

            // Schedule items with timeline
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Timeline line
                Column(
                  children: [
                    Container(
                      width: 14,
                      height: 14,
                      decoration: const BoxDecoration(
                        color: _kPurple,
                        shape: BoxShape.circle,
                      ),
                    ),
                    Container(
                      width: 2,
                      height: 100,
                      color: _kBorder,
                    ),
                    Container(
                      width: 14,
                      height: 14,
                      decoration: BoxDecoration(
                        color: _kBorder,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    children: [
                      _ScheduleCard(
                        time: 'TODAY, 6:00 PM',
                        caption: 'Exploring the vibrant markets of Kampala this weekend.',
                        platform: Icons.camera_alt_rounded,
                        platformColor: const Color(0xFFE1306C),
                      ),
                      const SizedBox(height: 12),
                      _ScheduleCard(
                        time: 'TOMORROW, 10:00 AM',
                        caption: 'Community spotlight: The local artisans of Entebbe...',
                        platform: Icons.star_rounded,
                        platformColor: const Color(0xFF1877F2),
                        dimmed: true,
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}

// ── Stat Card ────────────────────────────────────────────────────────────────
class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final List<double> bars;

  const _StatCard({
    required this.label,
    required this.value,
    required this.bars,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _kCardBg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _kBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: const TextStyle(color: _kTextMuted, fontSize: 13)),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          // Mini bar chart
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: bars.map((h) {
              return Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 1.5),
                  height: 24 * h,
                  decoration: BoxDecoration(
                    color: _kPurple.withValues(alpha: 0.7 + h * 0.3),
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

// ── Platform Chip ────────────────────────────────────────────────────────────
class _PlatformChip extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String label;

  const _PlatformChip({
    required this.icon,
    required this.color,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 58,
          height: 58,
          decoration: BoxDecoration(
            color: _kCardBg,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: _kBorder),
          ),
          child: Icon(icon, color: color, size: 26),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(color: _kTextMuted, fontSize: 11),
        ),
      ],
    );
  }
}

// ── Schedule Card ────────────────────────────────────────────────────────────
class _ScheduleCard extends StatelessWidget {
  final String time;
  final String caption;
  final IconData platform;
  final Color platformColor;
  final bool dimmed;

  const _ScheduleCard({
    required this.time,
    required this.caption,
    required this.platform,
    required this.platformColor,
    this.dimmed = false,
  });

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: dimmed ? 0.6 : 1.0,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: _kCardBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: _kBorder),
        ),
        child: Row(
          children: [
            // Thumbnail
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                gradient: const LinearGradient(
                  colors: [Color(0xFFE65C00), Color(0xFF1A3A1A)],
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        time,
                        style: const TextStyle(
                          color: _kPurple,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                        ),
                      ),
                      Icon(platform, color: platformColor, size: 16),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    caption,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      height: 1.4,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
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

// ── PLACEHOLDER PAGES ────────────────────────────────────────────────────────
class _PlanPage extends StatelessWidget {
  const _PlanPage();
  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      child: Center(
        child: Text('Plan', style: TextStyle(color: Colors.white)),
      ),
    );
  }
}

class _StatsPage extends StatelessWidget {
  const _StatsPage();
  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      child: Center(
        child: Text('Stats', style: TextStyle(color: Colors.white)),
      ),
    );
  }
}

class _ProfilePage extends StatelessWidget {
  const _ProfilePage();
  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      child: Center(
        child: Text('Profile', style: TextStyle(color: Colors.white)),
      ),
    );
  }
}