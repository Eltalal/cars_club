// ignore_for_file: file_names

import 'package:car_app/core/resources/ColorManager.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NavCustomButtom extends StatelessWidget {
  final String image;
  final String title;
  final Function()? onTap;
  final Color? imageColor;
  const NavCustomButtom(
      {super.key,
      required this.image,
      required this.title,
      this.onTap,
      this.imageColor});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          width: 120,
          height: 120,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Stack(
              children: [
                Positioned.fill(
                  child: imageColor != null
                      ? ColorFiltered(
                          colorFilter:
                              const ColorFilter.mode(Colors.black, BlendMode.overlay),
                          child: Image.asset(
                            image,
                            fit: BoxFit.cover,
                          ),
                        )
                      : Image.asset(
                          image,
                          fit: BoxFit.cover,
                        ),
                ),
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          Colors.black.withOpacity(0.6),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 1,
                  left: 8,
                  top: 8,
                  right: 8,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      const Row(),
                      Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 5),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              color: Colors.black.withOpacity(0.7)),
                          child: Text(
                            title,
                            style: GoogleFonts.koulen(
                                color: ColorManager.white,
                                fontSize: 20,
                                fontWeight: FontWeight.w400,
                                shadows: [
                                  Shadow(color: Colors.black.withOpacity(0.7))
                                ]),
                            textAlign: TextAlign.center,
                          ))
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
