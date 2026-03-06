import 'package:flutter/material.dart';

// ── Theme Constants ──────────────────────────────────────────────────────────
const _kBg = Color(0xFF0A0B18);
const _kCardBg = Color(0xFF12131F);
const _kCardBorder = Color(0xFF1E1F30);
const _kPurple = Color(0xFF5B4FE8);
const _kPurpleBright = Color(0xFF4B3FE0);
const _kTextMuted = Color(0xFF6B7280);
const _kGreen = Color(0xFF00C896);
const _kRed = Color(0xFFFF4560);

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen>
    with SingleTickerProviderStateMixin {
  int _selectedPeriod = 1; // 0 = 7 days, 1 = 30 days
  late AnimationController _chartAnim;
  late Animation<double> _chartProgress;

  // Chart data points (normalized 0–1) for 7 days
  static const List<double> _data7 = [
    0.25, 0.45, 0.35, 0.55, 0.80, 0.90, 0.70
  ];
  static const List<double> _data30 = [
    0.20, 0.35, 0.28, 0.50, 0.42, 0.65, 0.55,
    0.70, 0.60, 0.75, 0.68, 0.80, 0.72, 0.85,
    0.78, 0.90, 0.82, 0.75, 0.88, 0.70, 0.65,
    0.72, 0.80, 0.75, 0.85, 0.90, 0.88, 0.92,
    0.85, 0.78,
  ];

  static const List<String> _days = [
    'MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT', 'SUN'
  ];

  @override
  void initState() {
    super.initState();
    _chartAnim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _chartProgress = CurvedAnimation(
      parent: _chartAnim,
      curve: Curves.easeOutCubic,
    );
    _chartAnim.forward();
  }

  void _switchPeriod(int index) {
    setState(() => _selectedPeriod = index);
    _chartAnim.forward(from: 0);
  }

  @override
  void dispose() {
    _chartAnim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final data = _selectedPeriod == 0 ? _data7 : _data30;
    final reach = _selectedPeriod == 0 ? '12.3K' : '24.5K';

    return Scaffold(
      backgroundColor: _kBg,
      appBar: AppBar(
        backgroundColor: _kBg,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Navigator.of(context).pop(),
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
          'Analytics & Insights',
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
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
              shape: BoxShape.circle,
              border: Border.all(color: _kCardBorder),
            ),
            child: const Icon(Icons.notifications_outlined,
                color: Colors.white, size: 18),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),

            // ── Period toggle ─────────────────────────────────────────────
            Container(
              height: 46,
              decoration: BoxDecoration(
                color: _kCardBg,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: _kCardBorder),
              ),
              child: Row(
                children: [
                  _PeriodTab(
                    label: 'Last 7 Days',
                    selected: _selectedPeriod == 0,
                    onTap: () => _switchPeriod(0),
                  ),
                  _PeriodTab(
                    label: 'Last 30 Days',
                    selected: _selectedPeriod == 1,
                    onTap: () => _switchPeriod(1),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ── Reach Overview card with chart ────────────────────────────
            Container(
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 0),
              decoration: BoxDecoration(
                color: _kCardBg,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: _kCardBorder),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Reach Overview',
                        style: TextStyle(color: _kTextMuted, fontSize: 13),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: _kGreen.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: const [
                            Icon(Icons.arrow_upward_rounded,
                                color: _kGreen, size: 12),
                            SizedBox(width: 3),
                            Text(
                              '+12.4%',
                              style: TextStyle(
                                color: _kGreen,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 6),

                  Text(
                    reach,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                      letterSpacing: -1,
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Animated line chart
                  SizedBox(
                    height: 140,
                    child: AnimatedBuilder(
                      animation: _chartProgress,
                      builder: (_, __) => CustomPaint(
                        size: const Size(double.infinity, 140),
                        painter: _LineChartPainter(
                          data: data,
                          progress: _chartProgress.value,
                          lineColor: _kPurpleBright,
                          fillColor: _kPurple,
                        ),
                      ),
                    ),
                  ),

                  // Day labels
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: _days
                          .map((d) => Text(d,
                              style: const TextStyle(
                                  color: _kTextMuted,
                                  fontSize: 10,
                                  letterSpacing: 0.5)))
                          .toList(),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // ── Stats 2×2 grid ────────────────────────────────────────────
            Row(
              children: [
                Expanded(
                  child: _StatCard(
                    icon: Icons.favorite_rounded,
                    iconColor: _kPurple,
                    label: 'Total Likes',
                    value: '12.8K',
                    change: '+8.2%',
                    isPositive: true,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _StatCard(
                    icon: Icons.chat_bubble_rounded,
                    iconColor: _kPurple,
                    label: 'Comments',
                    value: '1.2K',
                    change: '+5.1%',
                    isPositive: true,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: _StatCard(
                    icon: Icons.reply_rounded,
                    iconColor: Colors.white,
                    label: 'Shares',
                    value: '450',
                    change: '-2.4%',
                    isPositive: false,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _StatCard(
                    icon: Icons.bookmark_rounded,
                    iconColor: _kPurple,
                    label: 'Saves',
                    value: '892',
                    change: '+14.3%',
                    isPositive: true,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // ── Best Performing Post ──────────────────────────────────────
            Row(
              children: [
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: _kPurple.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.star_rounded,
                      color: _kPurple, size: 16),
                ),
                const SizedBox(width: 10),
                const Text(
                  'Best Performing Post',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),

            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: _kCardBg,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: _kCardBorder),
              ),
              child: Row(
                children: [
                  // Thumbnail
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      width: 72,
                      height: 72,
                      color: const Color(0xFF1A2535),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          // Simulated market image with gradient
                          Container(
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  Color(0xFF2D5016),
                                  Color(0xFF8B4513),
                                  Color(0xFF4A7C59),
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                            ),
                          ),
                          const Center(
                            child: Icon(Icons.store_mall_directory_rounded,
                                color: Colors.white54, size: 28),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(width: 14),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Exploring Nakasero Mark...',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            _PostStat(
                                icon: Icons.visibility_outlined,
                                value: '4.2K'),
                            const SizedBox(width: 10),
                            _PostStat(
                                icon: Icons.favorite_outline_rounded,
                                value: '1.8K'),
                            const SizedBox(width: 10),
                            _PostStat(
                                icon: Icons.chat_bubble_outline_rounded,
                                value: '124'),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 3),
                          decoration: BoxDecoration(
                            color: _kPurple.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Text(
                            'Instagram',
                            style: TextStyle(
                              color: _kPurple,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Icon(Icons.chevron_right_rounded,
                      color: _kTextMuted, size: 22),
                ],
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
          border: Border(top: BorderSide(color: _kCardBorder, width: 1)),
        ),
        child: SafeArea(
          child: SizedBox(
            height: 64,
            child: Row(
              children: [
                _BottomNavItem(
                    icon: Icons.home_rounded,
                    label: 'HOME',
                    active: false,
                    onTap: () {}),
                _BottomNavItem(
                    icon: Icons.bar_chart_rounded,
                    label: 'ANALYTICS',
                    active: true,
                    onTap: () {}),
                _BottomNavItem(
                    icon: Icons.calendar_month_rounded,
                    label: 'SCHEDULE',
                    active: false,
                    onTap: () {}),
                _BottomNavItem(
                    icon: Icons.person_outline_rounded,
                    label: 'PROFILE',
                    active: false,
                    onTap: () {}),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ── Period Tab ────────────────────────────────────────────────────────────────
class _PeriodTab extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _PeriodTab({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: selected ? _kPurple : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: selected ? Colors.white : _kTextMuted,
                fontSize: 13,
                fontWeight:
                    selected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ── Stat Card ─────────────────────────────────────────────────────────────────
class _StatCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;
  final String change;
  final bool isPositive;

  const _StatCard({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
    required this.change,
    required this.isPositive,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _kCardBg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _kCardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: iconColor, size: 16),
              const SizedBox(width: 6),
              Text(label,
                  style: const TextStyle(
                      color: _kTextMuted, fontSize: 12)),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Icon(
                isPositive
                    ? Icons.arrow_upward_rounded
                    : Icons.arrow_downward_rounded,
                color: isPositive ? _kGreen : _kRed,
                size: 12,
              ),
              const SizedBox(width: 3),
              Text(
                change,
                style: TextStyle(
                  color: isPositive ? _kGreen : _kRed,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Post Stat ─────────────────────────────────────────────────────────────────
class _PostStat extends StatelessWidget {
  final IconData icon;
  final String value;

  const _PostStat({required this.icon, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: _kTextMuted, size: 13),
        const SizedBox(width: 3),
        Text(value,
            style: const TextStyle(color: _kTextMuted, fontSize: 12)),
      ],
    );
  }
}

// ── Bottom Nav Item ───────────────────────────────────────────────────────────
class _BottomNavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _BottomNavItem({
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
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Line Chart Painter ────────────────────────────────────────────────────────
class _LineChartPainter extends CustomPainter {
  final List<double> data;
  final double progress;
  final Color lineColor;
  final Color fillColor;

  const _LineChartPainter({
    required this.data,
    required this.progress,
    required this.lineColor,
    required this.fillColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (data.isEmpty) return;

    final int pointCount = (data.length * progress).ceil().clamp(2, data.length);
    final visibleData = data.sublist(0, pointCount);

    final double stepX = size.width / (data.length - 1);
    final double padTop = 10;
    final double padBottom = 10;
    final double chartH = size.height - padTop - padBottom;

    // Build smooth path using cubic bezier
    List<Offset> points = [];
    for (int i = 0; i < visibleData.length; i++) {
      final x = i * stepX;
      final y = padTop + chartH * (1 - visibleData[i]);
      points.add(Offset(x, y));
    }

    final linePath = Path();
    linePath.moveTo(points[0].dx, points[0].dy);

    for (int i = 0; i < points.length - 1; i++) {
      final cp1 = Offset(
        points[i].dx + (points[i + 1].dx - points[i].dx) / 2,
        points[i].dy,
      );
      final cp2 = Offset(
        points[i].dx + (points[i + 1].dx - points[i].dx) / 2,
        points[i + 1].dy,
      );
      linePath.cubicTo(
          cp1.dx, cp1.dy, cp2.dx, cp2.dy, points[i + 1].dx, points[i + 1].dy);
    }

    // Fill gradient below the line
    final fillPath = Path()..addPath(linePath, Offset.zero);
    fillPath.lineTo(points.last.dx, size.height);
    fillPath.lineTo(points.first.dx, size.height);
    fillPath.close();

    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          fillColor.withValues(alpha: 0.35),
          fillColor.withValues(alpha: 0.0),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    canvas.drawPath(fillPath, fillPaint);

    // Draw line
    final linePaint = Paint()
      ..color = lineColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    canvas.drawPath(linePath, linePaint);

    // Dot at end of visible line
    if (points.isNotEmpty) {
      final last = points.last;
      canvas.drawCircle(
        last,
        5,
        Paint()..color = lineColor,
      );
      canvas.drawCircle(
        last,
        3,
        Paint()..color = Colors.white,
      );
    }
  }

  @override
  bool shouldRepaint(_LineChartPainter old) =>
      old.progress != progress || old.data != data;
}