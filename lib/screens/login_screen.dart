import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../components/common.dart';
import '../theme/app_theme.dart';
import 'admin_shell.dart';
import 'main_shell.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool hidden = true;
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void enter() {
    final hasEmail = emailController.text.trim().isNotEmpty;
    final hasPassword = passwordController.text.isNotEmpty;
    if (hasEmail != hasPassword) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Enter both fields for Admin, or leave both blank for Student.',
          ),
        ),
      );
      return;
    }
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => hasEmail ? const AdminShell() : const MainShell(),
      ),
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.primary,
    resizeToAvoidBottomInset: false,
    body: SafeArea(
      bottom: false,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final height = constraints.maxHeight;
          final formTop = (height * .31).clamp(220.0, 252.0);
          final compact = height < 720;
          return Stack(
            fit: StackFit.expand,
            clipBehavior: Clip.none,
            children: [
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: formTop + 38,
                child: _LoginHero(height: formTop + 38),
              ),
              Positioned(
                top: formTop,
                left: 0,
                right: 0,
                bottom: 0,
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.fromLTRB(
                    18,
                    compact ? 22 : 28,
                    18,
                    compact ? 12 : 18,
                  ),
                  decoration: const BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(46),
                    ),
                  ),
                  child: LayoutBuilder(
                    builder: (context, formConstraints) => FittedBox(
                      alignment: Alignment.topCenter,
                      fit: BoxFit.scaleDown,
                      child: SizedBox(
                        width: formConstraints.maxWidth,
                        // Keep the design canvas taller than the form's natural
                        // height. FittedBox then scales the complete form to the
                        // device instead of letting this inner Column overflow.
                        height: 560,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Center(
                              child: Text(
                                'Welcome Back',
                                style: TextStyle(
                                  color: AppColors.dark,
                                  fontSize: 30,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Center(
                              child: Text(
                                'Sign in to continue your genetics journey.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: AppColors.secondary,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                            SizedBox(height: compact ? 14 : 18),
                            const _FieldLabel('Email Address'),
                            const SizedBox(height: 8),
                            TextField(
                              key: Key('emailField'),
                              controller: emailController,
                              keyboardType: TextInputType.emailAddress,
                              decoration: InputDecoration(
                                prefixIcon: Icon(Icons.mail_outline),
                                hintText: 'student@university.edu',
                              ),
                            ),
                            SizedBox(height: compact ? 10 : 14),
                            const _FieldLabel('Password'),
                            const SizedBox(height: 8),
                            TextField(
                              key: const Key('passwordField'),
                              controller: passwordController,
                              obscureText: hidden,
                              decoration: InputDecoration(
                                prefixIcon: const Icon(Icons.lock_outline),
                                hintText: '••••••••',
                                suffixIcon: IconButton(
                                  tooltip: hidden
                                      ? 'Show password'
                                      : 'Hide password',
                                  onPressed: () =>
                                      setState(() => hidden = !hidden),
                                  icon: Icon(
                                    hidden
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined,
                                  ),
                                ),
                              ),
                            ),
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton(
                                onPressed: () =>
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          'Password recovery is not needed for this prototype.',
                                        ),
                                      ),
                                    ),
                                child: const Text(
                                  'Forgot Password?',
                                  style: TextStyle(color: AppColors.dark),
                                ),
                              ),
                            ),
                            const Center(
                              child: Text(
                                'Leave both fields blank for Student · Enter both for Admin',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: AppColors.secondary,
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            SizedBox(height: compact ? 2 : 5),
                            PrimaryButton(label: 'Login', onPressed: enter),
                            SizedBox(height: compact ? 10 : 14),
                            const _DividerLabel(),
                            SizedBox(height: compact ? 10 : 14),
                            SecondaryButton(
                              label: 'Create Account',
                              onPressed: enter,
                            ),
                            SizedBox(height: compact ? 8 : 12),
                            const Center(
                              child: Text.rich(
                                TextSpan(
                                  text: 'By continuing, you agree to our ',
                                  children: [
                                    TextSpan(
                                      text: 'Terms',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                    TextSpan(text: ' and '),
                                    TextSpan(
                                      text: 'Privacy Policy.',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ],
                                ),
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: AppColors.secondary,
                                  fontSize: 12,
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
            ],
          );
        },
      ),
    ),
  );
}

class _LoginHero extends StatefulWidget {
  const _LoginHero({required this.height});
  final double height;

  @override
  State<_LoginHero> createState() => _LoginHeroState();
}

class _LoginHeroState extends State<_LoginHero>
    with SingleTickerProviderStateMixin {
  late final AnimationController controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 4600),
  )..repeat(reverse: true);

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SizedBox(
    height: widget.height,
    width: double.infinity,
    child: AnimatedBuilder(
      animation: controller,
      builder: (context, child) => Stack(
        alignment: Alignment.center,
        children: [
          const Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF5B3D2E),
                    AppColors.primary,
                    Color(0xFF8A644D),
                  ],
                  stops: [0, .55, 1],
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: CustomPaint(
              painter: _AnimatedRingsPainter(controller.value),
            ),
          ),
          Transform.translate(
            offset: Offset(15 * controller.value, -9 * controller.value),
            child: Transform.rotate(
              angle: .075 * controller.value,
              child: const Stack(
                children: [
                  _PatternIcon(Icons.biotech_outlined, 22, 18, 50, -.18),
                  _PatternIcon(Icons.hub_outlined, 210, 8, 40, .12),
                  _PatternIcon(Icons.grid_4x4, 25, 135, 44, -.18),
                  _PatternIcon(Icons.science_outlined, 345, 45, 42, .13),
                  _PatternIcon(Icons.grain, 330, 175, 52, -.14),
                  _PatternIcon(Icons.bubble_chart_outlined, 16, 210, 38, .12),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Transform.scale(
                      scale: .86 + (.34 * controller.value),
                      child: Container(
                        width: 118,
                        height: 118,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.nude.withValues(
                            alpha: .07 + (.09 * controller.value),
                          ),
                          border: Border.all(
                            color: AppColors.nude.withValues(alpha: .14),
                          ),
                        ),
                      ),
                    ),
                    Transform.scale(
                      scale: .96 + (.065 * controller.value),
                      child: Container(
                        width: 86,
                        height: 86,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: AppColors.border, width: 3),
                          boxShadow: const [
                            BoxShadow(color: Color(0x33000000), blurRadius: 8),
                          ],
                        ),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            GridView.count(
                              crossAxisCount: 2,
                              physics: const NeverScrollableScrollPhysics(),
                              children: const [
                                _AlleleTile('G', AppColors.cream),
                                _AlleleTile('g', AppColors.sage),
                                _AlleleTile('G', AppColors.sage),
                                _AlleleTile('g', AppColors.cream),
                              ],
                            ),
                            Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: AppColors.primary,
                                  width: 2,
                                ),
                              ),
                              child: const Icon(
                                Icons.science,
                                color: AppColors.dark,
                                size: 25,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                const Text(
                  'GeneQuest',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 3),
                const Text(
                  'Explore Traits. Predict Possibilities.',
                  style: TextStyle(color: AppColors.nude, fontSize: 14),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

class _AnimatedRingsPainter extends CustomPainter {
  const _AnimatedRingsPainter(this.progress);
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final ringPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..color = AppColors.nude.withValues(alpha: .1);
    final bubblePaint = Paint()
      ..style = PaintingStyle.fill
      ..color = AppColors.nude.withValues(alpha: .075);

    final rings = <(double, double, double, double)>[
      (.10, .19, 26, 1),
      (.86, .16, 38, -1),
      (.08, .72, 18, -1),
      (.91, .69, 28, 1),
      (.72, .40, 13, 1),
    ];
    for (var i = 0; i < rings.length; i++) {
      final ring = rings[i];
      final phase = (progress * 6.283) + i;
      final center = Offset(
        (size.width * ring.$1) + (math.sin(phase) * 13 * ring.$4),
        (size.height * ring.$2) + (math.cos(phase) * 9),
      );
      canvas.drawCircle(center, ring.$3, ringPaint);
      canvas.drawCircle(center, ring.$3 * .42, ringPaint);
    }

    for (var i = 0; i < 12; i++) {
      final x = size.width * (((i * 37) % 100) / 100);
      final baseY = size.height * (((i * 61) % 100) / 100);
      final y = (baseY - progress * (18 + i % 4 * 2)) % size.height;
      canvas.drawCircle(Offset(x, y), 2.5 + (i % 3) * 1.8, bubblePaint);
    }
  }

  @override
  bool shouldRepaint(covariant _AnimatedRingsPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

class _PatternIcon extends StatelessWidget {
  const _PatternIcon(this.icon, this.left, this.top, this.size, this.rotation);
  final IconData icon;
  final double left, top, size, rotation;

  @override
  Widget build(BuildContext context) => Positioned(
    left: left,
    top: top,
    child: Transform.rotate(
      angle: rotation,
      child: Icon(
        icon,
        size: size,
        color: AppColors.nude.withValues(alpha: .13),
      ),
    ),
  );
}

class _AlleleTile extends StatelessWidget {
  const _AlleleTile(this.letter, this.color);
  final String letter;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.all(2),
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(8),
    ),
    child: Text(
      letter,
      style: const TextStyle(
        color: AppColors.primary,
        fontWeight: FontWeight.w800,
      ),
    ),
  );
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: const TextStyle(
      color: AppColors.dark,
      fontSize: 15,
      fontWeight: FontWeight.w800,
    ),
  );
}

class _DividerLabel extends StatelessWidget {
  const _DividerLabel();

  @override
  Widget build(BuildContext context) => const Row(
    children: [
      Expanded(child: Divider(color: AppColors.border)),
      Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Text('or', style: TextStyle(fontWeight: FontWeight.w700)),
      ),
      Expanded(child: Divider(color: AppColors.border)),
    ],
  );
}
