// ignore_for_file: file_names

import 'package:car_app/core/resources/ColorManager.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomButtom extends StatelessWidget {
  final String title;
  final Function onPressed;
  const CustomButtom({super.key, required this.title, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        style: ElevatedButton.styleFrom(
            backgroundColor: ColorManager.black,
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 80),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
                side: const BorderSide(color: ColorManager.white))),
        onPressed: () => onPressed(),
        child: Text(
          title,
          style: GoogleFonts.koulen(
              fontWeight: FontWeight.w400,
              fontSize: 20,
              color: ColorManager.white),
        ));
  }
}
