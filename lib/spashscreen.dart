import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:hardware_store/home_screen.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<StatefulWidget> createState() => SplashState();
}

class SplashState extends State<SplashScreen> with TickerProviderStateMixin {

  late final AnimationController _orbitController;

  late final AnimationController _pulseController;


  late final AnimationController _logoController;
  late final Animation<double> _logoScale;
  late final Animation<double> _logoRotation;


  late final AnimationController _textController;
  late final Animation<double> _titleFade;
  late final Animation<Offset> _titleSlide;
  late final Animation<double> _subtitleFade;
  late final Animation<Offset> _subtitleSlide;


  late final AnimationController _progressController;

  late final AnimationController _exitController;

  static const _navyDeep = Color(0xFF0A1B2E);
  static const _navy = Color(0xFF102A43);
  static const _navyLight = Color(0xFF1A3C5E);
  static const _accent = Color(0xFFFFB703);
  static const _sky = Color(0xFF48CAE4);

  final List<_OrbitIcon> _orbitIcons = const [
    _OrbitIcon(Icons.plumbing, _sky),
    _OrbitIcon(Icons.build, Colors.white),
    _OrbitIcon(Icons.bolt, _accent),
    _OrbitIcon(Icons.lightbulb, _accent),
    _OrbitIcon(Icons.power, _sky),
    _OrbitIcon(Icons.handyman, Colors.white),
    _OrbitIcon(Icons.water_drop, _sky),
    _OrbitIcon(Icons.hardware, Colors.white),
  ];

