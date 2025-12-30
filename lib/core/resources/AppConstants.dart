// ignore_for_file: file_names
import 'package:flutter/material.dart';

const String emailRegex =
    r"^[a-zA-Z0-9]+([._%+-]?[a-zA-Z0-9]+)*@[a-zA-Z0-9-]+(\.[a-zA-Z]{2,})+$";

String? validateEmail(String? value) {
  if (value == null || value.trim().isEmpty) return "email_empty" ;
  final email = value.trim();
  if (email.length < 5) return "email_short" ;
  if (email.length > 254) return "email_long" ;
  final regex = RegExp(emailRegex);
  if (!regex.hasMatch(email)) return "email_invalid" ;
  return null;
}

String? validatePasswordStrong(String? value) {
  if (value == null || value.trim().isEmpty) return " pass_empty" ;
  final pass = value.trim();
  if (pass.length < 8) return "pass_strong_min" ;
  if (!RegExp(r"[A-Z]").hasMatch(pass)) return " pass_strong_upper" ;
  if (!RegExp(r"[a-z]").hasMatch(pass)) return " pass_strong_lower" ;
  if (!RegExp(r"[0-9]").hasMatch(pass)) return " pass_strong_number" ;
  if (!RegExp(r"[!@#\$%\^&\*\.\,\-_]").hasMatch(pass)) {
    return " pass_strong_symbol" ;
  }
  return null;
}

String? validateName(String? value) {
  if (value == null || value.trim().isEmpty) {
    return "Name is Empty" ;
  }

  if (RegExp(r'[0-9]').hasMatch(value)) {
    return "NameNumbers" ;
  }

  if (!RegExp(r'^[a-zA-Z\u0621-\u064A ]+$').hasMatch(value)) {
    return "NameChars" ;
  }

  if (value.trim().length < 3) {
    return "NameShort";
  }

  return null;
}

String? validateRePassword(
    String? value, TextEditingController passwordController) {
  if (value == null || value.trim().isEmpty) {
    return "RePasswordEmpty";
  }

  if (value.trim() != passwordController.text.trim()) {
    return "RePasswordNotMatch";
  }

  return null;
}
