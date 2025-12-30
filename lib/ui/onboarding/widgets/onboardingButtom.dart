// ignore_for_file: file_names

import 'package:car_app/core/resources/ColorManager.dart';
import 'package:flutter/material.dart';

class OnboasrdingButtom extends StatelessWidget {
  final String title;
  final Function onPressed ;
  const OnboasrdingButtom({super.key, required this.title, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        style: ElevatedButton.styleFrom(
            backgroundColor: ColorManager.black,
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 40),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(50),
                side: const BorderSide(color: ColorManager.white))),
        onPressed: () => onPressed(),
        child: Text(
          title,
          style: const TextStyle(
              fontWeight: FontWeight.w400,
              fontSize: 20,
              color: ColorManager.white),
        ));
  }
}