  @override
  void initState() {
    super.initState();

    _orbitController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 16),
    )..repeat();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat();

    _logoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _logoScale = CurvedAnimation(
      parent: _logoController,
      curve: Curves.elasticOut,
    );
    _logoRotation = Tween<double>(begin: -0.35, end: 0).animate(
      CurvedAnimation(parent: _logoController, curve: Curves.easeOutBack),
    );

    _textController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _titleFade = CurvedAnimation(
      parent: _textController,
      curve: const Interval(0.0, 0.7, curve: Curves.easeOut),
    );
    _titleSlide = Tween<Offset>(
      begin: const Offset(0, 0.4),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _textController,
      curve: const Interval(0.0, 0.7, curve: Curves.easeOut),
    ));
    _subtitleFade = CurvedAnimation(
      parent: _textController,
      curve: const Interval(0.3, 1.0, curve: Curves.easeOut),
    );
    _subtitleSlide = Tween<Offset>(
      begin: const Offset(0, 0.4),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _textController,
      curve: const Interval(0.3, 1.0, curve: Curves.easeOut),
    ));

    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat();

    _exitController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 450),
    );

    _runSequence();
  }

  Future<void> _runSequence() async {
    await Future.delayed(const Duration(milliseconds: 150));
    if (!mounted) return;
    _logoController.forward();

    await Future.delayed(const Duration(milliseconds: 350));
    if (!mounted) return;
    _textController.forward();

    await Future.delayed(const Duration(milliseconds: 1900));
    if (!mounted) return;
    await _exitController.forward();

    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 500),
        pageBuilder: (_, anim, __) => FadeTransition(
          opacity: anim,
          child: const HomeScreen(),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _orbitController.dispose();
    _pulseController.dispose();
    _logoController.dispose();
    _textController.dispose();
    _progressController.dispose();
    _exitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return AnimatedBuilder(
      animation: _exitController,
      builder: (context, child) => Opacity(
        opacity: 1 - _exitController.value,
        child: child,
      ),
      child: Scaffold(
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [_navyDeep, _navy, _navyLight],
            ),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              // ── Expanding pulse rings ──
              AnimatedBuilder(
                animation: _pulseController,
                builder: (context, _) {
                  return Stack(
                    alignment: Alignment.center,
                    children: List.generate(3, (i) {
                      final t = (_pulseController.value + i / 3) % 1.0;
                      return Opacity(
                        opacity: (1 - t) * 0.35,
                        child: Container(
                          width: 120 + t * 220,
                          height: 120 + t * 220,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: _sky,
                              width: 1.4,
                            ),
                          ),
                        ),
                      );
                    }),
                  );
                },
              ),

              // ── Orbiting icons around the logo ──
              AnimatedBuilder(
                animation: _orbitController,
                builder: (context, _) {
                  return SizedBox(
                    width: size.width * 0.78,
                    height: size.width * 0.78,
                    child: Stack(
                      children: List.generate(_orbitIcons.length, (i) {
                        final baseAngle =
                            (2 * math.pi / _orbitIcons.length) * i;
                        final angle =
                            baseAngle + _orbitController.value * 2 * math.pi;
                        final radius = size.width * 0.36;
                        final dx = radius * math.cos(angle);
                        final dy = radius * math.sin(angle);
                        final oi = _orbitIcons[i];
                        return Positioned(
                          left: size.width * 0.39 + dx,
                          top: size.width * 0.39 + dy,
                          child: Icon(
                            oi.icon,
                            size: 22,
                            color: oi.color.withOpacity(0.55),
                          ),
                        );
                      }),
                    ),
                  );
                },
              ),

              // ── Main content ──
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Logo badge
                  AnimatedBuilder(
                    animation: _logoController,
                    builder: (context, child) => Transform.rotate(
                      angle: _logoRotation.value,
                      child: Transform.scale(
                        scale: _logoScale.value,
                        child: child,
                      ),
                    ),
                    child: Container(
                      width: 116,
                      height: 116,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [_navyLight, _sky],
                        ),
                        border: Border.all(
                            color: Colors.white.withOpacity(0.25), width: 2),
                        boxShadow: [
                          BoxShadow(
                            color: _sky.withOpacity(0.45),
                            blurRadius: 30,
                            spreadRadius: 4,
                          ),
                          BoxShadow(
                            color: Colors.black.withOpacity(0.35),
                            blurRadius: 18,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Icon(Icons.storefront_rounded,
                              size: 46, color: Colors.white.withOpacity(0.95)),
                          Positioned(
                            right: 14,
                            bottom: 14,
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: const BoxDecoration(
                                color: _accent,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.bolt,
                                  size: 14, color: _navyDeep),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Shop name
                  SlideTransition(
                    position: _titleSlide,
                    child: FadeTransition(
                      opacity: _titleFade,
                      child: const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 36),
                        child: Text(
                          'Abbass Sentery\n& Electronics Shop',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            height: 1.25,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.2,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  // Tagline
                  SlideTransition(
                    position: _subtitleSlide,
                    child: FadeTransition(
                      opacity: _subtitleFade,
                      child: Text(
                        'Plumbing  •  Hardware  •  Electronics',
                        style: TextStyle(
                          color: _sky.withOpacity(0.9),
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              // ── Bottom shimmering progress bar ──
              Positioned(
                bottom: 56,
                child: FadeTransition(
                  opacity: _titleFade,
                  child: _ShimmerBar(controller: _progressController),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OrbitIcon {
  final IconData icon;
  final Color color;
  const _OrbitIcon(this.icon, this.color);
}

/// A small animated progress indicator: a track with a light
/// "shimmer" block that sweeps back and forth, instead of a
/// generic CircularProgressIndicator.
class _ShimmerBar extends StatelessWidget {
  final AnimationController controller;
  const _ShimmerBar({required this.controller});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 140,
      height: 4,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: Container(
          color: Colors.white.withOpacity(0.12),
          child: AnimatedBuilder(
            animation: controller,
            builder: (context, _) {
              final t = controller.value; // 0..1
              // ping-pong 0..1..0
              final pos = t < 0.5 ? t * 2 : (1 - t) * 2;
              return Align(
                alignment: Alignment(-1 + pos * 2, 0),
                child: FractionallySizedBox(
                  widthFactor: 0.35,
                  child: Container(
                    height: 4,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFF48CAE4),
                          Color(0xFFFFB703),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}