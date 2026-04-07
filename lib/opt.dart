import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'opt1.dart';

class OptScreen extends StatefulWidget {
  const OptScreen({super.key});

  @override
  State<OptScreen> createState() => _OptScreenState();
}

class _OptScreenState extends State<OptScreen>
    with TickerProviderStateMixin {
  final TextEditingController _phoneController =
      TextEditingController(text: ' ');
  bool _isLoading = false;

  // Loading overlay animations
  late AnimationController _overlayController;
  late AnimationController _logoScaleController;
  late AnimationController _rotateDotController;
  late AnimationController _fadeOverlayController;

  late Animation<double> _logoScaleAnim;
  late Animation<double> _logoFadeAnim;
  late Animation<double> _rotateDotAnim;
  late Animation<double> _fadeOverlayAnim;

  @override
  void initState() {
    super.initState();

    _overlayController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    _fadeOverlayController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );
    _fadeOverlayAnim = CurvedAnimation(
      parent: _fadeOverlayController,
      curve: Curves.easeInOut,
    );

    _logoScaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _logoScaleAnim = Tween<double>(begin: 0.6, end: 1.0).animate(
      CurvedAnimation(parent: _logoScaleController, curve: Curves.elasticOut),
    );
    _logoFadeAnim = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _logoScaleController,
        curve: const Interval(0.0, 0.5, curve: Curves.easeIn),
      ),
    );

    _rotateDotController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _rotateDotAnim = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _rotateDotController, curve: Curves.linear),
    );
  }

  Future<void> _showLoading() async {
    setState(() => _isLoading = true);
    _fadeOverlayController.forward();
    await Future.delayed(const Duration(milliseconds: 100));
    _logoScaleController.forward();
    _rotateDotController.repeat();
  }

  Future<void> _hideLoading() async {
    _rotateDotController.stop();
    await _fadeOverlayController.reverse();
    if (mounted) setState(() => _isLoading = false);
    _logoScaleController.reset();
    _fadeOverlayController.reset();
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _overlayController.dispose();
    _logoScaleController.dispose();
    _rotateDotController.dispose();
    _fadeOverlayController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        resizeToAvoidBottomInset: true,
        body: Stack(
          children: [
            // Background Image
            Positioned.fill(
              child: Image.asset(
                'assets/background_screen.png',
                fit: BoxFit.cover,
              ),
            ),
            // Gradient Overlay
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      const Color.fromARGB(255, 0, 117, 61).withOpacity(0.85),
                      Colors.black.withOpacity(0.7),
                    ],
                  ),
                ),
              ),
            ),
            // Main Content
            SafeArea(
              child: Column(
                children: [
                  // Header
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    child: Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: IconButton(
                            icon: const Icon(Icons.arrow_back,
                                color: Colors.white),
                            onPressed: () => Navigator.pop(context),
                          ),
                        ),
                        const Spacer(),
                        Text(
                          'ត្រូវការជំនួយ?',
                          style: GoogleFonts.dangrek(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Progress Steps
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Row(
                      children: [
                        _buildProgressStep(true, '1'),
                        _buildProgressLine(true),
                        _buildProgressStep(false, '2'),
                        _buildProgressLine(false),
                        _buildProgressStep(false, '3'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Step Label
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'លេខទូរស័ព្ទ',
                        style: GoogleFonts.dangrek(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                  // White Card
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.only(top: 20),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(32),
                          topRight: Radius.circular(32),
                        ),
                      ),
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.all(28),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Icon
                            Container(
                              width: 72,
                              height: 72,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    const Color.fromARGB(255, 0, 117, 61),
                                    const Color.fromARGB(255, 0, 117, 61)
                                        .withOpacity(0.7),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color.fromARGB(
                                            255, 255, 255, 255)
                                        .withOpacity(0.3),
                                    blurRadius: 16,
                                    offset: const Offset(0, 8),
                                  ),
                                ],
                              ),
                              child: const Center(
                                child: Image(
                                  image: AssetImage('assets/account.png'),
                                  width: 62,
                                  height: 72,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                            const SizedBox(height: 28),
                            // Title
                            Text(
                              'ចុះឈ្មោះលេខទូរស័ព្ទរបស់អ្នក',
                              style: GoogleFonts.dangrek(
                                color: const Color(0xFF1A1A1A),
                                fontSize: 28,
                                fontWeight: FontWeight.w600,
                                height: 1.3,
                              ),
                            ),
                            const SizedBox(height: 12),
                            // Description
                            Text(
                              'សូមបញ្ចូលលេខទូរស័ព្ទដែលបានភ្ជាប់ប្រព័ន្ធរបស់អ្នកខាងក្រោម',
                              style: GoogleFonts.dangrek(
                                color: const Color(0xFF666666),
                                fontSize: 16,
                                height: 1.6,
                              ),
                            ),
                            const SizedBox(height: 36),
                            // Phone Input Label
                            Text(
                              'លេខទូរស័ព្ទ',
                              style: GoogleFonts.dangrek(
                                color: const Color(0xFF1A1A1A),
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 12),
                            // Phone Input Field
                            Container(
                              height: 60,
                              decoration: BoxDecoration(
                                color: const Color(0xFFF8F9FA),
                                border: Border.all(
                                  color: const Color(0xFFE0E0E0),
                                  width: 1.5,
                                ),
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.03),
                                    blurRadius: 8,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 18),
                              child: Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color.fromARGB(
                                              255, 0, 117, 61)
                                          .withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      '+855',
                                      style: GoogleFonts.dangrek(
                                        color: const Color.fromARGB(
                                            255, 0, 117, 61),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: TextField(
                                      controller: _phoneController,
                                      keyboardType: TextInputType.phone,
                                      inputFormatters: [
                                        FilteringTextInputFormatter.digitsOnly,
                                        LengthLimitingTextInputFormatter(9),
                                      ],
                                      style: GoogleFonts.dangrek(
                                        color: const Color(0xFF1A1A1A),
                                        fontSize: 18,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      decoration: InputDecoration(
                                        border: InputBorder.none,
                                        hintText: '12 345 678',
                                        hintStyle: GoogleFonts.dangrek(
                                          color: const Color(0xFFBBBBBB),
                                          fontSize: 18,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 48),
                            // Continue Button
                            Container(
                              width: double.infinity,
                              height: 60,
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                  colors: [
                                    Color.fromARGB(255, 0, 117, 61),
                                    Color.fromARGB(255, 0, 147, 76),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color.fromARGB(255, 0, 117, 61)
                                        .withOpacity(0.4),
                                    blurRadius: 16,
                                    offset: const Offset(0, 8),
                                  ),
                                ],
                              ),
                              child: Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  onTap: () async {
                                    await _showLoading();
                                    await Future.delayed(
                                        const Duration(seconds: 2));
                                    await _hideLoading();
                                    if (mounted) {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              const Opt1Screen(),
                                        ),
                                      );
                                    }
                                  },
                                  borderRadius: BorderRadius.circular(16),
                                  child: Center(
                                    child: Text(
                                      'បន្ត',
                                      style: GoogleFonts.dangrek(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 0.5,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // ── Animated Loading Overlay ──────────────────────────────
            if (_isLoading)
              FadeTransition(
                opacity: _fadeOverlayAnim,
                child: Container(
                  width: double.infinity,
                  height: double.infinity,
                  color: Colors.black.withOpacity(0.65),
                  child: Center(
                    child: ScaleTransition(
                      scale: _logoScaleAnim,
                      child: FadeTransition(
                        opacity: _logoFadeAnim,
                        child: Container(
                          width: 160,
                          height: 160,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(28),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.18),
                                blurRadius: 32,
                                offset: const Offset(0, 14),
                              ),
                            ],
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              // Rotating arc ring
                              RotationTransition(
                                turns: _rotateDotAnim,
                                child: SizedBox(
                                  width: 140,
                                  height: 140,
                                  child: CustomPaint(
                                    painter: _ArcSpinnerPainter(
                                      color: const Color.fromARGB(
                                          255, 0, 117, 61),
                                    ),
                                  ),
                                ),
                              ),
                              // Logo image
                              Padding(
                                padding: const EdgeInsets.all(20),
                                child: Image.asset(
                                  'assets/loading_logo.png',
                                  width: 90,
                                  height: 90,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // ── Animated Progress Step ──────────────────────────────────────────
  Widget _buildProgressStep(bool isActive, String number) {
    return _AnimatedProgressStep(isActive: isActive, number: number);
  }

  Widget _buildProgressLine(bool isActive) {
    return Expanded(
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
        height: 2,
        margin: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: isActive ? Colors.white : Colors.white.withOpacity(0.3),
          borderRadius: BorderRadius.circular(1),
        ),
      ),
    );
  }
}

// ── Arc Spinner Painter ─────────────────────────────────────────────────
class _ArcSpinnerPainter extends CustomPainter {
  final Color color;
  _ArcSpinnerPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(6, 6, size.width - 12, size.height - 12);

    // Dim track
    final trackPaint = Paint()
      ..color = color.withOpacity(0.12)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(rect, 0, 3.14159 * 2, false, trackPaint);

    // Spinning arc
    final arcPaint = Paint()
      ..shader = SweepGradient(
        colors: [color.withOpacity(0.0), color],
        startAngle: 0,
        endAngle: 3.14159 * 1.5,
      ).createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(rect, 0, 3.14159 * 1.5, false, arcPaint);
  }

  @override
  bool shouldRepaint(_ArcSpinnerPainter old) => false;
}

// ── Animated Progress Step Widget ──────────────────────────────────────
class _AnimatedProgressStep extends StatefulWidget {
  final bool isActive;
  final String number;
  const _AnimatedProgressStep(
      {required this.isActive, required this.number});

  @override
  State<_AnimatedProgressStep> createState() => _AnimatedProgressStepState();
}

class _AnimatedProgressStepState extends State<_AnimatedProgressStep>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _pulse;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    );
    _pulse = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut),
    );
    _scale = Tween<double>(begin: 1.0, end: 1.1).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut),
    );
    if (widget.isActive) _ctrl.repeat(reverse: true);
  }

  @override
  void didUpdateWidget(_AnimatedProgressStep old) {
    super.didUpdateWidget(old);
    if (widget.isActive && !_ctrl.isAnimating) {
      _ctrl.repeat(reverse: true);
    } else if (!widget.isActive) {
      _ctrl.stop();
      _ctrl.reset();
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (context, _) {
        return Transform.scale(
          scale: widget.isActive ? _scale.value : 1.0,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Pulse ring
              if (widget.isActive)
                Opacity(
                  opacity: (1 - _pulse.value).clamp(0.0, 1.0),
                  child: Transform.scale(
                    scale: 1.0 + _pulse.value * 0.6,
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white.withOpacity(0.6),
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                ),
              // Circle
              AnimatedContainer(
                duration: const Duration(milliseconds: 400),
                curve: Curves.easeInOut,
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: widget.isActive
                      ? Colors.white
                      : Colors.white.withOpacity(0.3),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: Center(
                  child: Text(
                    widget.number,
                    style: GoogleFonts.dangrek(
                      color: widget.isActive
                          ? const Color.fromARGB(255, 0, 117, 61)
                          : Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}