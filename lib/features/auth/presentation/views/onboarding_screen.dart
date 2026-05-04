import 'package:flutter/material.dart';

class OnboardingPage {
  final String title;
  final String description;
  final Widget illustration;

  const OnboardingPage({
    required this.title,
    required this.description,
    required this.illustration,
  });
}

class OnboardingBackground extends StatelessWidget {
  final double pageProgress;

  const OnboardingBackground({
    super.key,
    required this.pageProgress,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF4A9FFF),
            Color(0xFF6BB6FF),
          ],
        ),
      ),
      child: RepaintBoundary(
        child: CustomPaint(
          painter: OnboardingBackgroundPainter(pageProgress: pageProgress),
          size: Size.infinite,
        ),
      ),
    );
  }
}

class OnboardingBackgroundPainter extends CustomPainter {
  final double pageProgress;

  const OnboardingBackgroundPainter({required this.pageProgress});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final path = Path();

    // Calculate interpolated curve points based on pageProgress
    final curveData = _calculateCurvePoints(size, pageProgress);

    path.moveTo(0, curveData.startY);
    path.quadraticBezierTo(
      curveData.controlX,
      curveData.controlY,
      size.width,
      curveData.endY,
    );

    // Complete the path to fill bottom area
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    canvas.drawPath(path, paint);
  }

  CurveData _calculateCurvePoints(Size size, double progress) {
    // Define key points for each page based on Figma design analysis
    final page1 = CurveKeyPoints(
      startY:
          size.height * 0.55, // Start from middle position (lower than before)
      controlX: size.width * 0.8, // Control point for rising curve
      controlY: size.height * 0.35, // Control point creates upward curve
      endY: size.height * 0.3, // End high on the right
    );

    final page2 = CurveKeyPoints(
      startY: size.height * 0.3, // Start exactly where page 1 ended
      controlX: size.width * 0.7, // Control point for gentle curve
      controlY:
          size.height * 0.07, // Control point slightly higher for gentle rise
      endY:
          size.height * 0.08, // End slightly lower (gentle curve, not straight)
    );

    final page3 = CurveKeyPoints(
      startY: size.height * 0.08, // Start exactly where page 2 ended
      controlX: size.width * 0.3, // Control point for descending curve
      controlY: size.height * 0.1, // Control point creates downward curve
      endY: size.height * 0.3, // End back at original starting position
    );

    // Interpolate between key points based on progress
    if (progress <= 1.0) {
      // Between page 1 and page 2
      return _interpolateCurvePoints(page1, page2, progress);
    } else {
      // Between page 2 and page 3
      return _interpolateCurvePoints(page2, page3, progress - 1.0);
    }
  }

  CurveData _interpolateCurvePoints(
      CurveKeyPoints from, CurveKeyPoints to, double t) {
    // Smooth interpolation with easing
    final easedT = Curves.easeInOut.transform(t.clamp(0.0, 1.0));

    return CurveData(
      startY: _lerp(from.startY, to.startY, easedT),
      controlX: _lerp(from.controlX, to.controlX, easedT),
      controlY: _lerp(from.controlY, to.controlY, easedT),
      endY: _lerp(from.endY, to.endY, easedT),
    );
  }

  double _lerp(double a, double b, double t) {
    return a + (b - a) * t;
  }

  @override
  bool shouldRepaint(OnboardingBackgroundPainter oldDelegate) {
    return oldDelegate.pageProgress != pageProgress;
  }
}

class CurveKeyPoints {
  final double startY;
  final double controlX;
  final double controlY;
  final double endY;

  CurveKeyPoints({
    required this.startY,
    required this.controlX,
    required this.controlY,
    required this.endY,
  });
}

class CurveData {
  final double startY;
  final double controlX;
  final double controlY;
  final double endY;

  CurveData({
    required this.startY,
    required this.controlX,
    required this.controlY,
    required this.endY,
  });
}

class PageIndicator extends StatelessWidget {
  final int currentPage;
  final int totalPages;

