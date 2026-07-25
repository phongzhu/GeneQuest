import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 5400),
  );
  Timer? _timer;
  bool _started = false;
  bool _reduceMotion = false;
  bool _logoPressed = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    _reduceMotion = MediaQuery.disableAnimationsOf(context);
    if (_reduceMotion) {
      _controller.value = .78;
    } else {
      _controller.forward();
    }
    _timer = Timer(
      Duration(milliseconds: _reduceMotion ? 900 : 5600),
      _openLogin,
    );
  }

  void _openLogin() {
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        pageBuilder: (_, animation, secondaryAnimation) => const LoginScreen(),
        transitionDuration: const Duration(milliseconds: 500),
        transitionsBuilder: (_, animation, secondaryAnimation, child) =>
            SlideTransition(
              position:
                  Tween<Offset>(
                    begin: const Offset(0, .025),
                    end: Offset.zero,
                  ).animate(
                    CurvedAnimation(
                      parent: animation,
                      curve: Curves.easeOutCubic,
                    ),
                  ),
              child: FadeTransition(
                opacity: CurvedAnimation(
                  parent: animation,
                  curve: Curves.easeOutCubic,
                ),
                child: child,
              ),
            ),
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  Animation<double> _stage(double begin, double end, Curve curve) =>
      CurvedAnimation(
        parent: _controller,
        curve: Interval(begin, end, curve: curve),
      );

  @override
  Widget build(BuildContext context) {
    final logo = _stage(0, .22, Curves.elasticOut);
    final title = _stage(.19, .38, Curves.easeOutBack);
    final tagline = _stage(.34, .5, Curves.easeOutCubic);
    final loader = _stage(.47, .64, Curves.easeOutCubic);
    final status = _stage(.59, .75, Curves.easeOutCubic);
    final exit = _reduceMotion
        ? const AlwaysStoppedAnimation<double>(0)
        : _stage(.84, 1, Curves.easeInCubic);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Semantics(
        label: 'GeneQuest is initializing',
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) => Opacity(
            opacity: 1 - exit.value,
            child: Transform.translate(
              offset: Offset(0, -24 * exit.value),
              child: Transform.scale(
                scale: 1 + (.045 * exit.value),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CustomPaint(
                      painter: _SplashBackgroundPainter(_controller.value),
                    ),
                    SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Column(
                          children: [
                            const Spacer(flex: 4),
                            FadeTransition(
                              opacity: logo,
                              child: Transform.rotate(
                                angle: -.14 * (1 - logo.value),
                                child: ScaleTransition(
                                  scale: Tween<double>(
                                    begin: .36,
                                    end: 1,
                                  ).animate(logo),
                                  child: GestureDetector(
                                    onTapDown: (_) =>
                                        setState(() => _logoPressed = true),
                                    onTapUp: (_) =>
                                        setState(() => _logoPressed = false),
                                    onTapCancel: () =>
                                        setState(() => _logoPressed = false),
                                    child: AnimatedScale(
                                      scale: _logoPressed ? .9 : 1,
                                      duration: const Duration(
                                        milliseconds: 130,
                                      ),
                                      curve: Curves.easeOutBack,
                                      child: const _SplashLogo(),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 34),
                            FadeTransition(
                              opacity: title,
                              child: SlideTransition(
                                position: Tween<Offset>(
                                  begin: const Offset(0, .35),
                                  end: Offset.zero,
                                ).animate(title),
                                child: const Text(
                                  'GeneQuest',
                                  style: TextStyle(
                                    color: AppColors.primary,
                                    fontSize: 34,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: -.8,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            FadeTransition(
                              opacity: tagline,
                              child: const Text(
                                'Explore Traits. Predict Possibilities.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: AppColors.secondary,
                                  fontSize: 17,
                                  fontStyle: FontStyle.italic,
                                  letterSpacing: .2,
                                ),
                              ),
                            ),
                            const SizedBox(height: 54),
                            FadeTransition(
                              opacity: loader,
                              child: _GenomeLoader(progress: _controller.value),
                            ),
                            const Spacer(flex: 5),
                            FadeTransition(
                              opacity: status,
                              child: const Column(
                                children: [
                                  _LoadingDots(),
                                  SizedBox(height: 18),
                                  Text(
                                    'INITIALIZING GENOME',
                                    style: TextStyle(
                                      color: AppColors.secondary,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: 3,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 44),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SplashLogo extends StatelessWidget {
  const _SplashLogo();

  @override
  Widget build(BuildContext context) => Container(
    width: 142,
    height: 142,
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(28),
      border: Border.all(color: AppColors.border, width: 2),
      boxShadow: const [
        BoxShadow(
          color: Color(0x1F3F2A20),
          blurRadius: 28,
          offset: Offset(0, 12),
        ),
      ],
    ),
    child: Stack(
      alignment: Alignment.center,
      children: [
        GridView.count(
          padding: EdgeInsets.zero,
          crossAxisCount: 2,
          physics: const NeverScrollableScrollPhysics(),
          children: const [
            _AlleleCell('G', AppColors.cream),
            _AlleleCell('g', AppColors.sage),
            _AlleleCell('G', AppColors.sage),
            _AlleleCell('g', AppColors.cream),
          ],
        ),
        Container(
          width: 72,
          height: 72,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.primary, width: 2.5),
            boxShadow: const [
              BoxShadow(color: Color(0x1A3F2A20), blurRadius: 8),
            ],
          ),
          child: const Icon(Icons.science, color: AppColors.primary, size: 40),
        ),
      ],
    ),
  );
}

class _AlleleCell extends StatelessWidget {
  const _AlleleCell(this.letter, this.color);
  final String letter;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.all(3),
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Text(
      letter,
      style: const TextStyle(
        color: AppColors.primary,
        fontSize: 20,
        fontWeight: FontWeight.w800,
      ),
    ),
  );
}

class _GenomeLoader extends StatelessWidget {
  const _GenomeLoader({required this.progress});
  final double progress;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 44,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(5, (index) {
        final wave = math.sin((progress * math.pi * 5) - (index * .7));
        final height = 15 + ((wave + 1) * 8);
        return AnimatedContainer(
          duration: const Duration(milliseconds: 90),
          width: 7,
          height: height,
          margin: const EdgeInsets.symmetric(horizontal: 7),
          decoration: BoxDecoration(
            color: index.isOdd ? AppColors.success : AppColors.primary,
            borderRadius: BorderRadius.circular(10),
          ),
        );
      }),
    ),
  );
}

class _LoadingDots extends StatelessWidget {
  const _LoadingDots();

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: const [
      _Dot(AppColors.primary),
      _Dot(AppColors.success),
      _Dot(AppColors.secondary),
    ],
  );
}

class _Dot extends StatelessWidget {
  const _Dot(this.color);
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    width: 10,
    height: 10,
    margin: const EdgeInsets.symmetric(horizontal: 5),
    decoration: BoxDecoration(color: color, shape: BoxShape.circle),
  );
}

class _SplashBackgroundPainter extends CustomPainter {
  const _SplashBackgroundPainter(this.progress);
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final wash = Paint()
      ..shader = const RadialGradient(
        colors: [Colors.white, AppColors.background, AppColors.cream],
        stops: [0, .7, 1],
      ).createShader(Offset.zero & size);
    canvas.drawRect(Offset.zero & size, wash);

    final random = math.Random(24);
    final particle = Paint()
      ..color = AppColors.lightBrown.withValues(alpha: .2);
    for (var i = 0; i < 72; i++) {
      final x = random.nextDouble() * size.width;
      final baseY = random.nextDouble() * size.height;
      final y = (baseY + progress * (14 + i % 7)) % size.height;
      canvas.drawCircle(Offset(x, y), .5 + random.nextDouble() * 1.2, particle);
    }

    final orbitPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..color = AppColors.lightBrown.withValues(alpha: .13);
    final nodePaint = Paint()
      ..style = PaintingStyle.fill
      ..color = AppColors.success.withValues(alpha: .16);
    final phase = progress * math.pi * 2;
    final orbitCenters = [
      Offset(size.width * .15, size.height * .22),
      Offset(size.width * .87, size.height * .28),
      Offset(size.width * .12, size.height * .72),
      Offset(size.width * .86, size.height * .76),
    ];
    for (var i = 0; i < orbitCenters.length; i++) {
      final center =
          orbitCenters[i] +
          Offset(math.sin(phase + i) * 9, math.cos(phase + i) * 7);
      final radius = 20.0 + (i * 5);
      canvas.drawCircle(center, radius, orbitPaint);
      final node =
          center +
          Offset(
            math.cos(phase * 1.5 + i) * radius,
            math.sin(phase * 1.5 + i) * radius,
          );
      canvas.drawCircle(node, 3.5, nodePaint);
    }

    final moleculeCenter = Offset(
      size.width * .76 + math.sin(phase) * 8,
      size.height * .12 + math.cos(phase) * 5,
    );
    final moleculeLine = Paint()
      ..strokeWidth = 1.4
      ..color = AppColors.primary.withValues(alpha: .1);
    for (var i = 0; i < 6; i++) {
      final angle = phase * .3 + (i * math.pi / 3);
      final node =
          moleculeCenter + Offset(math.cos(angle) * 25, math.sin(angle) * 25);
      canvas.drawLine(moleculeCenter, node, moleculeLine);
      canvas.drawCircle(node, 4, nodePaint);
    }
    canvas.drawCircle(moleculeCenter, 5, nodePaint);
  }

  @override
  bool shouldRepaint(covariant _SplashBackgroundPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
