// ignore_for_file: file_names

import 'package:car_app/core/resources/ColorManager.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppStyle
{
  static TextStyle signText =GoogleFonts.koulen(
                              fontWeight: FontWeight.w400,
                              fontSize: 20,
                              color: ColorManager.white,
                              decoration: TextDecoration.underline,
                              decorationColor: ColorManager.white,
                              decorationStyle: TextDecorationStyle.solid,
                              decorationThickness: 5);
}