import 'dart:async';

import 'package:encore_medlabs/constants/colors.dart';
import 'package:encore_medlabs/constants/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_vector_icons/flutter_vector_icons.dart';

class _Slide {
  final String tag;
  final String title;
  final String subtitle;
  final String? asset;
  final IconData? icon;
  final List<_Feature> features;
  final List<Color> bgColors;
  final Color accentColor;
  final bool isSummary;

  const _Slide({
    required this.tag,
    required this.title,
    required this.subtitle,
    required this.features,
    required this.bgColors,
    required this.accentColor,
    this.asset,
    this.icon,
    this.isSummary = false,
  });
}

class _Feature {
  final IconData icon;
  final String label;

  const _Feature(this.icon, this.label);
}

class PresentationScreen extends StatefulWidget {
  const PresentationScreen({super.key});

  @override
  State<PresentationScreen> createState() => _PresentationScreenState();
}

class _PresentationScreenState extends State<PresentationScreen>
    with TickerProviderStateMixin {
  late final PageController _pageController;
  late AnimationController _progressController;
  Timer? _autoAdvance;
  int _currentIndex = 0;
  bool _isPlaying = true;
  static const Duration _slideDuration = Duration(seconds: 6);

  static const List<_Slide> _slides = [
    _Slide(
      tag: 'WELCOME',
      title: 'Encore Medlabs',
      subtitle:
          'Your trusted partner for lab tests, medicines and doctor consults — all from one place.',
      asset: 'assets/images/app_logo_only.png',
      features: [
        _Feature(Ionicons.flask, 'Lab Tests'),
        _Feature(Ionicons.medkit, 'Medicines'),
        _Feature(Ionicons.people, 'Doctors'),
      ],
      bgColors: [Color(0xFFFDF1DB), Color(0xFFECCB85)],
      accentColor: AppColors.primaryDark,
    ),
    _Slide(
      tag: 'LAB TESTS',
      title: 'Book Lab Tests in Seconds',
      subtitle:
          'Browse 100+ accurate diagnostic tests and book a home sample collection at your preferred time.',
      asset: 'assets/images/microscope.png',
      features: [
        _Feature(Ionicons.home, 'Home Sample Pick-up'),
        _Feature(Ionicons.timer, 'Fast Reports'),
        _Feature(Ionicons.pricetag, 'Affordable Rates'),
      ],
      bgColors: [Color(0xFFFFF5D8), Color(0xFFE6C682)],
      accentColor: Color(0xFF61321E),
    ),
    _Slide(
      tag: 'MEDICINES',
      title: 'Medicines at Your Doorstep',
      subtitle:
          'Order prescription medicines and daily essentials and get them delivered to your home.',
      asset: 'assets/images/medicine.png',
      features: [
        _Feature(Ionicons.cube, 'Doorstep Delivery'),
        _Feature(Ionicons.shield_checkmark, 'Genuine Products'),
        _Feature(Ionicons.cash, 'Best Prices'),
      ],
      bgColors: [Color(0xFFF6E4C6), Color(0xFFD9A968)],
      accentColor: Color(0xFF4C2C17),
    ),
    _Slide(
      tag: 'TEST CATEGORIES',
      title: 'Explore By Category',
      subtitle:
          'Find the right test fast — organised by lab speciality so you never have to search through endless menus.',
      icon: Ionicons.grid,
      features: [
        _Feature(Ionicons.flask, 'Biochemistry'),
        _Feature(Ionicons.pulse, 'Hematology'),
        _Feature(Ionicons.bug, 'Microbiology'),
      ],
      bgColors: [Color(0xFFF4DCB1), Color(0xFFC79A57)],
      accentColor: Color(0xFF49200E),
    ),
    _Slide(
      tag: 'HEALTH CONCERNS',
      title: 'Tests By Health Concern',
      subtitle:
          'Worried about your heart, thyroid or anaemia? Jump straight to relevant test panels in one tap.',
      icon: Ionicons.heart,
      features: [
        _Feature(Ionicons.heart, 'Heart'),
        _Feature(Ionicons.medical, 'Thyroid'),
        _Feature(Ionicons.water, 'Anaemia'),
      ],
      bgColors: [Color(0xFFFADFCB), Color(0xFFB6754A)],
      accentColor: Color(0xFF61321E),
    ),
    _Slide(
      tag: 'DOCTORS',
      title: 'Trusted Doctors, A Tap Away',
      subtitle:
          'Meet our qualified panel of doctors and reach out instantly when you need professional guidance.',
      asset: 'assets/images/px.png',
      features: [
        _Feature(Ionicons.people, 'Expert Panel'),
        _Feature(Ionicons.logo_whatsapp, 'WhatsApp Support'),
        _Feature(Ionicons.call, 'Direct Call'),
      ],
      bgColors: [Color(0xFFF3DBB4), Color(0xFFB07D3F)],
      accentColor: Color(0xFF4C2C17),
    ),
    _Slide(
      tag: 'ORDERS',
      title: 'Cart, Checkout, Track',
      subtitle:
          'Smooth ordering and order history in your pocket — view what you booked and where it stands.',
      icon: Ionicons.cart,
      features: [
        _Feature(Ionicons.cart, 'Easy Cart'),
        _Feature(Ionicons.card, 'Quick Checkout'),
        _Feature(Ionicons.list, 'Order History'),
      ],
      bgColors: [Color(0xFFFAECC8), Color(0xFFA86E29)],
      accentColor: Color(0xFF49200E),
    ),
    _Slide(
      tag: 'AT A GLANCE',
      title: 'Encore Medlabs at a Glance',
      subtitle:
          'A quick summary of everything inside this app — your complete healthcare companion.',
      features: [],
      bgColors: [Color(0xFFFFF5DA), Color(0xFFE7C77F)],
      accentColor: AppColors.primaryDark,
      isSummary: true,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _progressController = AnimationController(
      vsync: this,
      duration: _slideDuration,
    )..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          _advance();
        }
      });
    _startSlide();
  }

  void _startSlide() {
    _progressController
      ..reset()
      ..forward();
  }

  void _advance() {
    if (_currentIndex < _slides.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOutCubic,
      );
    } else {
      // hold the last slide; allow user to replay
      _progressController.stop();
      setState(() => _isPlaying = false);
    }
  }

  void _goPrev() {
    if (_currentIndex == 0) return;
    _pageController.previousPage(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOutCubic,
    );
  }

  void _goNext() {
    if (_currentIndex == _slides.length - 1) {
      _replay();
      return;
    }
    _pageController.nextPage(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOutCubic,
    );
  }

  void _togglePlay() {
    setState(() {
      _isPlaying = !_isPlaying;
      if (_isPlaying) {
        _progressController.forward();
      } else {
        _progressController.stop();
      }
    });
  }

  void _replay() {
    _pageController.animateToPage(
      0,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOutCubic,
    );
    setState(() => _isPlaying = true);
  }

  @override
  void dispose() {
    _autoAdvance?.cancel();
    _progressController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final slide = _slides[_currentIndex];
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Slide content
          GestureDetector(
            onTapDown: (details) {
              final width = MediaQuery.of(context).size.width;
              if (details.globalPosition.dx < width / 3) {
                _goPrev();
              } else if (details.globalPosition.dx > 2 * width / 3) {
                _goNext();
              } else {
                _togglePlay();
              }
            },
            onLongPressStart: (_) {
              setState(() => _isPlaying = false);
              _progressController.stop();
            },
            onLongPressEnd: (_) {
              setState(() => _isPlaying = true);
              _progressController.forward();
            },
            child: PageView.builder(
              controller: _pageController,
              itemCount: _slides.length,
              onPageChanged: (i) {
                setState(() {
                  _currentIndex = i;
                  _isPlaying = true;
                });
                _startSlide();
              },
              itemBuilder: (context, index) {
                final slide = _slides[index];
                return slide.isSummary
                    ? _BentoSummaryView(slide: slide)
                    : _SlideView(slide: slide);
              },
            ),
          ),

          // Top: progress bars + tag + close
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: 14.w, vertical: 10.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: List.generate(_slides.length, (i) {
                        return Expanded(
                          child: Container(
                            margin: EdgeInsets.symmetric(horizontal: 2.w),
                            height: 3,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.25),
                              borderRadius: BorderRadius.circular(2),
                            ),
                            child: AnimatedBuilder(
                              animation: _progressController,
                              builder: (_, __) {
                                double progress;
                                if (i < _currentIndex) {
                                  progress = 1.0;
                                } else if (i == _currentIndex) {
                                  progress = _progressController.value;
                                } else {
                                  progress = 0.0;
                                }
                                return FractionallySizedBox(
                                  alignment: Alignment.centerLeft,
                                  widthFactor: progress.clamp(0.0, 1.0),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(2),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        );
                      }),
                    ),
                    SizedBox(height: 14.h),
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 12.w, vertical: 6.h),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.18),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.35),
                              width: 0.6,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 6,
                                height: 6,
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              SizedBox(width: 6.w),
                              Text(
                                slide.tag,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Spacer(),
                        _CircleIconButton(
                          icon: _isPlaying ? Ionicons.pause : Ionicons.play,
                          onTap: _togglePlay,
                        ),
                        SizedBox(width: 8.w),
                        _CircleIconButton(
                          icon: Ionicons.close,
                          onTap: () => Navigator.of(context).pop(),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Bottom controls
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              top: false,
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: 20.w, vertical: 18.h),
                child: Row(
                  children: [
                    _PillButton(
                      label: 'Previous',
                      icon: Ionicons.arrow_back,
                      enabled: _currentIndex > 0,
                      onTap: _goPrev,
                    ),
                    const Spacer(),
                    Text(
                      '${_currentIndex + 1} / ${_slides.length}',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.85),
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const Spacer(),
                    _PillButton(
                      label: _currentIndex == _slides.length - 1
                          ? 'Replay'
                          : 'Next',
                      icon: _currentIndex == _slides.length - 1
                          ? Ionicons.refresh
                          : Ionicons.arrow_forward,
                      enabled: true,
                      onTap: _goNext,
                      reverseIcon: true,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SlideView extends StatelessWidget {
  final _Slide slide;
  const _SlideView({required this.slide});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: slide.bgColors,
        ),
      ),
      child: Stack(
        children: [
          // Decorative background circles
          Positioned(
            top: -120.r,
            right: -80.r,
            child: _DecorRing(
              size: 320.r,
              color: slide.accentColor.withOpacity(0.08),
            ),
          ),
          Positioned(
            bottom: -100.r,
            left: -80.r,
            child: _DecorRing(
              size: 260.r,
              color: slide.accentColor.withOpacity(0.06),
            ),
          ),
          Positioned(
            top: 200.h,
            left: -40.r,
            child: _DecorDot(
              size: 14.r,
              color: slide.accentColor.withOpacity(0.25),
            ),
          ),
          Positioned(
            top: 280.h,
            right: 30.r,
            child: _DecorDot(
              size: 8.r,
              color: slide.accentColor.withOpacity(0.3),
            ),
          ),
          Positioned(
            bottom: 240.h,
            right: 50.r,
            child: _DecorDot(
              size: 10.r,
              color: slide.accentColor.withOpacity(0.2),
            ),
          ),

          // Content
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 90.h),
                  // Visual
                  Expanded(
                    flex: 5,
                    child: Center(
                      child: _SlideVisual(slide: slide),
                    ),
                  ),
                  // Title
                  Animate(
                    key: ValueKey('${slide.tag}-title'),
                    effects: [
                      FadeEffect(duration: 600.ms),
                      SlideEffect(
                        begin: const Offset(0, 0.2),
                        end: Offset.zero,
                        duration: 700.ms,
                        curve: Curves.easeOutCubic,
                      ),
                    ],
                    child: Text(
                      slide.title,
                      style: TextStyle(
                        fontSize: 28.sp,
                        fontWeight: FontWeight.w800,
                        color: slide.accentColor,
                        height: 1.15,
                        letterSpacing: -0.3,
                      ),
                    ),
                  ),
                  SizedBox(height: 12.h),
                  Animate(
                    key: ValueKey('${slide.tag}-sub'),
                    effects: [
                      FadeEffect(duration: 700.ms, delay: 150.ms),
                      SlideEffect(
                        begin: const Offset(0, 0.2),
                        end: Offset.zero,
                        duration: 700.ms,
                        delay: 150.ms,
                        curve: Curves.easeOutCubic,
                      ),
                    ],
                    child: Text(
                      slide.subtitle,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: slide.accentColor.withOpacity(0.85),
                        height: 1.45,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  SizedBox(height: 22.h),
                  // Feature chips
                  Animate(
                    key: ValueKey('${slide.tag}-chips'),
                    effects: [
                      FadeEffect(duration: 700.ms, delay: 300.ms),
                      SlideEffect(
                        begin: const Offset(0, 0.25),
                        end: Offset.zero,
                        duration: 700.ms,
                        delay: 300.ms,
                        curve: Curves.easeOutCubic,
                      ),
                    ],
                    child: Wrap(
                      spacing: 8.w,
                      runSpacing: 8.h,
                      children: slide.features
                          .map((f) => _FeatureChip(
                                icon: f.icon,
                                label: f.label,
                                color: slide.accentColor,
                              ))
                          .toList(),
                    ),
                  ),
                  SizedBox(height: 100.h),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SlideVisual extends StatelessWidget {
  final _Slide slide;
  const _SlideVisual({required this.slide});

  @override
  Widget build(BuildContext context) {
    final size = 220.r;
    return Animate(
      key: ValueKey('${slide.tag}-visual'),
      effects: [
        FadeEffect(duration: 700.ms),
        ScaleEffect(
          begin: const Offset(0.7, 0.7),
          end: const Offset(1.0, 1.0),
          duration: 800.ms,
          curve: Curves.easeOutBack,
        ),
      ],
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [
              Colors.white.withOpacity(0.7),
              Colors.white.withOpacity(0.15),
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: slide.accentColor.withOpacity(0.15),
              blurRadius: 40,
              spreadRadius: 4,
              offset: const Offset(0, 12),
            ),
          ],
          border: Border.all(
            color: Colors.white.withOpacity(0.7),
            width: 1.2,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(28.r),
          child: slide.asset != null
              ? Image.asset(slide.asset!, fit: BoxFit.contain)
              : Icon(
                  slide.icon ?? Ionicons.ribbon,
                  size: size * 0.45,
                  color: slide.accentColor,
                ),
        ),
      )
          .animate(onPlay: (c) => c.repeat(reverse: true))
          .moveY(
            begin: -6,
            end: 6,
            duration: 2400.ms,
            curve: Curves.easeInOut,
          ),
    );
  }
}

class _FeatureChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _FeatureChip({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.55),
        borderRadius: BorderRadius.circular(40),
        border: Border.all(
          color: color.withOpacity(0.18),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.08),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 26.r,
            height: 26.r,
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 14.sp),
          ),
          SizedBox(width: 8.w),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 12.sp,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }
}

class _DecorRing extends StatelessWidget {
  final double size;
  final Color color;

  const _DecorRing({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: color, width: 1.5),
      ),
    );
  }
}