  const PageIndicator({
    super.key,
    required this.currentPage,
    required this.totalPages,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(totalPages, (index) {
        final isActive = index == currentPage;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: isActive ? 24 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: isActive ? const Color(0xFF4A9FFF) : const Color(0xFFE0E0E0),
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }
}

class ContinueButton extends StatelessWidget {
  final VoidCallback onPressed;

  const ContinueButton({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 56,
      margin: const EdgeInsets.symmetric(horizontal: 24),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF4A9FFF),
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: const Text(
          'Продолжить',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class OnboardingIllustration extends StatelessWidget {
  final String assetPath;

  const OnboardingIllustration({
    super.key,
    required this.assetPath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      height: 280,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Image.asset(
        assetPath,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          // Fallback if image doesn't load
          return Container(
            width: 280,
            height: 280,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.9),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: const Color(0xFF4A9FFF).withOpacity(0.3),
                width: 2,
              ),
            ),
            child: const Center(
              child: Icon(
                Icons.image,
                size: 80,
                color: Color(0xFF4A9FFF),
              ),
            ),
          );
        },
      ),
    );
  }
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with TickerProviderStateMixin {
  late PageController _pageController;
  late AnimationController _curveAnimationController;
  final ValueNotifier<int> _currentPageNotifier = ValueNotifier<int>(0);
  final ValueNotifier<double> _pageProgressNotifier =
      ValueNotifier<double>(0.0);

  final List<OnboardingPage> _pages = const [
    OnboardingPage(
      title: 'Одно приложение — бесконечные возможности',
      description:
          'Откройте для себя мощную экосистему, упрощающую повседневные задачи. От благотворительности до доставки — всё в одном месте',
      illustration: OnboardingIllustration(
          assetPath: 'assets/images/img_onboarding_first_illustration.png'),
    ),
    OnboardingPage(
      title: 'Умные решения для передвижений, платежей и помощи',
      description:
          'Заказывайте такси, переводите деньги, поддерживайте добрые дела и многое другое. Удобство и забота — всегда под рукой',
      illustration: OnboardingIllustration(
          assetPath: 'assets/images/img_onboarding_second_illustration.png'),
    ),
    OnboardingPage(
      title: 'Умные решения для передвижений, платежей и помощи',
      description:
          'Заказывайте такси, переводите деньги, поддерживайте добрые дела и многое другое. Удобство и забота — всегда под рукой',
      illustration: OnboardingIllustration(
          assetPath: 'assets/images/img_onboarding_third_illustration.png'),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _curveAnimationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    _curveAnimationController.dispose();
    _currentPageNotifier.dispose();
    _pageProgressNotifier.dispose();
    super.dispose();
  }

  void _onPageChanged(int page) {
    _currentPageNotifier.value = page;

    // Animate curve transition
    final targetProgress = page.toDouble();
    final animation = Tween<double>(
      begin: _pageProgressNotifier.value,
      end: targetProgress,
    ).animate(CurvedAnimation(
      parent: _curveAnimationController,
      curve: Curves.easeInOut,
    ));

    animation.addListener(() {
      _pageProgressNotifier.value = animation.value;
    });

    _curveAnimationController.forward(from: 0.0);
  }

  void _onContinuePressed() {
    if (_currentPageNotifier.value < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      // Navigate to next screen or complete onboarding
      Navigator.of(context).pushReplacementNamed('/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          ValueListenableBuilder<double>(
            valueListenable: _pageProgressNotifier,
            builder: (context, pageProgress, child) {
              return OnboardingBackground(pageProgress: pageProgress);
            },
          ),
          SafeArea(
            child: ValueListenableBuilder<int>(
              valueListenable: _currentPageNotifier,
              builder: (context, currentPage, child) {
                return Column(
                  children: [
                    Expanded(
                      child: PageView.builder(
                        controller: _pageController,
                        onPageChanged: _onPageChanged,
                        itemCount: _pages.length,
                        itemBuilder: (context, index) {
                          final page = _pages[index];
                          return Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 20,
                            ),
                            child: Column(
                              children: [
                                const SizedBox(height: 100),
                                // Illustration area
                                SizedBox(
                                  height: 300,
                                  child: page.illustration,
                                ),
                                const SizedBox(height: 20),
                                // Title
                                Text(
                                  page.title,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF2D3748),
                                    height: 1.3,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                // Description
                                Text(
                                  page.description,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.grey.shade600,
                                    height: 1.5,
                                  ),
                                ),
                                const SizedBox(height: 20),
                                PageIndicator(
                                  currentPage: currentPage,
                                  totalPages: _pages.length,
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    // Page indicators

                    const SizedBox(height: 20),
                    // Continue button (only show on last page)
                    if (currentPage == _pages.length - 1)
                      ContinueButton(onPressed: _onContinuePressed)
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
