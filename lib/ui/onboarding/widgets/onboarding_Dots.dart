// ignore_for_file: must_be_immutable, file_names

import 'package:car_app/core/resources/ColorManager.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';

class OnboardingDots extends StatelessWidget {
  int count;
  double currentPageIndex;
  OnboardingDots(
      {super.key, required this.count, required this.currentPageIndex});

  @override
  Widget build(BuildContext context) {
    return DotsIndicator(
      dotsCount: count,
      position: currentPageIndex,
      decorator: const DotsDecorator(
        spacing: EdgeInsets.symmetric(horizontal: 40),
        size: Size.square(15),
        activeSize: Size.square(15),
        color: ColorManager.black,
        activeColor: ColorManager.white,
      ),
    );
  }
}
