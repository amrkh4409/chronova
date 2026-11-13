import 'package:chronova/features/on_boarding/presentation/components/animated_onboarding.dart';
import 'package:chronova/features/on_boarding/presentation/cubits/on_boarding_cubit.dart';
import 'package:chronova/features/on_boarding/presentation/screens/on_boarding_extra_time.dart';
import 'package:chronova/features/on_boarding/presentation/screens/on_boarding_get_started.dart';
import 'package:chronova/features/on_boarding/presentation/screens/on_boarding_holiday.dart';
import 'package:chronova/features/on_boarding/presentation/screens/on_boarding_time.dart';
import 'package:chronova/features/on_boarding/presentation/screens/on_boarding_welcome.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OnBoardingScreens extends StatefulWidget {

  const OnBoardingScreens({super.key,});

  @override
  State<OnBoardingScreens> createState() => _OnBoardingScreensState();
}

class _OnBoardingScreensState extends State<OnBoardingScreens>
    with SingleTickerProviderStateMixin {
  final PageController _pageController = PageController();
  late AnimationController _animationController;
  int currentIndex = 0;



  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    // أول ما تفتح الصفحة، الأنيميشن يشتغل
    _animationController.forward();
  }

  Future<void> _goToNextPage() async {
    // عكس الأنيميشن (خروج)
    await _animationController.reverse();

    // الانتقال للصفحة التالية
    if (currentIndex < 4) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 1),
        curve: Curves.linear,
      );
      setState(() => currentIndex++);
    }

    // بعد الانتقال، شغّل أنيميشن الدخول للصفحة الجديدة
    await _animationController.forward();
  }

  Future<void> _goToPreviousPage() async {
    // عكس الأنيميشن (خروج)
    await _animationController.reverse();

    // الانتقال للصفحة التالية
    if (currentIndex < 4) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 1),
        curve: Curves.linear,
      );
      setState(() => currentIndex--);
    }

    // بعد الانتقال، شغّل أنيميشن الدخول للصفحة الجديدة
    await _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      OnBoardingWelcomeScreen(onNext: _goToNextPage,),
      OnBoardingTimeScreen(
        onNext: _goToNextPage,
        onPrevious: _goToPreviousPage,
      ),
      OnBoardingHolidayScreen(
        onNext: _goToNextPage,
        onPrevious: _goToPreviousPage,
      ),
      OnBoardingExtraTimeScreen(
        onNext: _goToNextPage,
        onPrevious: _goToPreviousPage,
      ),
      OnBoardingGetStartedScreen(),
    ];

    return BlocProvider(
      create: (context) => OnBoardingCubit(),
      child: Scaffold(
        body: PageView.builder(
          allowImplicitScrolling: true,
          controller: _pageController,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: pages.length,
          itemBuilder: (context, index) {
            return AnimatedOnboarding(
              controller: _animationController,
              child: pages[index],
            );
          },
        ),
      ),
    );
  }
}