class _DecorDot extends StatelessWidget {
  final double size;
  final Color color;

  const _DecorDot({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _CircleIconButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36.r,
        height: 36.r,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.18),
          shape: BoxShape.circle,
          border: Border.all(
            color: Colors.white.withOpacity(0.35),
            width: 0.6,
          ),
        ),
        child: Icon(icon, color: Colors.white, size: 16.sp),
      ),
    );
  }
}

class _PillButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool enabled;
  final VoidCallback onTap;
  final bool reverseIcon;

  const _PillButton({
    required this.label,
    required this.icon,
    required this.enabled,
    required this.onTap,
    this.reverseIcon = false,
  });

  @override
  Widget build(BuildContext context) {
    final opacity = enabled ? 1.0 : 0.35;
    final iconWidget = Icon(icon, color: Colors.white, size: 14.sp);
    final textWidget = Text(
      label,
      style: TextStyle(
        color: Colors.white,
        fontSize: 12.sp,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.6,
      ),
    );
    return Opacity(
      opacity: opacity,
      child: GestureDetector(
        onTap: enabled ? onTap : null,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 9.h),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.15),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: Colors.white.withOpacity(0.3),
              width: 0.6,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: reverseIcon
                ? [textWidget, SizedBox(width: 6.w), iconWidget]
                : [iconWidget, SizedBox(width: 6.w), textWidget],
          ),
        ),
      ),
    );
  }
}

