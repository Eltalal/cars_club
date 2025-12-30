// ignore_for_file: file_names, must_be_immutable
import 'package:car_app/core/resources/ColorManager.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomFiled extends StatefulWidget {
  final String hint;
  bool ispass;
  String? Function(String?) validation;
  TextEditingController controller;
  Icon icon;

  CustomFiled({
    super.key,
    required this.hint,
    this.ispass = false,
    required this.validation,
    required this.controller,
    required this.icon,
  });

  @override
  State<CustomFiled> createState() => _CustomFiledState();
}

class _CustomFiledState extends State<CustomFiled> {
  bool isObscured = false;
  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: ColorManager.white),
    );
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.25),
          spreadRadius: 0,
          blurRadius: 4,
          offset: const Offset(0, 4),
        )
      ]),
      child: TextFormField(
          validator: widget.validation,
          obscureText: widget.ispass ? isObscured : false,
          obscuringCharacter: "*",
          onTapOutside: (event) {
            FocusManager.instance.primaryFocus?.unfocus();
          },
          decoration: InputDecoration(
            labelText: widget.hint,
            labelStyle: GoogleFonts.koulen(
                fontWeight: FontWeight.w400,
                fontSize: 20,
                color: ColorManager.black),
            floatingLabelStyle: GoogleFonts.koulen(
              fontWeight: FontWeight.w400,
              fontSize: 30,
              color: ColorManager.black,
            ),
            filled: true,
            fillColor: ColorManager.white,
            prefixIconConstraints: const BoxConstraints(
              maxHeight: 60,
              maxWidth: 60,
            ),
            suffixIcon: widget.ispass
                ? IconButton(
                    onPressed: () {
                      setState(() {
                        isObscured = !isObscured;
                      });
                    },
                    icon: Icon(
                      isObscured ? Icons.visibility_off : Icons.visibility,
                      color: ColorManager.black,
                    ))
                : null,
            prefixIcon: Container(
              margin: const EdgeInsets.all(16),
              child: widget.icon,
            ),
            enabledBorder: border,
            focusedBorder: border,
            errorBorder: border,
            focusedErrorBorder: border,
          )),
    );
  }
}
