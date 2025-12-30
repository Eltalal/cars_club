// ignore_for_file: file_names

import 'dart:ui';
import 'package:car_app/core/Data/Part_car_list.dart';
import 'package:car_app/core/components/part_card.dart';
import 'package:car_app/core/resources/AssetsManager.dart';
import 'package:car_app/ui/description_screen/screen/PartsDetails_screen.dart';
import 'package:flutter/material.dart';

class PartScreen extends StatelessWidget {
  const PartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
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
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --------- Header ---------
                  Row(
                    children: [
                      Image.asset(
                        AssetsManager.finalLogo,
                        width: 48,
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        "CARS CLUB",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      )
                    ],
                  ),

                  const SizedBox(height: 20),

                  // --------- Search Field ---------
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xff1a1d22),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const TextField(
                      style: TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.search, color: Colors.white60),
                        hintText: "Search for a car...",
                        hintStyle: TextStyle(color: Colors.white38),
                        border: InputBorder.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // --------- Filters ---------
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      FilterChipWidget(label: "BRAND"),
                      FilterChipWidget(label: "CATEGORY"),
                      FilterChipWidget(label: "PRICE"),
                      // FilterChipWidget(label: "CONDITION"),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // --------- Cars Grid ---------
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: partsList.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 16,
                      crossAxisSpacing: 16,
                      childAspectRatio: 0.75,
                    ),
                    itemBuilder: (context, index) {
                      return PartCard(
                          part: partsList[index],
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(
                              builder: (context) {
                                return PartsDetailsScreen(
                                  part: partsList[index],
                                );
                              },
                            ));
                          });
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class FilterChipWidget extends StatelessWidget {
  final String label;
  const FilterChipWidget({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xff1a1d22),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: const TextStyle(color: Colors.white, fontSize: 14),
      ),
    );
  }
}