class _BentoSummaryView extends StatelessWidget {
  final _Slide slide;
  const _BentoSummaryView({required this.slide});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: slide.bgColors,
        ),
      ),
      child: Stack(
        children: [
          // Decorative background
          Positioned(
            top: -140.r,
            right: -100.r,
            child: _DecorRing(
              size: 360.r,
              color: slide.accentColor.withOpacity(0.07),
            ),
          ),
          Positioned(
            bottom: -120.r,
            left: -100.r,
            child: _DecorRing(
              size: 280.r,
              color: slide.accentColor.withOpacity(0.05),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 18.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 80.h),
                  // Header
                  Animate(
                    effects: [
                      FadeEffect(duration: 600.ms),
                      SlideEffect(
                        begin: const Offset(0, 0.2),
                        end: Offset.zero,
                        duration: 700.ms,
                        curve: Curves.easeOutCubic,
                      ),
                    ],
                    child: Text(
                      slide.title,
                      style: TextStyle(
                        fontSize: 22.sp,
                        fontWeight: FontWeight.w800,
                        color: slide.accentColor,
                        height: 1.15,
                        letterSpacing: -0.4,
                      ),
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Animate(
                    effects: [
                      FadeEffect(duration: 700.ms, delay: 100.ms),
                    ],
                    child: Text(
                      slide.subtitle,
                      style: TextStyle(
                        fontSize: 11.5.sp,
                        color: slide.accentColor.withOpacity(0.75),
                        height: 1.4,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  SizedBox(height: 14.h),
                  // Bento grid
                  Expanded(
                    child: Animate(
                      effects: [
                        FadeEffect(duration: 700.ms, delay: 200.ms),
                        SlideEffect(
                          begin: const Offset(0, 0.15),
                          end: Offset.zero,
                          duration: 700.ms,
                          delay: 200.ms,
                          curve: Curves.easeOutCubic,
                        ),
                      ],
                      child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            // Hero tile (full width, horizontal layout)
                            _HeroBentoTile(
                              title: 'Encore Medlabs',
                              subtitle: 'One app, full healthcare',
                              bgColor: const Color(0xFF4C2C17),
                              accentColor: const Color(0xFFDEC886),
                            ),
                            SizedBox(height: 10.h),
                            // Row: Lab Tests (tall) + (Doctors / Medicines stacked)
                            IntrinsicHeight(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Expanded(
                                    flex: 5,
                                    child: _BentoTile(
                                      title: 'Lab Tests',
                                      subtitle:
                                          '100+ accurate tests with home sample collection',
                                      icon: Ionicons.flask,
                                      bgColor: const Color(0xFF61321E),
                                      textColor: Colors.white,
                                      accentColor: const Color(0xFFDEC886),
                                      height: 200.h,
                                    ),
                                  ),
                                  SizedBox(width: 10.w),
                                  Expanded(
                                    flex: 5,
                                    child: Column(
                                      children: [
                                        _BentoTile(
                                          title: 'Doctors',
                                          subtitle: 'Trusted panel',
                                          icon: Ionicons.people,
                                          bgColor: const Color(0xFFB07D3F),
                                          textColor: Colors.white,
                                          accentColor:
                                              Colors.white.withOpacity(0.4),
                                          height: 95.h,
                                        ),
                                        SizedBox(height: 10.h),
                                        _BentoTile(
                                          title: 'Medicines',
                                          subtitle: 'Doorstep delivery',
                                          icon: Ionicons.medkit,
                                          bgColor: const Color(0xFFF3DBA7),
                                          textColor:
                                              const Color(0xFF4C2C17),
                                          accentColor:
                                              const Color(0xFF61321E)
                                                  .withOpacity(0.2),
                                          height: 95.h,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 10.h),
                            // Row: Categories + Concerns
                            Row(
                              children: [
                                Expanded(
                                  flex: 6,
                                  child: _BentoTile(
                                    title: 'Categories',
                                    subtitle:
                                        'Biochem, Hematology, Thyroid & more',
                                    icon: Ionicons.grid,
                                    bgColor: const Color(0xFFFFE7B8),
                                    textColor: const Color(0xFF49200E),
                                    accentColor: const Color(0xFF61321E)
                                        .withOpacity(0.2),
                                    height: 110.h,
                                  ),
                                ),
                                SizedBox(width: 10.w),
                                Expanded(
                                  flex: 4,
                                  child: _BentoTile(
                                    title: 'Concerns',
                                    subtitle: 'Heart, Anaemia',
                                    icon: Ionicons.heart,
                                    bgColor: const Color(0xFF8B4A28),
                                    textColor: Colors.white,
                                    accentColor:
                                        Colors.white.withOpacity(0.4),
                                    height: 110.h,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 10.h),
                            // Row: Cart wide + Support small
                            Row(
                              children: [
                                Expanded(
                                  flex: 6,
                                  child: _BentoTile(
                                    title: 'Cart & Orders',
                                    subtitle:
                                        'Easy checkout & order history',
                                    icon: Ionicons.cart,
                                    bgColor: const Color(0xFFDEC886),
                                    textColor: const Color(0xFF49200E),
                                    accentColor: const Color(0xFF61321E)
                                        .withOpacity(0.25),
                                    height: 90.h,
                                  ),
                                ),
                                SizedBox(width: 10.w),
                                Expanded(
                                  flex: 4,
                                  child: _BentoTile(
                                    title: 'Support',
                                    subtitle: 'WhatsApp',
                                    icon: Ionicons.logo_whatsapp,
                                    bgColor: const Color(0xFF2A1208),
                                    textColor: Colors.white,
                                    accentColor:
                                        Colors.white.withOpacity(0.4),
                                    height: 90.h,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 10.h),
                            // Stats strip (single unified pill)
                            _StatsStrip(accentColor: slide.accentColor),
                            SizedBox(height: 14.h),
                            // Tagline
                            Center(
                              child: Text(
                                'Your Health, Our Priority.',
                                style: TextStyle(
                                  fontFamily: 'Pacifico',
                                  fontSize: 17.sp,
                                  color: slide.accentColor,
                                ),
                              ),
                            ),
                            SizedBox(height: 140.h),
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
    );
  }
}

class _BentoTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color bgColor;
  final Color textColor;
  final Color accentColor;
  final double height;

  const _BentoTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.bgColor,
    required this.textColor,
    required this.accentColor,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    final iconSize = 34.r;
    return Container(
      height: height,
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: bgColor.withOpacity(0.22),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          // Decorative accent circle
          Positioned(
            top: -26.r,
            right: -26.r,
            child: Container(
              width: 80.r,
              height: 80.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: accentColor.withOpacity(0.16),
              ),
            ),
          ),
          // Icon top right
          Positioned(
            top: 0,
            right: 0,
            child: Container(
              width: iconSize,
              height: iconSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: accentColor.withOpacity(0.25),
              ),
              child: Icon(
                icon,
                color: textColor,
                size: iconSize * 0.5,
              ),
            ),
          ),
          // Text content
          Align(
            alignment: Alignment.bottomLeft,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: textColor,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.2,
                    height: 1.1,
                  ),
                ),
                SizedBox(height: 3.h),
                Text(
                  subtitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: textColor.withOpacity(0.75),
                    fontSize: 10.5.sp,
                    fontWeight: FontWeight.w500,
                    height: 1.25,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroBentoTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final Color bgColor;
  final Color accentColor;

  const _HeroBentoTile({
    required this.title,
    required this.subtitle,
    required this.bgColor,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 108.h,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(22.r),
        boxShadow: [
          BoxShadow(
            color: bgColor.withOpacity(0.28),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(18.w, 14.h, 14.w, 14.h),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // Decorative accent ring
            Positioned(
              top: -30.r,
              right: 60.r,
              child: Container(
                width: 140.r,
                height: 140.r,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: accentColor.withOpacity(0.18),
                    width: 1.5,
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: -40.r,
              left: -10.r,
              child: Container(
                width: 90.r,
                height: 90.r,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: accentColor.withOpacity(0.08),
                ),
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 8.w, vertical: 3.h),
                        decoration: BoxDecoration(
                          color: accentColor.withOpacity(0.18),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'SUMMARY',
                          style: TextStyle(
                            color: accentColor,
                            fontSize: 8.5.sp,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.4,
                          ),
                        ),
                      ),
                      SizedBox(height: 6.h),
                      Text(
                        title,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 19.sp,
                          fontWeight: FontWeight.w800,
                          height: 1.1,
                          letterSpacing: -0.3,
                        ),
                      ),
                      SizedBox(height: 3.h),
                      Text(
                        subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.75),
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 8.w),
                Container(
                  width: 78.r,
                  height: 78.r,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: accentColor.withOpacity(0.18),
                    border: Border.all(
                      color: accentColor.withOpacity(0.35),
                      width: 1,
                    ),
                  ),
                  padding: EdgeInsets.all(10.r),
                  child: Image.asset(
                    'assets/images/app_logo_only.png',
                    fit: BoxFit.contain,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatsStrip extends StatelessWidget {
  final Color accentColor;
  const _StatsStrip({required this.accentColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 14.h),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.45),
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(
          color: accentColor.withOpacity(0.14),
          width: 1,
        ),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Expanded(
              child: _StatBlock(
                value: '100+',
                label: 'Tests',
                accentColor: accentColor,
              ),
            ),
            _StatDivider(color: accentColor.withOpacity(0.18)),
            Expanded(
              child: _StatBlock(
                value: 'v${Constants.appVersion}',
                label: 'App',
                accentColor: accentColor,
              ),
            ),
            _StatDivider(color: accentColor.withOpacity(0.18)),
            Expanded(
              child: _StatBlock(
                value: '24×7',
                label: 'Support',
                accentColor: accentColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatBlock extends StatelessWidget {
  final String value;
  final String label;
  final Color accentColor;

  const _StatBlock({
    required this.value,
    required this.label,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          value,
          style: TextStyle(
            color: accentColor,
            fontSize: 16.sp,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.3,
            height: 1.1,
          ),
        ),
        SizedBox(height: 2.h),
        Text(
          label.toUpperCase(),
          style: TextStyle(
            color: accentColor.withOpacity(0.6),
            fontSize: 9.sp,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
          ),
        ),
      ],
    );
  }
}

class _StatDivider extends StatelessWidget {
  final Color color;
  const _StatDivider({required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      margin: EdgeInsets.symmetric(vertical: 4.h),
      color: color,
    );
  }
}

