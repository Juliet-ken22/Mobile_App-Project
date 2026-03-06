import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// ── Theme Constants ──────────────────────────────────────────────────────────
const _kBg = Color(0xFF0E0F1E);
const _kCardBg = Color(0xFF181929);
const _kCardBorder = Color(0xFF2A2B3D);
const _kPurple = Color(0xFF5B4FE8);
const _kPurpleLight = Color(0xFF7B6FF0);
const _kTextMuted = Color(0xFF8B8FA8);
const _kCheck = Color(0xFF5B4FE8);

// ── Plan Model ───────────────────────────────────────────────────────────────
class _Plan {
  final String id;
  final String name;
  final String price;
  final String period;
  final List<String> features;
  final bool isBestValue;
  final IconData icon;

  const _Plan({
    required this.id,
    required this.name,
    required this.price,
    required this.period,
    required this.features,
    required this.icon,
    this.isBestValue = false,
  });
}

// ── Screen ───────────────────────────────────────────────────────────────────
class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  String _selectedPlan = 'pro';
  final TextEditingController _phoneController = TextEditingController();
  bool _isLoading = false;

  static const List<_Plan> _plans = [
    _Plan(
      id: 'free',
      name: 'FREE',
      price: 'UGX 0',
      period: '/mo',
      icon: Icons.rocket_launch_outlined,
      features: [
        '2 Social Accounts',
        'Basic Post Scheduling',
        '5 Posts per Month',
        'Standard Analytics',
      ],
    ),
    _Plan(
      id: 'basic',
      name: 'BASIC',
      price: 'UGX 25k',
      period: '/mo',
      icon: Icons.workspaces_outlined,
      features: [
        '3 Social Accounts',
        'Basic Post Scheduling',
        'Standard Analytics',
      ],
    ),
    _Plan(
      id: 'pro',
      name: 'PRO',
      price: 'UGX 75k',
      period: '/mo',
      icon: Icons.auto_awesome_rounded,
      isBestValue: true,
      features: [
        'Unlimited Accounts',
        'Deep Engagement Insights',
        'AI Content Suggestions',
        'Priority 24/7 Support',
      ],
    ),
  ];

  Future<void> _handleUpgrade() async {
    if (_selectedPlan == 'free') {
      context.go('/dashboard');
      return;
    }
    if (_phoneController.text.trim().isEmpty) {
      _showSnack('Please enter your mobile money number');
      return;
    }
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    setState(() => _isLoading = false);
    _showSnack('Payment initiated! Check your phone. 📱', success: true);
  }

  void _showSnack(String msg, {bool success = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: success ? _kPurple : _kCardBg,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  String get _buttonLabel {
    if (_selectedPlan == 'free') return 'Continue for Free';
    final plan = _plans.firstWhere((p) => p.id == _selectedPlan);
    return 'Upgrade to ${plan.name[0]}${plan.name.substring(1).toLowerCase()}  →';
  }

  @override
  Widget build(BuildContext context) {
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
          'Subscription & Payments',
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
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: _kCardBg,
              shape: BoxShape.circle,
              border: Border.all(color: _kCardBorder),
            ),
            child: const Icon(Icons.help_outline_rounded,
                color: Colors.white, size: 18),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 24),

                  // ── Hero heading ────────────────────────────────────────
                  const Center(
                    child: Text(
                      'Scale Your Reach',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        letterSpacing: -0.5,
                        height: 1.2,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Center(
                    child: Text(
                      "Professional tools for Uganda's top creators.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: _kTextMuted,
                        fontSize: 14,
                        height: 1.5,
                      ),
                    ),
                  ),

                  const SizedBox(height: 28),

                  // ── Plan cards ──────────────────────────────────────────
                  ..._plans.map((plan) => _PlanCard(
                        plan: plan,
                        isSelected: _selectedPlan == plan.id,
                        onTap: () =>
                            setState(() => _selectedPlan = plan.id),
                      )),

                  const SizedBox(height: 28),

                  // ── Payment method (hidden for free) ────────────────────
                  if (_selectedPlan != 'free') ...[
                    Row(
                      children: [
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: _kPurple.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(Icons.payment_rounded,
                              color: _kPurple, size: 18),
                        ),
                        const SizedBox(width: 10),
                        const Text(
                          'Payment Method',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 14),

                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: _kCardBg,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: _kCardBorder),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Mobile money label + logos
                          Row(
                            mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'MOBILE MONEY\n(MTN/AIRTEL)',
                                style: TextStyle(
                                  color: _kTextMuted,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 1.2,
                                  height: 1.5,
                                ),
                              ),
                              Row(
                                children: [
                                  _MobileMoneyLogo(
                                    color: const Color(0xFFFFCC00),
                                    label: 'MTN',
                                    textColor: Colors.black,
                                  ),
                                  const SizedBox(width: 8),
                                  _MobileMoneyLogo(
                                    color: const Color(0xFFE40000),
                                    label: 'Airtel',
                                    textColor: Colors.white,
                                  ),
                                ],
                              ),
                            ],
                          ),

                          const SizedBox(height: 16),

                          // Phone number field
                          const Text(
                            'Phone Number',
                            style: TextStyle(
                              color: _kTextMuted,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Container(
                            height: 52,
                            decoration: BoxDecoration(
                              color: _kBg,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: _kCardBorder),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 60,
                                  decoration: BoxDecoration(
                                    border: Border(
                                      right: BorderSide(
                                          color: _kCardBorder, width: 1),
                                    ),
                                  ),
                                  child: const Center(
                                    child: Text(
                                      '+256',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: TextField(
                                    controller: _phoneController,
                                    keyboardType: TextInputType.phone,
                                    style: const TextStyle(
                                        color: Colors.white, fontSize: 14),
                                    decoration: const InputDecoration(
                                      hintText: '7XX XXX XXX',
                                      hintStyle: TextStyle(
                                          color: _kTextMuted, fontSize: 14),
                                      border: InputBorder.none,
                                      contentPadding: EdgeInsets.symmetric(
                                          horizontal: 14),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 14),

                          // Secured by Flutterwave
                          Center(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.shield_outlined,
                                    size: 13,
                                    color: Colors.white
                                        .withValues(alpha: 0.3)),
                                const SizedBox(width: 6),
                                Text(
                                  'SECURED BY FLUTTERWAVE',
                                  style: TextStyle(
                                    color:
                                        Colors.white.withValues(alpha: 0.3),
                                    fontSize: 10,
                                    letterSpacing: 1.5,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),
                  ],

                  // ── Terms ───────────────────────────────────────────────
                  Center(
                    child: RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.4),
                          fontSize: 12,
                          height: 1.6,
                        ),
                        children: const [
                          TextSpan(text: "By upgrading, you agree to Creova's "),
                          TextSpan(
                            text: 'Terms of Use',
                            style: TextStyle(
                              color: _kPurpleLight,
                              decoration: TextDecoration.underline,
                              decorationColor: _kPurpleLight,
                            ),
                          ),
                          TextSpan(text: ' and\n'),
                          TextSpan(
                            text: 'Privacy Policy',
                            style: TextStyle(
                              color: _kPurpleLight,
                              decoration: TextDecoration.underline,
                              decorationColor: _kPurpleLight,
                            ),
                          ),
                          TextSpan(text: '.'),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),

          // ── Sticky bottom button ────────────────────────────────────────
          Container(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
            decoration: BoxDecoration(
              color: _kBg,
              border: Border(
                  top: BorderSide(color: _kCardBorder, width: 1)),
            ),
            child: SafeArea(
              child: SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _handleUpgrade,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _kPurple,
                    disabledBackgroundColor:
                        _kPurple.withValues(alpha: 0.5),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: _isLoading
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                              color: Colors.white, strokeWidth: 2.5),
                        )
                      : Text(
                          _buttonLabel,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Plan Card ─────────────────────────────────────────────────────────────────
class _PlanCard extends StatelessWidget {
  final _Plan plan;
  final bool isSelected;
  final VoidCallback onTap;

  const _PlanCard({
    required this.plan,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        decoration: BoxDecoration(
          color: _kCardBg,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? _kPurple : _kCardBorder,
            width: isSelected ? 1.5 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: _kPurple.withValues(alpha: 0.15),
                    blurRadius: 20,
                    spreadRadius: 1,
                  )
                ]
              : [],
        ),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Plan name + icon row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        plan.name,
                        style: TextStyle(
                          color: isSelected ? _kPurple : _kTextMuted,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.5,
                        ),
                      ),
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? _kPurple.withValues(alpha: 0.15)
                              : Colors.white.withValues(alpha: 0.05),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          plan.icon,
                          color: isSelected ? _kPurple : _kTextMuted,
                          size: 18,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  // Price
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: plan.price,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            letterSpacing: -0.5,
                          ),
                        ),
                        TextSpan(
                          text: plan.period,
                          style: const TextStyle(
                            color: _kTextMuted,
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Features
                  ...plan.features.map(
                    (f) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        children: [
                          Container(
                            width: 20,
                            height: 20,
                            decoration: BoxDecoration(
                              color: _kCheck.withValues(alpha: 0.15),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.check_rounded,
                              color: _kCheck,
                              size: 13,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            f,
                            style: TextStyle(
                              color: isSelected
                                  ? Colors.white
                                  : Colors.white
                                      .withValues(alpha: 0.7),
                              fontSize: 14,
                              fontWeight: isSelected
                                  ? FontWeight.w500
                                  : FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // BEST VALUE badge
            if (plan.isBestValue)
              Positioned(
                top: -1,
                right: 20,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 5),
                  decoration: BoxDecoration(
                    color: _kPurple,
                    borderRadius: const BorderRadius.vertical(
                      bottom: Radius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'BEST VALUE',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.0,
                    ),
                  ),
                ),
              ),

            // Selected indicator dot (top left)
            if (isSelected)
              Positioned(
                top: 20,
                left: -1,
                child: Container(
                  width: 4,
                  height: 32,
                  decoration: BoxDecoration(
                    color: _kPurple,
                    borderRadius: const BorderRadius.horizontal(
                      right: Radius.circular(4),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ── Mobile Money Logo Badge ───────────────────────────────────────────────────
class _MobileMoneyLogo extends StatelessWidget {
  final Color color;
  final String label;
  final Color textColor;

  const _MobileMoneyLogo({
    required this.color,
    required this.label,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 52,
      height: 36,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Text(
          label,
          style: TextStyle(
            color: textColor,
            fontSize: 11,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.3,
          ),
        ),
      ),
    );
  }
}