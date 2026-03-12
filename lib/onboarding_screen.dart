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

  // keep track of last page
  bool isLastPage = false;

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
            onPageChanged: (index) {
              setState(() {
                isLastPage = (index == 3);
              });
            },
            children: [IntroPage1(), IntroPage2(), IntroPage3(), IntroPage4()],
          ),

          Container(
            alignment: Alignment(0, 0.7), // between 1 and -1
            child: Row(
              // wrapping in row to allow for skip and next slide
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                // skip
                GestureDetector(
                  onTap: () {
                    _controller.jumpToPage(3);
                  },
                  child: Text('Skip'),
                ),

                // dotted indicators
                SmoothPageIndicator(
                  controller: _controller,
                  effect: SwapEffect(spacing: 10),
                  count: 4,
                ),

                // next
                isLastPage
                    ? GestureDetector(
                        onTap: () {
                          _controller.nextPage(
                            duration: Duration(milliseconds: 500),
                            curve: Curves.bounceInOut,
                          );
                        },
                        child: Text('Next'),
                      )
                    : GestureDetector(
                        onTap: () {
                          _controller.nextPage(
                            duration: Duration(milliseconds: 500),
                            curve: Curves.bounceIn,
                          );
                        },
                        child: Text('Done'),
                      ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
