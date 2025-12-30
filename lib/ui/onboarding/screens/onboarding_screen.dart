import 'dart:ui';
import 'package:car_app/core/resources/AssetsManager.dart';
import 'package:car_app/core/resources/ColorManager.dart';
import 'package:car_app/core/resources/RoutesManager.dart';
import 'package:car_app/models/onboarding_model.dart';
import 'package:car_app/ui/onboarding/widgets/onboardingButtom.dart';
import 'package:car_app/ui/onboarding/widgets/onboarding_Dots.dart';
import 'package:car_app/ui/onboarding/widgets/onboarding_item.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int currentPageIndex = 0;
  final PageController pageController = PageController();
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
          child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            AssetsManager.background,
            fit: BoxFit.cover,
          ),
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
              child: Container(
                color: Colors.transparent,
              ),
            ),
          ),
          Positioned.fill(
              child: Container(
            decoration: BoxDecoration(
                gradient: LinearGradient(
                    colors: [
                      // ColorManager.black,
                      ColorManager.black.withOpacity(0.9),
                      ColorManager.black.withOpacity(0.25),
                      ColorManager.black.withOpacity(0),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: const [0, 0.7, 1])),
          )),
          Column(
            children: [
              Text(
                "cars club",
                style: GoogleFonts.koulen(
                    fontWeight: FontWeight.w400,
                    fontSize: 48,
                    color: ColorManager.white),
              ),
              const SizedBox(
                height: 20,
              ),
              OnboardingDots(
                  count: OnboardingModel.onboardingPages.length,
                  currentPageIndex: currentPageIndex.toDouble()),
              const Spacer(),
              SizedBox(
                height: height * 0.18,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.04),
                  child: PageView.builder(
                    controller: pageController,
                    onPageChanged: (index) {
                      currentPageIndex = index;
                      setState(() {});
                    },
                    itemCount: OnboardingModel.onboardingPages.length,
                    itemBuilder: (context, index) {
                      return OnboardingItem(
                        model: OnboardingModel.onboardingPages[index],
                      );
                    },
                  ),
                ),
              ),
              SizedBox(
                height: height * 0.03,
              ),
              currentPageIndex == 0
                  ? OnboasrdingButtom(
                      title: "continue",
                      onPressed: () {
                        pageController.nextPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut);
                      })
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        OnboasrdingButtom(
                            title: "Back",
                            onPressed: () {
                              pageController.previousPage(
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.easeInOut);
                            }),
                        OnboasrdingButtom(
                            title: currentPageIndex < 2 ? "continue" : "Finish",
                            onPressed: () {
                              if (currentPageIndex <
                                  OnboardingModel.onboardingPages.length - 1) {
                                pageController.nextPage(
                                    duration: const Duration(milliseconds: 300),
                                    curve: Curves.easeInOut);
                              } else {
                                Navigator.pushReplacementNamed(
                                    context, RoutesManager.login);
                              }
                            }),
                      ],
                    ),
              const Spacer(),
            ],
          ),
        ],
      )),
    );
  }
}
