import 'package:expense_tracker/features/auth/presentation/views/choose_language_screen.dart';
import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'dart:async';

import 'package:flutter_screenutil/flutter_screenutil.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _progressController;
  late AnimationController _colorController;
  late AnimationController _expandController;

  late Animation<Color?> _colorAnimation;
  late Animation<double> _expandAnimation;

  static const Color _grayColor = Color(0xFFD6D6D6);
  static const Color _blueColor = Color(0xFF4BA9EF);

  bool _showIndicator = false;
  bool _showExpandingCircle = false;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _startAnimationSequence();
  }

  void _initializeAnimations() {
    // Progress animation (1 second for medium speed)
    _progressController = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    );

    // Color transition (0.3 seconds)
    _colorController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _colorAnimation = ColorTween(
      begin: _grayColor,
      end: _blueColor,
    ).animate(CurvedAnimation(
      parent: _colorController,
      curve: Curves.easeInOut,
    ));

    // Expand animation (1 second)
    _expandController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _expandAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _expandController,
      curve: Curves.easeInOutCubic,
    ));
  }

  Future<void> _startAnimationSequence() async {
    // Phase 1: Show logo for 1.5 seconds
    await Future.delayed(const Duration(milliseconds: 1500));

    // Phase 2: Show loading indicator
    setState(() {
      _showIndicator = true;
    });

    // Start progress animation
    final progressCompleter = Completer<void>();
    _progressController.addStatusListener((status) {
      if (status == AnimationStatus.completed &&
          !progressCompleter.isCompleted) {
        progressCompleter.complete();
      }
    });
    _progressController.forward();

    // Phase 3: When progress completes, change to blue
    await progressCompleter.future;

    final colorCompleter = Completer<void>();
    _colorController.addStatusListener((status) {
      if (status == AnimationStatus.completed && !colorCompleter.isCompleted) {
        colorCompleter.complete();
      }
    });
    _colorController.forward();

    // Phase 4: When color transition completes, start expanding
    await colorCompleter.future;
    await Future.delayed(const Duration(milliseconds: 200));
    setState(() {
      _showExpandingCircle = true;
    });

    final expandCompleter = Completer<void>();
    _expandController.addStatusListener((status) {
      if (status == AnimationStatus.completed && !expandCompleter.isCompleted) {
        expandCompleter.complete();
      }
    });
    _expandController.forward();

    // Phase 5: Navigate after expand completes
    await expandCompleter.future;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => const ChooseLanguageScreen(),
      ),
    );
  }

  @override
  void dispose() {
    _progressController.dispose();
    _colorController.dispose();
    _expandController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final diagonal =
        math.sqrt(size.width * size.width + size.height * size.height);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Main content
          if (!_showExpandingCircle)
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Oddiy Logo (only show when indicator is NOT visible)
                  if (!_showIndicator)
                    Image.asset(
                      "assets/images/main-logo.png",
                      height: 120,
                      width: 120,
                    ),
                  // Loading Indicator (only show when _showIndicator is true)
                  if (_showIndicator) _buildLoadingIndicator(),
                ],
              ),
            ),

          // Expanding blue circle
          if (_showExpandingCircle)
            AnimatedBuilder(
              animation: _expandAnimation,
              builder: (context, child) {
                return Positioned.fill(
                  child: Container(
                    decoration: const BoxDecoration(
                      color: _blueColor,
                      shape: BoxShape.circle,
                    ),
                    transform: Matrix4.identity()
                      ..scale(_expandAnimation.value * diagonal / 60),
                    transformAlignment: Alignment.center,
                  ),
                );
              },
            ),
        ],
      ),
    );
  }

  Widget _buildLoadingIndicator() {
    return AnimatedBuilder(
      animation: _colorAnimation,
      builder: (context, child) {
        return SizedBox(
          width: 60,
          height: 60,
          child: CircularProgressIndicator(
            strokeWidth: 5.0.w,
            color: _colorAnimation.value ?? _grayColor,
            backgroundColor: _grayColor.withOpacity(0.2),
          ),
        );
      },
    );
  }
}
