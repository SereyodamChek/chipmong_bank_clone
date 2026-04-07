import 'package:chipmong_bank/login_auth_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  // ── State ─────────────────────────────────────────────────────────────────
  String _selectedFlag = 'assets/khmer.png';
  String _selectedLangLabel = 'ភាសាខ្មែរ';

  late final AnimationController _animController;
  late final Animation<double> _fadeIn;
  late final Animation<Offset> _slideUp;

  // ── Language options ───────────────────────────────────────────────────────
  static const _languages = [
    {'flag': 'assets/khmer.png', 'label': 'ភាសាខ្មែរ'},
    {'flag': 'assets/english.png', 'label': 'English'},
    {'flag': 'assets/china.png', 'label': '中文'},
  ];

  // ── Colors ─────────────────────────────────────────────────────────────────
  static const _primary = Color(0xFF006434);
  static const _primaryLight = Color(0xFF00913E);
  static const _accent = Color(0xFFB8F0D0);
  static const _cardBg = Color(0xFFF5FAF6);

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _fadeIn = CurvedAnimation(parent: _animController, curve: Curves.easeOut);
    _slideUp = Tween<Offset>(begin: const Offset(0, 0.12), end: Offset.zero)
        .animate(
          CurvedAnimation(parent: _animController, curve: Curves.easeOutCubic),
        );
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  // ── Navigate ───────────────────────────────────────────────────────────────
  void _goToAuth() {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (_, animation, __) => const LoginAuthScreen(),
        transitionsBuilder: (_, animation, __, child) => FadeTransition(
          opacity: animation,
          child: child,
        ),
        transitionDuration: const Duration(milliseconds: 350),
      ),
    );
  }

  // ── Build ──────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        body: Stack(
          children: [
            // ── Background ────────────────────────────────────────────────
            SizedBox.expand(
              child: Image.asset(
                'assets/background_screen.png',
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF003D20), Color(0xFF006434), Color(0xFF00913E)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                ),
              ),
            ),

            // ── Subtle overlay for depth ──────────────────────────────────
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withOpacity(0.25),
                    Colors.transparent,
                    Colors.black.withOpacity(0.15),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),

            SafeArea(
              child: Column(
                children: [
                  // ── Top bar ─────────────────────────────────────────────
                  _buildTopBar(),

                  // ── Hero text ────────────────────────────────────────────
                  Expanded(
                    child: FadeTransition(
                      opacity: _fadeIn,
                      child: SlideTransition(
                        position: _slideUp,
                        child: _buildHeroSection(size),
                      ),
                    ),
                  ),

                  // ── Bottom card ──────────────────────────────────────────
                  FadeTransition(
                    opacity: _fadeIn,
                    child: SlideTransition(
                      position: _slideUp,
                      child: _buildBottomCard(),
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

  // ── Top bar ────────────────────────────────────────────────────────────────
  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 8, 16, 0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Back button
          IconButton(
            icon: const FaIcon(FontAwesomeIcons.arrowLeft, color: Colors.white, size: 18),
            onPressed: () => Navigator.pop(context),
            tooltip: 'Back',
          ),

          // Logo + welcome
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

          // Support icon
          _GlassButton(
            onTap: () {},
            child: const FaIcon(
              FontAwesomeIcons.headset,
              color: Colors.white,
              size: 18,
            ),
          ),

          const SizedBox(width: 10),

          // Language picker
          _buildLanguagePicker(),
        ],
      ),
    );
  }

  // ── Language picker ────────────────────────────────────────────────────────
  Widget _buildLanguagePicker() {
    return PopupMenuButton<Map<String, String>>(
      onSelected: (item) {
        setState(() {
          _selectedFlag = item['flag']!;
          _selectedLangLabel = item['label']!;
        });
      },
      color: Colors.white,
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      offset: const Offset(0, 48),
      itemBuilder: (_) => _languages
          .map(
            (lang) => PopupMenuItem<Map<String, String>>(
              value: lang,
              child: Row(
                children: [
                  _FlagImage(path: lang['flag']!),
                  const SizedBox(width: 10),
                  Text(
                    lang['label']!,
                    style: GoogleFonts.dangrek(
                      color: Colors.black87,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  if (_selectedFlag == lang['flag']) ...[
                    const Spacer(),
                    const Icon(Icons.check, color: _primary, size: 16),
                  ],
                ],
              ),
            ),
          )
          .toList(),
      child: _GlassButton(
        onTap: null,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _FlagImage(path: _selectedFlag),
            const SizedBox(width: 5),
            const FaIcon(FontAwesomeIcons.angleDown, color: Colors.white, size: 12),
          ],
        ),
      ),
    );
  }

  // ── Hero section ───────────────────────────────────────────────────────────
  Widget _buildHeroSection(Size size) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Decorative line
          Container(
            width: 40,
            height: 3,
            decoration: BoxDecoration(
              color: _accent,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 19),

          Text(
            'គ្រប់គ្រង',
            style: GoogleFonts.dangrek(
              color: Colors.white,
              fontSize: 36,
              fontWeight: FontWeight.w700,
              height: 1.5,
            ),
          ),
          Text(
            'ហិរញ្ញវត្ថុ នឹង',
            style: GoogleFonts.dangrek(
              color: Colors.white,
              fontSize: 36,
              fontWeight: FontWeight.w700,
              height: 1.4,
            ),
          ),
          Text(
            'បង្កើនប្រាក់របស់',
            style: GoogleFonts.dangrek(
              color: Colors.white,
              fontSize: 36,
              fontWeight: FontWeight.w700,
              height: 1.5,
            ),
          ),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: 'អ្នក',
                  style: GoogleFonts.dangrek(
                    color: _accent,
                    fontSize: 38,
                    fontWeight: FontWeight.w700,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),
          Text(
            'Manage your finances smarter\nwith Chipmong Bank.',
            style: GoogleFonts.dangrek(
              color: Colors.white.withOpacity(0.65),
              fontSize: 13,
              fontWeight: FontWeight.w600,
              height: 1.8,
            ),
          ),
        ],
      ),
    );
  }

  // ── Bottom card ────────────────────────────────────────────────────────────
  Widget _buildBottomCard() {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 28, 24, 20),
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
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag handle
          Container(
            width: 36,
            height: 4,
            margin: const EdgeInsets.only(bottom: 24),
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // ── Login button ────────────────────────────────────────────────
          _ActionButton(
            onTap: _goToAuth,
            backgroundColor: _accent.withOpacity(0.85),
            child: Row(
              children: [
                _IconCircle(
                  bg: _primary.withOpacity(0.9),
                  child: Image.asset(
                    'assets/card.png',
                    width: 25,
                    height: 25,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    'ចូលក្នុងគណនី',
                    style: GoogleFonts.dangrek(
                      color: _primary,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const Icon(Icons.arrow_forward_ios, color: _primary, size: 16),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // ── Register button ─────────────────────────────────────────────
          _ActionButton(
            onTap: _goToAuth,
            backgroundColor: _primaryLight.withOpacity(0.9),
            child: Row(
              children: [
                _IconCircle(
                  bg: Colors.white,
                  child: Image.asset(
                    'assets/card1.png',
                    width: 25,
                    height: 25,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    'បង្កើតគណនី Instant Account',
                    style: GoogleFonts.dangrek(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 16),
              ],
            ),
          ),

          const SizedBox(height: 22),

          // ── Version info ─────────────────────────────────────────────────
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 6,
                height: 6,
                decoration: const BoxDecoration(
                  color: _primaryLight,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'Version 5.1.12  •  4 April 2026',
                style: GoogleFonts.dangrek(
                  color: Colors.grey.shade500,
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Helper Widgets
// ─────────────────────────────────────────────────────────────────────────────

/// Semi-transparent glass pill button used in the top bar.
class _GlassButton extends StatelessWidget {
  final VoidCallback? onTap;
  final Widget child;

  const _GlassButton({required this.onTap, required this.child});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.22),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.white.withOpacity(0.18)),
        ),
        child: child,
      ),
    );
  }
}

/// Flag image with safe fallback.
class _FlagImage extends StatelessWidget {
  final String path;
  const _FlagImage({required this.path});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      path,
      width: 22,
      height: 22,
      errorBuilder: (_, __, ___) =>
          const Icon(Icons.language, size: 22, color: Colors.white),
    );
  }
}

/// Rounded action button with tap ripple.
class _ActionButton extends StatelessWidget {
  final VoidCallback onTap;
  final Color backgroundColor;
  final Widget child;

  const _ActionButton({
    required this.onTap,
    required this.backgroundColor,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(32),
      child: InkWell(
        borderRadius: BorderRadius.circular(32),
        onTap: onTap,
        splashColor: Colors.white24,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          child: child,
        ),
      ),
    );
  }
}

/// Small circular icon container.
class _IconCircle extends StatelessWidget {
  final Color bg;
  final Widget child;
  const _IconCircle({required this.bg, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
      child: child,
    );
  }
}