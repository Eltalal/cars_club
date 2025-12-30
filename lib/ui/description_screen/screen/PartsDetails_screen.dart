import 'dart:ui';

import 'package:car_app/core/components/image_page_view.dart';
import 'package:car_app/core/components/info_box.dart';
import 'package:car_app/core/components/specs_box.dart';
import 'package:car_app/core/resources/AssetsManager.dart';
import 'package:car_app/models/Part_Model.dart';
import 'package:flutter/material.dart';

class PartsDetailsScreen extends StatelessWidget {
  final PartModel part;

  const PartsDetailsScreen({required this.part});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(Icons.arrow_back)),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ImagePageView(images: part.images),
                        const SizedBox(height: 20),
                        const SizedBox(height: 4),
                        Text("\$${part.price}",
                            style: const TextStyle(
                                color: Colors.white70, fontSize: 18)),
                        const SizedBox(height: 20),
                        SpecsBox(
                          fuel: part.fuelType,
                        ),
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            Expanded(
                              child: InfoBox(
                                title: "FEATURES",
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: part.features
                                      .map((f) => Text("• $f",
                                          style: const TextStyle(
                                              color: Colors.white70)))
                                      .toList(),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: InfoBox(
                                title: "DESCRIPTION",
                                child: Text(
                                  part.description,
                                  style: const TextStyle(color: Colors.white70),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 30),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Center(
                            child: Text(
                              "CONTACT SELLER",
                              style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
