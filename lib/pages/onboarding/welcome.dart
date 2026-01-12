import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ulearning_app/pages/onboarding/notifier/welcome_notifier.dart';
import 'package:ulearning_app/pages/onboarding/widgets.dart';

// final indexProvider = StateProvider<int>((ref) =>0);

// ignore: must_be_immutable
class Welcome extends ConsumerWidget {
  Welcome({super.key});

  final PageController _controller = PageController();

  // int dotsIndex = 0;

  @override
  Widget build(BuildContext context, WidgetRef ref){

    final index = ref.watch(indexDotProvider);


    return Container(
      color: Colors.white,
      child: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.white,
          body: Container(
            margin: EdgeInsets.only(top: 30.h),

            child: Stack(
              alignment: Alignment.topCenter,
              children: [
                //showing our 3 welcome pages
                PageView(
                  onPageChanged: (value) {
                    ref.read(indexDotProvider.notifier).changeIndex(value);
                  },
                  controller: _controller,
                  scrollDirection: Axis.horizontal,
                  children: [
                    appOnBoardingPage(
                      controller: _controller,
                      context: context,
                      imagePath: 'assets/images/reading.png',
                      title: 'First Learning',
                      subtitle:
                          'Forget about a for of paper all knowledge in one learning app',
                      index: 1,
                    ),
                    appOnBoardingPage(
                      controller: _controller,
                      context: context,
                      imagePath: 'assets/images/man.png',
                      title: 'Connect With Everyone',
                      subtitle:
                          'Always connect with everyone in one learning app with a chat feature',
                      index: 2,
                    ),
                    appOnBoardingPage(
                      context: context,
                      controller: _controller,
                      imagePath: 'assets/images/boy.png',
                      title: 'Always Facinated Learning',
                      subtitle:
                          'Anywhere , anytime. The time of your choice. So study whereever you want.',
                      index: 3,
                    ),
                  ],
                ),

                //for showing dots
                Positioned(
                  bottom: 50,
                  child: DotsIndicator(
                    dotsCount: 3,
                    mainAxisAlignment: MainAxisAlignment.center,
                    position: index.toDouble(),
                    decorator: DotsDecorator(
                      size: const Size.square(9.0),
                      activeSize: const Size(18.0, 9.0),
                      activeShape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5.w)),
                      activeColor: Colors.blue,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
