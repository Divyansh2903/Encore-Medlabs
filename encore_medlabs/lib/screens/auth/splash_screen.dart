import 'dart:math' as math;

import 'package:encore_medlabs/constants/colors.dart';
import 'package:encore_medlabs/constants/constants.dart';
import 'package:encore_medlabs/screens/auth/landing_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    Future.delayed(const Duration(milliseconds: 3200), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            transitionDuration: const Duration(milliseconds: 600),
            pageBuilder: (_, __, ___) => const LandingScreen(),
            transitionsBuilder: (_, animation, __, child) =>
                FadeTransition(opacity: animation, child: child),
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF2A1208),
              Color(0xFF61321E),
              Color(0xFF8B4A28),
              Color(0xFFB07D3F),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Stack(
          children: [
            // Background decorative circles
            Positioned(
              top: -80.r,
              right: -60.r,
              child: _GlowCircle(size: 280.r, opacity: 0.07),
            ),
            Positioned(
              bottom: -100.r,
              left: -80.r,
              child: _GlowCircle(size: 320.r, opacity: 0.06),
            ),
            Positioned(
              top: 160.r,
              left: -40.r,
              child: _GlowCircle(size: 140.r, opacity: 0.05),
            ),

            // Main content
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Pulsing glow ring behind logo
                  AnimatedBuilder(
                    animation: _pulseController,
                    builder: (context, child) {
                      return Container(
                        width: 170.r,
                        height: 170.r,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primaryLighter.withValues(
                                alpha: 0.15 +
                                    0.12 * _pulseController.value,
                              ),
                              blurRadius:
                                  40 + 20 * _pulseController.value,
                              spreadRadius:
                                  8 + 8 * _pulseController.value,
                            ),
                          ],
                        ),
                        child: child,
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [
                            AppColors.primaryLighter.withValues(alpha: 0.18),
                            Colors.transparent,
                          ],
                        ),
                      ),
                      padding: EdgeInsets.all(20.r),
                      child: Image.asset(
                        Constants.logo,
                        height: 110.r,
                        width: 110.r,
                        fit: BoxFit.contain,
                      ),
                    ),
                  )
                      .animate()
                      .scale(
                        begin: const Offset(0.4, 0.4),
                        end: const Offset(1.0, 1.0),
                        duration: 700.ms,
                        curve: Curves.easeOutBack,
                      )
                      .fadeIn(duration: 500.ms),

                  SizedBox(height: 36.h),

                  // App name
                  Text(
                    'ENCORE MEDLABS',
                    style: TextStyle(
                      fontSize: 26.sp,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryLighter,
                      letterSpacing: 4.0,
                      shadows: [
                        Shadow(
                          color: Colors.black.withValues(alpha: 0.4),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                  )
                      .animate()
                      .slideY(
                        begin: 0.4,
                        end: 0,
                        delay: 400.ms,
                        duration: 600.ms,
                        curve: Curves.easeOut,
                      )
                      .fadeIn(delay: 400.ms, duration: 600.ms),

                  SizedBox(height: 10.h),

                  // Decorative divider
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _DividerDot(),
                      SizedBox(width: 6.w),
                      Container(
                        width: 60.w,
                        height: 1,
                        color: AppColors.primaryLighter.withValues(alpha: 0.5),
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        '✦',
                        style: TextStyle(
                          fontSize: 10.sp,
                          color: AppColors.primaryLighter.withValues(alpha: 0.7),
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Container(
                        width: 60.w,
                        height: 1,
                        color: AppColors.primaryLighter.withValues(alpha: 0.5),
                      ),
                      SizedBox(width: 6.w),
                      _DividerDot(),
                    ],
                  )
                      .animate()
                      .scaleX(
                        begin: 0,
                        end: 1,
                        delay: 700.ms,
                        duration: 500.ms,
                        curve: Curves.easeOut,
                      )
                      .fadeIn(delay: 700.ms, duration: 400.ms),

                  SizedBox(height: 10.h),

                  // Tagline
                  Text(
                    'Your Health, Our Priority',
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: Colors.white.withValues(alpha: 0.6),
                      letterSpacing: 1.2,
                      fontStyle: FontStyle.italic,
                    ),
                  )
                      .animate()
                      .fadeIn(delay: 900.ms, duration: 700.ms)
                      .slideY(
                        begin: 0.3,
                        end: 0,
                        delay: 900.ms,
                        duration: 500.ms,
                      ),
                ],
              ),
            ),

            // Bottom loading indicator
            Positioned(
              bottom: 60.h,
              left: 0,
              right: 0,
              child: Column(
                children: [
                  _AnimatedLoadingDots()
                      .animate()
                      .fadeIn(delay: 1200.ms, duration: 400.ms),
                  SizedBox(height: 12.h),
                  Text(
                    'v${Constants.appVersion}',
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: Colors.white.withValues(alpha: 0.3),
                      letterSpacing: 1,
                    ),
                  )
                      .animate()
                      .fadeIn(delay: 1400.ms, duration: 400.ms),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GlowCircle extends StatelessWidget {
  final double size;
  final double opacity;

  const _GlowCircle({required this.size, required this.opacity});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: AppColors.primaryLighter.withValues(alpha: opacity),
          width: 1.5,
        ),
      ),
    );
  }
}

class _DividerDot extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 4.r,
      height: 4.r,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.primaryLighter.withValues(alpha: 0.6),
      ),
    );
  }
}

class _AnimatedLoadingDots extends StatefulWidget {
  @override
  State<_AnimatedLoadingDots> createState() => _AnimatedLoadingDotsState();
}

class _AnimatedLoadingDotsState extends State<_AnimatedLoadingDots>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(3, (i) {
        return AnimatedBuilder(
          animation: _controller,
          builder: (_, __) {
            final phase = (_controller.value - i * 0.2).clamp(0.0, 1.0);
            final bounce = math.sin(phase * math.pi).clamp(0.0, 1.0);
            return Container(
              margin: EdgeInsets.symmetric(horizontal: 4.w),
              child: Transform.translate(
                offset: Offset(0, -6 * bounce),
                child: Container(
                  width: 6.r,
                  height: 6.r,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primaryLighter.withValues(
                      alpha: 0.4 + 0.6 * bounce,
                    ),
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
