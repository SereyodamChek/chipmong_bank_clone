import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

// ─── Replace with your actual LoginScreen import path ────────────────────────
import 'login.dart';
// ─────────────────────────────────────────────────────────────────────────────

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen>
    with SingleTickerProviderStateMixin {
  // ── State ──────────────────────────────────────────────────────────────────
  int _selectedIndex = 0;

  late final AnimationController _animController;
  late final Animation<double> _fadeIn;
  late final Animation<Offset> _slideUp;

  // ── Colors ─────────────────────────────────────────────────────────────────
  static const _primary = Color(0xFF006434);
  static const _primaryLight = Color(0xFF00913E);
  static const _accent = Color(0xFFB8F0D0);
  static const _cardBg = Color(0xFFF5FAF6);
  static const _bgBase = Color(0xFFEDF5EF);

  // ── Language data ──────────────────────────────────────────────────────────
  static const _languages = [
    {
      'flag': 'assets/khmer.png',
      'name': 'ភាសាខ្មែរ',
      'subtitle': 'Khmer',
    },
    {
      'flag': 'assets/english.png',
      'name': 'English',
      'subtitle': 'English',
    },
    {
      'flag': 'assets/china.png',
      'name': 'ភាសាចិន',
      'subtitle': '中文',
    },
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

  void _goToLogin() {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (_, animation, __) => const LoginScreen(),
        transitionsBuilder: (_, animation, __, child) => FadeTransition(
          opacity: animation,
          child: child,
        ),
        transitionDuration: const Duration(milliseconds: 350),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: _bgBase,
        body: SafeArea(
          child: FadeTransition(
            opacity: _fadeIn,
            child: SlideTransition(
              position: _slideUp,
              child: Column(
                children: [
                  _buildTopBar(),
                  Expanded(child: _buildBody()),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ── Top bar ────────────────────────────────────────────────────────────────
  Widget _buildTopBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(8, 10, 20, 16),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x10000000),
            blurRadius: 16,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          IconButton(
            icon: const FaIcon(FontAwesomeIcons.arrowLeft,
                color: _primary, size: 17),
            onPressed: () => Navigator.pop(context),
            tooltip: 'Back',
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'សូមស្វាគមន៍មកកាន់',
                  style: GoogleFonts.dangrek(
                    fontSize: 14,
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.2,
                  ),
                ),
                const SizedBox(height: 3),
                Image.asset(
                  'assets/logo.png',
                  height: 32,
                  width: 115,
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) => Text(
                    'CHIPMONG BANK',
                    style: GoogleFonts.dangrek(
                      color: _primary,
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Step indicator pill
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: _accent.withOpacity(0.6),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: _primary,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  'ជំហានទី 1/3',
                  style: GoogleFonts.dangrek(
                    fontSize: 12,
                    color: _primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Body ───────────────────────────────────────────────────────────────────
  Widget _buildBody() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 32),

          // ── Icon + heading ─────────────────────────────────────────────
          Center(
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Outer ring
                Container(
                  width: 96,
                  height: 96,
                  decoration: BoxDecoration(
                    color: _accent.withOpacity(0.35),
                    shape: BoxShape.circle,
                  ),
                ),
                // Inner circle
                Container(
                  width: 72,
                  height: 72,
                  decoration: const BoxDecoration(
                    color: _accent,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Image.asset(
                      'assets/lang.png',
                      width: 38,
                      height: 38,
                      errorBuilder: (_, __, ___) => const FaIcon(
                        FontAwesomeIcons.language,
                        color: _primary,
                        size: 30,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          Center(
            child: Text(
              'ជ្រើសរើសភាសា',
              textAlign: TextAlign.center,
              style: GoogleFonts.dangrek(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: Colors.black87,
                height: 1.3,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: Text(
              'Select your preferred language to continue',
              textAlign: TextAlign.center,
            style: GoogleFonts.dangrek(
                fontSize: 13,
                color: Colors.black38,
                fontWeight: FontWeight.w600,
                height: 1.5,
              ),
            ),
          ),

          const SizedBox(height: 36),

          // ── Language list ──────────────────────────────────────────────
          ...List.generate(_languages.length, (index) {
            return Padding(
              padding: EdgeInsets.only(
                  bottom: index < _languages.length - 1 ? 14 : 0),
              child: _buildLanguageTile(index),
            );
          }),

          const Spacer(),

          // ── Next button ────────────────────────────────────────────────
          _buildNextButton(),

          const SizedBox(height: 24),
        ],
      ),
    );
  }

  // ── Language tile ──────────────────────────────────────────────────────────
  Widget _buildLanguageTile(int index) {
    final lang = _languages[index];
    final isSelected = _selectedIndex == index;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        color: isSelected ? Colors.white : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isSelected ? _primary : Colors.transparent,
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: isSelected
                ? _primary.withOpacity(0.12)
                : Colors.black.withOpacity(0.04),
            blurRadius: isSelected ? 16 : 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () => setState(() => _selectedIndex = index),
          splashColor: _accent.withOpacity(0.3),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            child: Row(
              children: [
                // Flag
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: _bgBase,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Center(
                    child: Image.asset(
                      lang['flag']!,
                      width: 28,
                      height: 28,
                      errorBuilder: (_, __, ___) => const Icon(
                        Icons.language,
                        color: _primary,
                        size: 24,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),

                // Text
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        lang['name']!,
                        style: GoogleFonts.dangrek(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                          color: isSelected ? _primary : Colors.black87,
                        ),
                      ),
                      if (lang['name'] != lang['subtitle']) ...[
                        const SizedBox(height: 2),
                        Text(
                          lang['subtitle']!,
                          style: GoogleFonts.dangrek(
                            fontSize: 12,
                            color: Colors.black38,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),

                // Check bubble
                AnimatedContainer(
                  duration: const Duration(milliseconds: 280),
                  curve: Curves.easeInOut,
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: isSelected ? _primary : Colors.grey.shade200,
                    shape: BoxShape.circle,
                  ),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    transitionBuilder: (child, animation) =>
                        ScaleTransition(scale: animation, child: child),
                    child: Icon(
                      Icons.check,
                      key: ValueKey<bool>(isSelected),
                      size: 16,
                      color: isSelected ? Colors.white : Colors.grey.shade400,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ── Next button ────────────────────────────────────────────────────────────
  Widget _buildNextButton() {
    return SizedBox(
      width: double.infinity,
      child: Material(
        color: _primaryLight,
        borderRadius: BorderRadius.circular(32),
        child: InkWell(
          borderRadius: BorderRadius.circular(32),
          onTap: _goToLogin,
          splashColor: Colors.white24,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'បន្ទាប់',
                  style: GoogleFonts.dangrek(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    letterSpacing: 0.3,
                  ),
                ),
                const SizedBox(width: 10),
                const Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: Colors.white,
                  size: 15,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}