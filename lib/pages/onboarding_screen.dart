import 'package:flutter/material.dart';
import 'screen_2.dart';
import 'screen_3.dart';
import 'screen_4.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();

  void _nextPage() {
    _pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeIn,
    );
  }

  void _skip() {
    _pageController.jumpToPage(2);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: PageView(
        controller: _pageController,
        physics: const BouncingScrollPhysics(),
        children: [
          Screen2(onContinue: _nextPage, onSkip: _skip),
          Screen3(onContinue: _nextPage, onSkip: _skip),
          Screen4(),
        ],
      ),
    );
  }
}
