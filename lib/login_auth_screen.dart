import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import 'opt.dart';

class LoginAuthScreen extends StatefulWidget {
  const LoginAuthScreen({super.key});

  @override
  State<LoginAuthScreen> createState() => _LoginAuthScreenState();
}

class _LoginAuthScreenState extends State<LoginAuthScreen>
    with SingleTickerProviderStateMixin {
  static const _primary = Color(0xFF006434);
  static const _primaryLight = Color(0xFF00913E);
  static const _accent = Color(0xFFB8F0D0);
  static const _cardBg = Color(0xFFF5FAF6);

  late final AnimationController _animController;
  late final Animation<double> _fadeIn;
  late final Animation<Offset> _slideUp;

  static final _steps = [
    _StepData(
      number: '1',
      icon: Icons.phone_android,
      title: 'សូមបញ្ចូលលេខទូរស័ព្ទ',
      description: 'សូមពិនិត្យលេខទូរស័ព្របស់អ្នកដើម្បីបញ្ជាក់ថា មិនទាន់មានគណនី',
    ),
    _StepData(
      number: '2',
      icon: Icons.lock_outline,
      title: 'បង្កើតលេខសម្ងាត់',
      description: 'ផ្ទៀងផ្ទាត់ត្រឹមត្រូវ ដឹងលេខសម្ងាត់របស់លោកអ្នកឱ្យបានត្រឹមត្រូវ',
    ),
    _StepData(
      number: '3',
      icon: Icons.credit_card,
      title: 'បង្ហាញអត្តសញ្ញាណប័ណ្ណ ឬលិខិតឆ្លងដែន',
      description: 'រៀបចំឯកសារអត្តសញ្ញាណសម្រាប់ផ្ទៀងផ្ទាត់ប្រវត្តិរូប',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 850),
    );
    _fadeIn = CurvedAnimation(
      parent: _animController,
      curve: const Interval(0.0, 0.8, curve: Curves.easeOut),
    );
    _slideUp = Tween<Offset>(
      begin: const Offset(0, 0.1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animController,
      curve: Curves.easeOutCubic,
    ));
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  void _goToOtp() {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (_, animation, __) => const OptScreen(),
        transitionsBuilder: (_, animation, __, child) =>
            FadeTransition(opacity: animation, child: child),
        transitionDuration: const Duration(milliseconds: 350),
      ),
    );
  }
  
  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        body: Stack(
          children: [
            SizedBox.expand(
              child: Image.asset(
                'assets/background_screen.png',
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color(0xFF003D20),
                        Color(0xFF006434),
                        Color(0xFF00913E),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                ),
              ),
            ),
            Container(color: _primary.withOpacity(0.82)),
            SafeArea(
              child: Column(
                children: [
                  _buildTopBar(),
                  Expanded(
                    child: FadeTransition(
                      opacity: _fadeIn,
                      child: SlideTransition(
                        position: _slideUp,
                        child: Container(
                          margin: const EdgeInsets.only(top: 16),
                          decoration: const BoxDecoration(
                            color: _cardBg,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(36),
                              topRight: Radius.circular(36),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black26,
                                blurRadius: 24,
                                offset: Offset(0, -6),
                              ),
                            ],
                          ),
                          child: SingleChildScrollView(
                            padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
                            child: Column(
                              children: [
                                Container(
                                  width: 36,
                                  height: 4,
                                  margin: const EdgeInsets.only(bottom: 28),
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade300,
                                    borderRadius: BorderRadius.circular(2),
                                  ),
                                ),
                                _buildHeroIcon(),
                                const SizedBox(height: 24),
                                Text(
                                  'ជំហ៊ានចុះឈ្មោះគណនី',
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.dangrek(
                                    color: Colors.black87,
                                    fontSize: 22,
                                    fontWeight: FontWeight.w700,
                                    height: 1.4,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Instant Account',
                                  style: GoogleFonts.dangrek(
                                    color: _primary,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 14, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: _accent.withOpacity(0.5),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    'លើកគណនីក្នុង 3 ទៅ 5 នាទីប៉ុណ្ណោះ',
                                    style: GoogleFonts.dangrek(
                                      color: _primary,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 36),
                                ..._steps.asMap().entries.map((entry) {
                                  final i = entry.key;
                                  final step = entry.value;
                                  return Column(
                                    children: [
                                      _buildStepItem(step),
                                      if (i < _steps.length - 1) ...[
                                        const SizedBox(height: 16),
                                        _buildStepConnector(),
                                        const SizedBox(height: 16),
                                      ],
                                    ],
                                  );
                                }),
                                const SizedBox(height: 32),
                                _buildTermsRow(),
                                const SizedBox(height: 28),
                                _buildContinueButton(),
                                const SizedBox(height: 8),
                              ],
                            ),
                          ),
                        ),
                      ),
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

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white, size: 20),
            onPressed: () => Navigator.pop(context),
            tooltip: 'Back',
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'សូមស្វាគមន៍មកកាន់',
                  style: GoogleFonts.dangrek(
                    color: Colors.white.withOpacity(0.85),
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 6),
                Image.asset(
                  'assets/logo.png',
                  height: 36,
                  width: 120,
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) => Text(
                    'CHIPMONG BANK',
                    style: GoogleFonts.dangrek(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white.withOpacity(0.25)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.headset_mic_outlined,
                    color: Colors.white, size: 16),
                const SizedBox(width: 8),
                Text(
                  'ត្រូវការជំនួយ?',
                  style: GoogleFonts.dangrek(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
    );
  }

  Widget _buildHeroIcon() {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: 96,
          height: 96,
          decoration: BoxDecoration(
            color: _accent.withOpacity(0.35),
            shape: BoxShape.circle,
          ),
        ),
        Container(
          width: 74,
          height: 74,
          decoration: const BoxDecoration(
            color: _accent,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Image.asset(
              'assets/account.png',
              width: 65,
              height: 65,
            ),
          ),
        ),
        Positioned(
          right: 8,
          top: 8,
          child: Container(
            width: 26,
            height: 26,
            decoration: const BoxDecoration(
              color: _primaryLight,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.add, color: Colors.white, size: 16),
          ),
        ),
      ],
    );
  }

  Widget _buildStepItem(_StepData step) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: _accent.withOpacity(0.6),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: _accent, width: 1.5),
          ),
          child: Stack(
            children: [
              Center(
                child: Icon(
                  step.icon,
                  color: _primary,
                  size: 24,
                ),
              ),
              Positioned(
                top: 3,
                left: 3,
                child: Container(
                  width: 18,
                  height: 18,
                  decoration: const BoxDecoration(
                    color: _primary,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      step.number,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 4),
              Text(
                step.title,
                style: GoogleFonts.dangrek(
                  color: Colors.black87,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                step.description,
                style: GoogleFonts.dangrek(
                  color: Colors.grey.shade600,
                  fontSize: 14,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStepConnector() {
    return Row(
      children: [
        const SizedBox(width: 24),
        SizedBox(
          width: 4,
          height: 24,
          child: CustomPaint(painter: _DashedLinePainter()),
        ),
      ],
    );
  }

  Widget _buildTermsRow() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _accent, width: 1.5),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 2),
            width: 20,
            height: 20,
            decoration: const BoxDecoration(
              color: _primary,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.check, color: Colors.white, size: 13),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: GoogleFonts.dangrek(
                  fontSize: 14,
                  color: Colors.black87,
                  height: 1.6,
                ),
                children: [
                  const TextSpan(
                    text: 'ខ្ញុំមានអាយុ និងយល់ព្រមតាមលក្ខខណ្ឌនៃការប្រើប្រាស់ ',
                  ),
                  const TextSpan(
                    text: 'Chip Mong Bank App និងគណនី Instant Account ',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  TextSpan(
                    text: 'ខាងលើ និងសុំចូលប្រើប្រាស់។',
                    style: TextStyle(
                      color: _primaryLight,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContinueButton() {
    return SizedBox(
      width: double.infinity,
      child: Material(
        color: _primaryLight,
        borderRadius: BorderRadius.circular(32),
        child: InkWell(
          borderRadius: BorderRadius.circular(32),
          onTap: _goToOtp,
          splashColor: Colors.white24,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'បន្ត',
                  style: GoogleFonts.dangrek(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.3,
                  ),
                ),
                const SizedBox(width: 10),
                const Icon(Icons.arrow_forward_ios_rounded,
                    color: Colors.white, size: 15),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StepData {
  final String number;
  final IconData icon;
  final String title;
  final String description;

  _StepData({
    required this.number,
    required this.icon,
    required this.title,
    required this.description,
  });
}

class _DashedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const dashHeight = 4.0;
    const dashSpace = 3.0;
    double startY = 0;
    final paint = Paint()
      ..color = const Color(0xFF006434)
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    while (startY < size.height) {
      canvas.drawLine(
        Offset(size.width / 2, startY),
        Offset(size.width / 2, startY + dashHeight),
        paint,
      );
      startY += dashHeight + dashSpace;
    }
  }

  @override
  bool shouldRepaint(_DashedLinePainter oldDelegate) => false;
}