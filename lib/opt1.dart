// ignore_for_file: unused_import

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:async';
import 'home_screen.dart';
import 'success.dart';

class Opt1Screen extends StatefulWidget {
  const Opt1Screen({super.key});

  @override
  State<Opt1Screen> createState() => _Opt1ScreenState();
}

class _Opt1ScreenState extends State<Opt1Screen> with TickerProviderStateMixin {
  final List<TextEditingController> _controllers =
      List.generate(6, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());
  int _remainingTime = 57;
  Timer? _timer;
  bool _isLoading = false;

  // Loading overlay animations
  late AnimationController _fadeOverlayController;
  late AnimationController _logoScaleController;
  late AnimationController _rotateDotController;

  late Animation<double> _fadeOverlayAnim;
  late Animation<double> _logoScaleAnim;
  late Animation<double> _logoFadeAnim;
  late Animation<double> _rotateDotAnim;

  @override
  void initState() {
    super.initState();
    _startTimer();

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
      CurvedAnimation(
          parent: _logoScaleController, curve: Curves.elasticOut),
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
      CurvedAnimation(
          parent: _rotateDotController, curve: Curves.linear),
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
    _timer?.cancel();
    for (var c in _controllers) c.dispose();
    for (var n in _focusNodes) n.dispose();
    _fadeOverlayController.dispose();
    _logoScaleController.dispose();
    _rotateDotController.dispose();
    super.dispose();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingTime > 0) {
        setState(() => _remainingTime--);
      } else {
        timer.cancel();
      }
    });
  }

  void _onOtpChanged(String value, int index) {
    if (value.isNotEmpty && index < 5) {
      _focusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }
  }

  String _formatTime(int seconds) {
    int minutes = seconds ~/ 60;
    int remainingSeconds = seconds % 60;
    return '${minutes.toString().padLeft(1, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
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
                        _buildProgressStep(true, '1', completed: true),
                        _buildProgressLine(true),
                        _buildProgressStep(true, '2'),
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
                        'បញ្ជាក់លេខទូរស័ព្ទ',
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
                                            255, 0, 117, 61)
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
                              'បញ្ចូលលេខ OTP',
                              style: GoogleFonts.dangrek(
                                color: const Color(0xFF1A1A1A),
                                fontSize: 28,
                                fontWeight: FontWeight.w600,
                                height: 1.3,
                              ),
                            ),
                            const SizedBox(height: 12),
                            // Description
                            RichText(
                              text: TextSpan(
                                style: GoogleFonts.dangrek(
                                  color: const Color(0xFF666666),
                                  fontSize: 16,
                                  height: 1.6,
                                ),
                                children: [
                                  const TextSpan(
                                      text: 'ប្រព័ន្ធបានផ្ញើលេខកូដទៅកាន់ '),
                                  TextSpan(
                                    text: '+855 98 494 494',
                                    style: GoogleFonts.dangrek(
                                      color: const Color.fromARGB(
                                          255, 0, 117, 61),
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 40),
                            // OTP Input Boxes
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: List.generate(6, (index) {
                                return SizedBox(
                                  width: 52,
                                  height: 64,
                                  child: TextField(
                                    controller: _controllers[index],
                                    focusNode: _focusNodes[index],
                                    keyboardType: TextInputType.number,
                                    textAlign: TextAlign.center,
                                    maxLength: 1,
                                    inputFormatters: [
                                      FilteringTextInputFormatter.digitsOnly,
                                    ],
                                    style: GoogleFonts.dangrek(
                                      fontSize: 28,
                                      fontWeight: FontWeight.bold,
                                      color: const Color.fromARGB(
                                          255, 0, 117, 61),
                                    ),
                                    decoration: InputDecoration(
                                      counterText: '',
                                      filled: true,
                                      fillColor: const Color(0xFFF8F9FA),
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                              vertical: 18),
                                      border: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(16),
                                        borderSide: const BorderSide(
                                          color: Color(0xFFE0E0E0),
                                          width: 2,
                                        ),
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(16),
                                        borderSide: const BorderSide(
                                          color: Color(0xFFE0E0E0),
                                          width: 2,
                                        ),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(16),
                                        borderSide: const BorderSide(
                                          color: Color.fromARGB(
                                              255, 0, 117, 61),
                                          width: 2.5,
                                        ),
                                      ),
                                    ),
                                    onChanged: (value) =>
                                        _onOtpChanged(value, index),
                                  ),
                                );
                              }),
                            ),
                            const SizedBox(height: 40),
                            // Timer and Resend
                            Center(
                              child: Column(
                                children: [
                                  if (_remainingTime > 0)
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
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
                                            borderRadius:
                                                BorderRadius.circular(20),
                                          ),
                                          child: Row(
                                            children: [
                                              const Icon(
                                                Icons.timer_outlined,
                                                color: Color.fromARGB(
                                                    255, 0, 117, 61),
                                                size: 18,
                                              ),
                                              const SizedBox(width: 6),
                                              Text(
                                                _formatTime(_remainingTime),
                                                style: GoogleFonts.dangrek(
                                                  color: const Color.fromARGB(
                                                      255, 0, 117, 61),
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  if (_remainingTime == 0)
                                    Column(
                                      children: [
                                        Text(
                                          'មិនទទួលបានកូដ?',
                                          style: GoogleFonts.dangrek(
                                            color: const Color(0xFF666666),
                                            fontSize: 15,
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        TextButton(
                                          onPressed: () {
                                            setState(() {
                                              _remainingTime = 60;
                                            });
                                            _startTimer();
                                          },
                                          style: TextButton.styleFrom(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 24,
                                              vertical: 12,
                                            ),
                                          ),
                                          child: Text(
                                            'ផ្ញើម្តងទៀត',
                                            style: GoogleFonts.dangrek(
                                              color: const Color.fromARGB(
                                                  255, 0, 117, 61),
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 48),
                            // Verify Button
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
                                    color: const Color.fromARGB(
                                            255, 0, 117, 61)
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
                                    String otp = _controllers
                                        .map((c) => c.text)
                                        .join();
                                    if (otp.length == 6) {
                                      await _showLoading();
                                      await Future.delayed(
                                          const Duration(seconds: 2));
                                      await _hideLoading();
                                      if (mounted) {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                const HomeScreen(),
                                          ),
                                        );
                                      }
                                    } else {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'សូមបញ្ចូលលេខកូដ OTP ឱ្យបានគ្រប់',
                                            style: GoogleFonts.dangrek(),
                                          ),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                    }
                                  },
                                  borderRadius: BorderRadius.circular(16),
                                  child: Center(
                                    child: Text(
                                      'ផ្ទៀងផ្ទាត់',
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
                              // Logo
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

  // ── Animated Progress Step ────────────────────────────────────────
  Widget _buildProgressStep(bool isActive, String number,
      {bool completed = false}) {
    return _AnimatedProgressStep(
        isActive: isActive, number: number, completed: completed);
  }

  Widget _buildProgressLine(bool isActive) {
    return Expanded(
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
        height: 2,
        margin: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color:
              isActive ? Colors.white : Colors.white.withOpacity(0.3),
          borderRadius: BorderRadius.circular(1),
        ),
      ),
    );
  }
}

// ── Arc Spinner Painter ───────────────────────────────────────────────
class _ArcSpinnerPainter extends CustomPainter {
  final Color color;
  _ArcSpinnerPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final rect =
        Rect.fromLTWH(6, 6, size.width - 12, size.height - 12);

    final trackPaint = Paint()
      ..color = color.withOpacity(0.12)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(rect, 0, 3.14159 * 2, false, trackPaint);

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

// ── Animated Progress Step Widget ────────────────────────────────────
class _AnimatedProgressStep extends StatefulWidget {
  final bool isActive;
  final bool completed;
  final String number;

  const _AnimatedProgressStep({
    required this.isActive,
    required this.number,
    this.completed = false,
  });

  @override
  State<_AnimatedProgressStep> createState() =>
      _AnimatedProgressStepState();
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
    if (widget.isActive && !widget.completed) {
      _ctrl.repeat(reverse: true);
    }
  }

  @override
  void didUpdateWidget(_AnimatedProgressStep old) {
    super.didUpdateWidget(old);
    if (widget.isActive && !widget.completed && !_ctrl.isAnimating) {
      _ctrl.repeat(reverse: true);
    } else if (!widget.isActive || widget.completed) {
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
          scale: (widget.isActive && !widget.completed)
              ? _scale.value
              : 1.0,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Pulse ring — only on current active step
              if (widget.isActive && !widget.completed)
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
                  color: (widget.isActive || widget.completed)
                      ? Colors.white
                      : Colors.white.withOpacity(0.3),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: Center(
                  child: widget.completed
                      ? const Icon(
                          Icons.check,
                          color: Color.fromARGB(255, 0, 117, 61),
                          size: 16,
                        )
                      : Text(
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