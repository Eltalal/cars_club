// ignore_for_file: file_names, prefer_const_constructors

import 'dart:ui';
import 'package:car_app/core/resources/AssetsManager.dart';
import 'package:car_app/core/resources/ColorManager.dart';
import 'package:car_app/core/resources/RoutesManager.dart';
import 'package:car_app/ui/navigation/widgets/nav_CustomButtom.dart';
import 'package:flutter/material.dart';

class NavScreen extends StatelessWidget {
  const NavScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    List<NavCustomButtom> buttoms = [
      NavCustomButtom(
        image: AssetsManager.buy,
        title: "Buy",
        onTap: () {
          Navigator.pushNamed(context, RoutesManager.buy);
        },
      ),
      NavCustomButtom(
        image: AssetsManager.rent,
        title: "rent",
        onTap: () {
          Navigator.pushNamed(context, RoutesManager.partScreen);
        },
      ),
      NavCustomButtom(
        image: AssetsManager.towing,
        title: "Towing services",
        imageColor: ColorManager.black,
      ),
      NavCustomButtom(image: AssetsManager.repair, title: "repair"),
      NavCustomButtom(
        image: AssetsManager.parts,
        title: "parts shop",
        imageColor: ColorManager.black,
      ),
      NavCustomButtom(image: AssetsManager.model3d, title: "3d models"),
      NavCustomButtom(
        image: AssetsManager.help,
        title: "chat help",
        imageColor: ColorManager.black,
      ),
      NavCustomButtom(
        image: AssetsManager.control,
        title: "car controls",
        imageColor: ColorManager.black,
      ),
    ];
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.5),
                image: DecorationImage(
                    image: AssetImage(AssetsManager.background),
                    fit: BoxFit.cover)),
          ),
          Positioned.fill(
              child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 3, sigmaY: 2.5),
            child: Container(
              width: double.infinity,
              height: double.infinity,
              color: Colors.black.withOpacity(0),
            ),
          )),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: SizedBox(
                      height: 10,
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: SizedBox(
                      height: height * 0.23,
                      child: Center(
                        child: Image.asset(
                          AssetsManager.finalLogo,
                          fit: BoxFit.cover,
                          // height: height * 0.2,
                          width: width * 0.6,
                          color: ColorManager.black,
                        ),
                      ),
                    ),
                  ),
                  SliverGrid(
                      delegate: SliverChildBuilderDelegate(
                          childCount: buttoms.length,
                          (context, index) => buttoms[index]),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisExtent: 200,
                          crossAxisSpacing: 20,
                          mainAxisSpacing: 20))
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
