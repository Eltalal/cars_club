import 'package:car_app/core/resources/ColorManager.dart';
import 'package:car_app/models/onboarding_model.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OnboardingItem extends StatelessWidget {
  final OnboardingModel model;
  const OnboardingItem({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Column(
      children: [
        Text(
          model.title,
          style: GoogleFonts.koulen(
              fontWeight: FontWeight.w400,
              fontSize: width * 0.1,
              color: ColorManager.white),
          textAlign: TextAlign.center,
        ),
        const SizedBox(
          height: 22,
        ),
        Text(
          model.desctitle,
          style: GoogleFonts.koulen(
              fontWeight: FontWeight.w400,
              fontSize: width * 0.03,
              wordSpacing: 5,
              color: ColorManager.white),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
