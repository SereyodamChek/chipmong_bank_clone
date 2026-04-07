import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import 'qr.dart';

// ── Brand colours ────────────────────────────────────────────
const Color kGreen50 = Color(0xFFE8F5EE);
const Color kGreen100 = Color(0xFF00A651);
const Color kGreen200 = Color(0xFF008F46);
const Color kGreen300 = Color(0xFF00713A);
const Color kGreen400 = Color(0xFF005A2E);
const Color kGreen500 = Color(0xFF004427);
const Color kGreen600 = Color(0xFF003520);
const Color kGreen700 = Color(0xFF002817);
const Color kAccent = Color(0xFF00A651);
const Color kGold = Color(0xFFFFBB00);
const Color kGoldL = Color(0xFFFFD84D);
const Color kRed = Color(0xFFD32F2F);
const Color kWhite = Colors.white;
const Color kOffW = Color(0xFFF4FAF6);

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
  ));

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: kGreen700,
        textTheme: GoogleFonts.dangrekTextTheme(),
      ),
      home: const HomeScreen(),
    );
  }
}

// ════════════════════════════════════════════════════════════
//   HOME SCREEN
// ════════════════════════════════════════════════════════════
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HSState();
}

class _HSState extends State<HomeScreen> with TickerProviderStateMixin {
  late final AnimationController _enter;
  late final AnimationController _float;
  late final AnimationController _shim;
  late final AnimationController _pulse;

  late final _FadeSlide _fsBar, _fs0, _fs1, _fs2, _fs3, _fs4, _fs5, _fsNav;

  late final Animation<double> _floatY;
  late final Animation<double> _shimX;
  late final Animation<double> _pScale, _pAlpha;

  bool _showBal = false;
  int _navIdx = 0;

  @override
  void initState() {
    super.initState();

    _enter = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );

    _fsBar = _FadeSlide(_enter, 0.00, 0.22);
    _fs0 = _FadeSlide(_enter, 0.10, 0.32);
    _fs1 = _FadeSlide(_enter, 0.20, 0.42);
    _fs2 = _FadeSlide(_enter, 0.30, 0.52);
    _fs3 = _FadeSlide(_enter, 0.40, 0.62);
    _fs4 = _FadeSlide(_enter, 0.50, 0.72);
    _fs5 = _FadeSlide(_enter, 0.60, 0.82);
    _fsNav = _FadeSlide(_enter, 0.70, 0.92);

