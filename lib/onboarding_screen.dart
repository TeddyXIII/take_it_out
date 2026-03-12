import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:take_it_out/presentation/intro_screens/intro_page_1.dart';
import 'package:take_it_out/presentation/intro_screens/intro_page_2.dart';
import 'package:take_it_out/presentation/intro_screens/intro_page_3.dart';
import 'package:take_it_out/presentation/intro_screens/intro_page_4.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  // keep track of current page
  final PageController _controller = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // stacking with smooth page indicators
      body: Stack(
        children: [
          // page view
          PageView(
            // controller created here
            controller: _controller,
            children: [IntroPage1(), IntroPage2(), IntroPage3(), IntroPage4()],
          ),

          // dotted indicators
          Container(
            alignment: Alignment(0, 0.7), // between 1 and -1
            child: SmoothPageIndicator(
              controller: _controller,
              effect: SwapEffect(spacing: 10),
              count: 4,
            ),
          ),
        ],
      ),
    );
  }
}
