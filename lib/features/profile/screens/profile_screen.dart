import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/providers/theme_provider.dart';

// ── Theme Constants ──────────────────────────────────────────────────────────
const _kBg = Color(0xFF0A0B18);
const _kCardBg = Color(0xFF12131F);
const _kCardBorder = Color(0xFF1E1F30);
const _kPurple = Color(0xFF5B4FE8);
const _kPurpleLight = Color(0xFF7B6FF0);
const _kTextMuted = Color(0xFF6B7280);

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = ref.watch(themeProvider) == ThemeMode.dark;

    return Scaffold(
      backgroundColor: _kBg,
      appBar: AppBar(
        backgroundColor: _kBg,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => context.pop(),
          child: Container(
            margin: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: _kCardBg,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: _kCardBorder),
            ),
            child: const Icon(Icons.arrow_back_rounded,
                color: Colors.white, size: 20),
          ),
        ),
        title: const Text(
          'Profile',
          style: TextStyle(
            color: Colors.white,
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 12),
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: _kCardBg,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: _kCardBorder),
            ),
            child: const Icon(Icons.more_horiz_rounded,
                color: Colors.white, size: 20),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 28),

            // ── Avatar + info ─────────────────────────────────────────────
            Center(
              child: Column(
                children: [
                  // Avatar with PRO badge
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      // Avatar circle
                      Container(
                        width: 110,
                        height: 110,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                              color: _kPurple.withValues(alpha: 0.4),
                              width: 3),
                          gradient: const LinearGradient(
                            colors: [Color(0xFFE8A45B), Color(0xFFD4895A)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child: ClipOval(
                          child: Image.asset(
                            'assets/images/avatar.png',
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              color: const Color(0xFFE8A45B),
                              child: const Icon(
                                Icons.person_rounded,
                                color: Colors.white,
                                size: 52,
                              ),
                            ),
                          ),
                        ),
                      ),

                      // PRO badge
                      Positioned(
                        bottom: 4,
                        right: -4,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: _kPurple,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: _kPurple.withValues(alpha: 0.5),
                                blurRadius: 8,
                                spreadRadius: 1,
                              ),
                            ],
                          ),
                          child: const Text(
                            'PRO',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.8,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  // Name
                  const Text(
                    'Juma Katamba',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      letterSpacing: -0.3,
                    ),
                  ),

                  const SizedBox(height: 5),

                  // Username
                  const Text(
                    '@jumakatamba',
                    style: TextStyle(
                      color: _kPurpleLight,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  const SizedBox(height: 10),

                  // Bio
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Text(
                      'Digital Content Creator & Social Media\nStrategist based in Kampala.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.5),
                        fontSize: 13,
                        height: 1.6,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 36),

            // ── General Settings ──────────────────────────────────────────
            _SectionHeader(label: 'GENERAL SETTINGS'),

            _SettingsCard(
              items: [
                _SettingItem(
                  icon: Icons.person_rounded,
                  label: 'Account Settings',
                  onTap: () {},
                ),
                _SettingItem(
                  icon: Icons.link_rounded,
                  label: 'Linked Accounts',
                  onTap: () => context.go('/accounts'),
                ),
                _SettingItem(
                  icon: Icons.notifications_rounded,
                  label: 'Notification Preferences',
                  onTap: () {},
                ),
                _SettingItem(
                  icon: Icons.payment_rounded,
                  label: 'Payment History',
                  onTap: () {},
                  isLast: true,
                ),
              ],
            ),

            const SizedBox(height: 28),

            // ── Preferences ───────────────────────────────────────────────
            _SectionHeader(label: 'PREFERENCES'),

            _SettingsCard(
              items: [
                _SettingItem(
                  icon: Icons.light_mode_rounded,
                  label: 'Switch to Light Mode',
                  trailing: Switch(
                    value: !isDark,
                    onChanged: (val) =>
                        ref.read(themeProvider.notifier).toggleTheme(!val),
                    activeThumbColor: Colors.white,
                    activeTrackColor: _kPurple,
                    inactiveThumbColor: Colors.white,
                    inactiveTrackColor: _kCardBorder,
                  ),
                  onTap: () =>
                      ref.read(themeProvider.notifier).toggleTheme(isDark),
                  showChevron: false,
                ),
                _SettingItem(
                  icon: Icons.language_rounded,
                  label: 'Language',
                  value: 'English',
                  onTap: () {},
                ),
                _SettingItem(
                  icon: Icons.help_outline_rounded,
                  label: 'Help & Support',
                  onTap: () {},
                  isLast: true,
                ),
              ],
            ),

            const SizedBox(height: 28),

            // ── Danger zone ───────────────────────────────────────────────
            _SectionHeader(label: 'ACCOUNT'),

            _SettingsCard(
              items: [
                _SettingItem(
                  icon: Icons.logout_rounded,
                  label: 'Log Out',
                  labelColor: const Color(0xFFFF6B6B),
                  iconColor: const Color(0xFFFF6B6B),
                  onTap: () => _showLogoutDialog(context),
                  showChevron: false,
                  isLast: true,
                ),
              ],
            ),

            const SizedBox(height: 16),

            // App version
            Text(
              'Creova v1.0.0',
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.2),
                fontSize: 12,
              ),
            ),

            const SizedBox(height: 100),
          ],
        ),
      ),

      // ── Bottom nav ────────────────────────────────────────────────────────
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: _kCardBg,
          border:
              Border(top: BorderSide(color: _kCardBorder, width: 1)),
        ),
        child: SafeArea(
          child: SizedBox(
            height: 64,
            child: Row(
              children: [
                _NavItem(
                    icon: Icons.home_rounded,
                    label: 'Home',
                    active: false,
                    onTap: () => context.go('/dashboard')),
                _NavItem(
                    icon: Icons.bar_chart_rounded,
                    label: 'Analytics',
                    active: false,
                    onTap: () => context.go('/analytics')),
                // FAB space
                Expanded(
                  child: GestureDetector(
                    onTap: () => context.go('/create-post'),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: _kPurple,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: _kPurple.withValues(alpha: 0.4),
                                blurRadius: 12,
                              ),
                            ],
                          ),
                          child: const Icon(Icons.add_rounded,
                              color: Colors.white, size: 26),
                        ),
                        const SizedBox(height: 2),
                        const Text('Create',
                            style: TextStyle(
                                color: _kTextMuted,
                                fontSize: 10)),
                      ],
                    ),
                  ),
                ),
                _NavItem(
                    icon: Icons.explore_rounded,
                    label: 'Discover',
                    active: false,
                    onTap: () {}),
                _NavItem(
                    icon: Icons.person_rounded,
                    label: 'Profile',
                    active: true,
                    onTap: () {}),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: _kCardBg,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: _kCardBorder),
        ),
        title: const Text('Log Out',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        content: Text(
          'Are you sure you want to log out?',
          style: TextStyle(color: Colors.white.withValues(alpha: 0.6)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel',
                style: TextStyle(color: _kTextMuted)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              context.go('/login');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF4560),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
              elevation: 0,
            ),
            child: const Text('Log Out',
                style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

// ── Section Header ────────────────────────────────────────────────────────────
class _SectionHeader extends StatelessWidget {
  final String label;
  const _SectionHeader({required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
      child: Text(
        label,
        style: const TextStyle(
          color: _kTextMuted,
          fontSize: 11,
          fontWeight: FontWeight.w600,
          letterSpacing: 1.5,
        ),
      ),
    );
  }
}

// ── Settings Card ─────────────────────────────────────────────────────────────
class _SettingsCard extends StatelessWidget {
  final List<_SettingItem> items;
  const _SettingsCard({required this.items});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: _kCardBg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _kCardBorder),
      ),
      child: Column(
        children: items.map((item) => item.build(context)).toList(),
      ),
    );
  }
}