    _float = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    )..repeat(reverse: true);

    _floatY = Tween<double>(begin: -4, end: 4).animate(
      CurvedAnimation(parent: _float, curve: Curves.easeInOut),
    );

    _shim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    )..repeat();

    _shimX = Tween<double>(begin: -2.5, end: 2.5).animate(
      CurvedAnimation(parent: _shim, curve: Curves.linear),
    );

    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat();

    _pScale = Tween<double>(begin: 1.0, end: 1.65).animate(
      CurvedAnimation(parent: _pulse, curve: Curves.easeOut),
    );

    _pAlpha = Tween<double>(begin: 0.55, end: 0.0).animate(
      CurvedAnimation(parent: _pulse, curve: Curves.easeOut),
    );

    Future.delayed(const Duration(milliseconds: 60), () {
      if (mounted) _enter.forward();
    });
  }

  @override
  void dispose() {
    _enter.dispose();
    _float.dispose();
    _shim.dispose();
    _pulse.dispose();
    super.dispose();
  }

  TextStyle _t({
    double s = 12,
    Color c = kWhite,
    FontWeight w = FontWeight.w400,
    double ls = 0,
    double h = 1.3,
  }) {
    return GoogleFonts.dangrek(
      fontSize: 16,
      color: c,
      fontWeight: w,
      letterSpacing: ls,
      height: h,
    );
  }

  Widget _s(_FadeSlide fs, Widget child) {
    return FadeTransition(
      opacity: fs.fade,
      child: SlideTransition(position: fs.slide, child: child),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: Stack(
        children: [
          Positioned.fill(child: _Background()),
          SafeArea(
            bottom: false,
            child: Column(
              children: [
                _s(_fsBar, _topBar()),
                Expanded(
                  child: CustomScrollView(
                    physics: const BouncingScrollPhysics(
                      parent: AlwaysScrollableScrollPhysics(),
                    ),
                    slivers: [
                      SliverPadding(
                        padding: const EdgeInsets.fromLTRB(14, 8, 14, 110),
                        sliver: SliverList(
                          delegate: SliverChildListDelegate(
                            [
                              _s(_fs0, _userAccountCard()),
                              _gap(14),
                              _s(_fs1, _bankingServicesCard()),
                              _gap(14),
                              _s(_fs3, _walletCard()),
                              _gap(14),
                              _s(_fs4, _khqrBanner()),
                              _gap(12),
                              _s(_fs5, _insuranceCard()),
                              _gap(12),
                              _s(_fs5, _qrPromoCard()),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: _s(_fsNav, _bottomNav()),
    );
  }

  Widget _gap(double h) => SizedBox(height: 9);

  Widget _topBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 8, 14, 4),
      child: Row(
        children: [
          Container(
            width: 45,
            height: 42,
            decoration: BoxDecoration(
              color: kGreen500,
              borderRadius: BorderRadius.circular(19),
              border: Border.all(color: kWhite.withOpacity(0.16)),
            ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(19),
            child: Image.asset(
              'assets/me1.jpg',
              width: 35,
              height: 32,
              fit: BoxFit.cover,
            ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'CHEK SEREYODAM',
              overflow: TextOverflow.ellipsis,
              style: _t(s: 16, w: FontWeight.w700, ls: 0.3),
            ),
          ),
          _topIcon(Icons.notifications_none_rounded, badge: true),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                PageRouteBuilder(
                  pageBuilder: (context, animation, secondaryAnimation) =>
                      const QRScreen(),
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) {
                    const begin = Offset(1.0, 0.0);
                    const end = Offset.zero;
                    const curve = Curves.easeInOut;
                    var tween = Tween(begin: begin, end: end)
                        .chain(CurveTween(curve: curve));
                    return SlideTransition(
                      position: animation.drive(tween),
                      child: child,
                    );
                  },
                ),
              );
            },
            child: Container(
              width: 58,
              height: 58,
              child: Image.asset(
                'assets/qr.png',
                width: 99,
                height: 80,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _topIcon(IconData icon, {bool badge = false}) {
    return Stack(
      children: [
        Container(
          width: 45,
          height: 45,
          decoration: BoxDecoration(
            color: kWhite.withOpacity(0.15),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: kWhite.withOpacity(0.20)),
          ),
          child: Center(
            child: Icon(icon, color: kWhite, size: 28),
          ),
        ),
        if (badge)
          Positioned(
            right: 7,
            top: 7,
            child: Container(
              width: 7,
              height: 7,
              decoration: const BoxDecoration(
                color: Color(0xFFFF5252),
                shape: BoxShape.circle,
              ),
            ),
          ),
      ],
    );
  }

  Widget _userAccountCard() {
    return AnimatedBuilder(
      animation: _floatY,
      builder: (_, child) =>
          Transform.translate(offset: Offset(0, _floatY.value), child: child),
      child: Container(
        decoration: BoxDecoration(
          color: kWhite,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.18),
              blurRadius: 24,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: Row(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [kGreen400, kGreen600],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(19),
                    ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(19),
                  child: Image.asset(
                    'assets/me1.jpg',
                    fit: BoxFit.cover,
                  ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'CHEK SEREYODAM',
                          style: _t(
                            s: 15,
                            c: kGreen500,
                            w: FontWeight.w700,
                            ls: 0.3,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: kGold.withOpacity(0.14),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: kGold.withOpacity(0.35)),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.star_rounded,
                                  color: kGold, size: 12),
                              const SizedBox(width: 4),
                              Text(
                                'សមាជិកចាប់ 2025',
                                style: _t(
                                  s: 10,
                                  c: const Color(0xFF9A6A00),
                                  w: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: _Pressable(
                onTap: () {},
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: kGreen500,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.add_rounded, color: kWhite, size: 16),
                      const SizedBox(width: 6),
                      Text(
                        'បន្ថែមសេវាកម្ម',
                        style: _t(s: 13, w: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: kOffW,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.account_balance_rounded,
                            color: kGreen300, size: 16),
                        const SizedBox(width: 8),
                        Text(
                          'INSTANT ACCOUNT ...9957',
                          style: _t(
                            s: 12,
                            c: Colors.grey.shade600,
                            w: FontWeight.w500,
                            ls: 0.2,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: _showBal
                              ? AnimatedBuilder(
                                  animation: _shimX,
                                  builder: (_, __) => ShaderMask(
                                    shaderCallback: (b) => LinearGradient(
                                      colors: const [
                                        kGreen400,
                                        kGreen200,
                                        kGreen400
                                      ],
                                      stops: const [0, 0.5, 1],
                                      begin: Alignment(_shimX.value - 1, 0),
                                      end: Alignment(_shimX.value + 1, 0),
                                    ).createShader(b),
                                    child: Text(
                                      '៛ 0.00',
                                      style: _t(
                                        s: 34,
                                        c: kGreen500,
                                        w: FontWeight.w700,
                                        h: 1,
                                      ),
                                    ),
                                  ),
                                )
                              : Text(
                                  '• • • • •',
                                  style: _t(
                                    s: 26,
                                    c: Colors.grey.shade400,
                                    w: FontWeight.w700,
                                    h: 1,
                                  ),
                                ),
                        ),
                        GestureDetector(
                          onTap: () => setState(() => _showBal = !_showBal),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: kGreen100.withOpacity(0.10),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(
                              _showBal
                                  ? Icons.visibility_rounded
                                  : Icons.visibility_off_rounded,
                              color: kGreen200,
                              size: 18,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Align(
                      alignment: Alignment.centerRight,
                      child: _Pressable(
                        onTap: () {},
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 9,
                          ),
                          decoration: BoxDecoration(
                            color: kGreen100.withOpacity(0.08),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: kGreen100.withOpacity(0.25),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.swap_horiz_rounded,
                                  color: kGreen200, size: 16),
                              const SizedBox(width: 6),
                              Text(
                                'ធូទាត់ និងផ្ទេរប្រាក់',
                                style: _t(
                                  s: 12,
                                  c: kGreen300,
                                  w: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ════════════════════════════════════════════════════════════
  //   FIXED _bankingServicesCard() - Compact white card
  // ════════════════════════════════════════════════════════════
  Widget _bankingServicesCard() {
    final items = [
      _SI('assets/1.png', 'គណនី'),
      _SI('assets/2.png', 'ការធូទាត់'),
      _SI('assets/3.png', 'ផ្ទេរប្រាក់'),
      _SI('assets/4.png', 'បណ្ណ'),
      _SI('assets/5.png', 'កម្ចី'),
      _SI('assets/6.png', 'សេវាកម្ម'),
    ];

    return Container(
      decoration: BoxDecoration(
        color: kGreen500,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: kWhite.withOpacity(0.08)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.20),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Row(
              children: [
                const Icon(Icons.account_balance_rounded,
                    color: kGoldL, size: 16),
                const SizedBox(width: 8),
                Text(
                  'សេវាកម្មធនាគារ',
                  style: _t(s: 15, w: FontWeight.w700),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          // FIXED: Compact white card with reduced height
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              constraints: const BoxConstraints(maxHeight: 270),
              decoration: BoxDecoration(
                color: kWhite,
                borderRadius: BorderRadius.circular(18),
              ),
              child: GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 3,
                mainAxisSpacing: 4,
                crossAxisSpacing: 4,
                childAspectRatio: 0.95,
                children: items.asMap().entries.map((e) {
                  return _ServiceItem(item: e.value, idx: e.key);
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ════════════════════════════════════════════════════════════
  //   FIXED _walletCard() - Full image card with border radius
  // ════════════════════════════════════════════════════════════
  Widget _walletCard() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: Container(
        height: 160,
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.18),
              blurRadius: 14,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              'assets/A.png',
              fit: BoxFit.cover,
            ),
          ],
        ),
      ),
    );
  }

  Widget _khqrBanner() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: Container(
        height: 172,
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.18),
              blurRadius: 14,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              'assets/C.jpg',
              fit: BoxFit.cover,
            ),
          ],
        ),
      ),
    );
  }

  Widget _insuranceCard() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: Container(
        height: 160,
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.18),
              blurRadius: 14,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              'assets/B.png',
              fit: BoxFit.cover,
            ),
          ],
        ),
      ),
    );
  }

  Widget _qrPromoCard() {
    return Container(
      decoration: BoxDecoration(
        color: kWhite,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.14),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'ប្រើកម្មវិធីរបស់អ្នក',
                    style: _t(s: 16, c: kGreen600, w: FontWeight.w700),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'កំណត់ជម្រើសទូទៅ ដើម្បីប្រើប្រាស់ឱ្យកាន់តែងាយស្រួល និងមានរបៀបរៀបរយជាងមុន។',
                    style: _t(
                      s: 11,
                      c: const Color(0xFF3D6B4A),
                      h: 1.5,
                    ),
                  ),
                  const SizedBox(height: 14),
                  _Pressable(
                    onTap: () {},
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: kGreen100.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: kGreen100.withOpacity(0.35),
                        ),
                      ),
                      child: Text(
                        'កំណត់ទូទៅ',
                        style: _t(s: 12, c: kGreen300, w: FontWeight.w700),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 14),
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [kGreen400, kGreen600],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: kGreen600.withOpacity(0.45),
                    blurRadius: 14,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: const Center(
                child: Icon(Icons.tune_rounded, color: kWhite, size: 30),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ════════════════════════════════════════════════════════════
  //   FIXED _bottomNav() - Height changed from 1 to 68
  // ════════════════════════════════════════════════════════════
  Widget _bottomNav() {
    final tabs = [
      _NI(Icons.home_rounded, 'គណនី'),
      _NI(Icons.star_rounded, 'អត្ថប្រយោជន៍'),
      _NI(Icons.qr_code_2_rounded, ''),
      _NI(Icons.savings_outlined, 'សន្សំ'),
      _NI(Icons.more_horiz_rounded, 'ផ្សេងទៀត'),
    ];

    return Container(
      decoration: BoxDecoration(
        color: kGreen700,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 24,
            offset: const Offset(0, -3),
          ),
        ],
        border: Border(
          top: BorderSide(color: kWhite.withOpacity(0.08)),
        ),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 68,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: tabs.asMap().entries.map((e) {
              final i = e.key;
              final tab = e.value;

              if (i == 2) {
                return SizedBox(
                  width: 64,
                  height: 64,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      AnimatedBuilder(
                        animation: _pScale,
                        builder: (_, __) => Transform.scale(
                          scale: _pScale.value,
                          child: Opacity(
                            opacity: _pAlpha.value,
                            child: Container(
                              width: 52,
                              height: 52,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: kAccent, width: 2),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Container(
                        width: 54,
                        height: 54,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            colors: [kAccent, kGreen300],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: kAccent.withOpacity(0.55),
                              blurRadius: 18,
                              spreadRadius: -2,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Image.asset(
                            'assets/qrcode.png',
                            width: 152,
                            height: 122,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      Positioned(
                        top: 0,
                        right: 0,
                        child: Container(
                          width: 24,
                          height: 24,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }

              final active = _navIdx == i;
              return GestureDetector(
                onTap: () => setState(() => _navIdx = i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutCubic,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: active
                        ? kAccent.withOpacity(0.18)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        tab.icon,
                        color: active ? kAccent : kWhite.withOpacity(0.38),
                        size: 21,
                      ),
                      const SizedBox(height: 3),
                      Text(
                        tab.label,
                        style: _t(
                          s: 10,
                          c: active ? kAccent : kWhite.withOpacity(0.38),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════
//   SHARED COMPONENTS
// ════════════════════════════════════════════════════════════

class _Background extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(
          'assets/background_screen.png',
          fit: BoxFit.cover,
        ),
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.white.withOpacity(0.04),
                  Colors.transparent,
                  Colors.black.withOpacity(0.12),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
        ),
        Positioned.fill(child: CustomPaint(painter: _HexPainter())),
      ],
    );
  }
}

class _SI {
  final String i;
  final String l;
  const _SI(this.i, this.l);
}

class _ServiceItem extends StatefulWidget {
  final _SI item;
  final int idx;

  const _ServiceItem({
    required this.item,
    required this.idx,
  });

  @override
  State<_ServiceItem> createState() => _ServiceItemState();
}

class _ServiceItemState extends State<_ServiceItem>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c;
  late final Animation<double> _sc;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 110),
    );
    _sc = Tween<double>(begin: 1, end: 0.94).animate(
      CurvedAnimation(parent: _c, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _c.forward(),
      onTapUp: (_) => _c.reverse(),
      onTapCancel: () => _c.reverse(),
      child: ScaleTransition(
        scale: _sc,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 80,
              height: 80,
              child: Center(
                child: Image.asset(
                  widget.item.i,
                  width: 70,
                  height: 70,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              widget.item.l,
              textAlign: TextAlign.center,
              style: GoogleFonts.dangrek(
                fontSize: 12,
                color: kGreen600,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Pressable extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;

  const _Pressable({
    required this.child,
    required this.onTap,
  });

  @override
  State<_Pressable> createState() => _PressableState();
}

class _PressableState extends State<_Pressable>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c;
  late final Animation<double> _sc;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
    );
    _sc = Tween<double>(begin: 1, end: 0.96).animate(
      CurvedAnimation(parent: _c, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _c.forward(),
      onTapUp: (_) {
        _c.reverse();
        widget.onTap();
      },
      onTapCancel: () => _c.reverse(),
      child: ScaleTransition(scale: _sc, child: widget.child),
    );
  }
}

class _Circ extends StatelessWidget {
  final double size;
  final Color color;

  const _Circ(this.size, this.color);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      height: 100,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
      ),
    );
  }
}

class _FadeSlide {
  final Animation<double> fade;
  final Animation<Offset> slide;

  _FadeSlide(AnimationController c, double s, double e)
      : fade = Tween<double>(begin: 0, end: 1).animate(
          CurvedAnimation(
            parent: c,
            curve: Interval(s, e, curve: Curves.easeOutCubic),
          ),
        ),
        slide = Tween<Offset>(
          begin: const Offset(0, 0.06),
          end: Offset.zero,
        ).animate(
          CurvedAnimation(
            parent: c,
            curve: Interval(s, e, curve: Curves.easeOutCubic),
          ),
        );
}

class _NI {
  final IconData icon;
  final String label;
  const _NI(this.icon, this.label);
}

class _HexPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty ||
        size.isInfinite ||
        size.width.isNaN ||
        size.height.isNaN) {
      return;
    }

    final p = Paint()
      ..color = Colors.white.withOpacity(0.025)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.7;

    const r = 32.0;
    final h = r * math.sqrt(3);
    final path = Path();

    for (double y = -h; y < size.height + h; y += h) {
      for (double x = -r * 2; x < size.width + r * 2; x += r * 3) {
        _addHex(path, Offset(x, y), r);
        _addHex(path, Offset(x + r * 1.5, y + h * 0.5), r);
      }
    }

    canvas.drawPath(path, p);
  }

  void _addHex(Path path, Offset o, double r) {
    for (int i = 0; i < 6; i++) {
      final a = math.pi / 180 * (60 * i - 30);
      final pt = Offset(
        o.dx + r * math.cos(a),
        o.dy + r * math.sin(a),
      );
      if (i == 0) {
        path.moveTo(pt.dx, pt.dy);
      } else {
        path.lineTo(pt.dx, pt.dy);
      }
    }
    path.close();
  }

  @override
  bool shouldRepaint(_HexPainter oldDelegate) => false;
}