// ── Setting Item ──────────────────────────────────────────────────────────────
class _SettingItem {
  final IconData icon;
  final String label;
  final Color? labelColor;
  final Color? iconColor;
  final String? value;
  final Widget? trailing;
  final VoidCallback onTap;
  final bool showChevron;
  final bool isLast;

  const _SettingItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.labelColor,
    this.iconColor,
    this.value,
    this.trailing,
    this.showChevron = true,
    this.isLast = false,
  });

  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          behavior: HitTestBehavior.opaque,
          child: Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: 16, vertical: 16),
            child: Row(
              children: [
                // Icon container
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: (iconColor ?? _kPurple).withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    icon,
                    color: iconColor ?? _kPurple,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    label,
                    style: TextStyle(
                      color: labelColor ?? Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                if (value != null)
                  Text(value!,
                      style: const TextStyle(
                          color: _kTextMuted, fontSize: 13)),
                if (trailing != null) trailing!,
                if (showChevron && trailing == null)
                  const Icon(Icons.chevron_right_rounded,
                      color: _kTextMuted, size: 20),
              ],
            ),
          ),
        ),
        if (!isLast)
          Divider(
            height: 1,
            thickness: 1,
            color: _kCardBorder,
            indent: 68,
          ),
      ],
    );
  }
}

// ── Nav Item ──────────────────────────────────────────────────────────────────
class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon,
                color: active ? _kPurple : _kTextMuted, size: 22),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: active ? _kPurple : _kTextMuted,
                fontSize: 10,
                fontWeight:
                    active ? FontWeight.w700 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}