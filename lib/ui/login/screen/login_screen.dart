// ignore_for_file: prefer_const_constructors_in_immutables, prefer_const_constructors

import 'package:car_app/core/resources/AppConstants.dart';
import 'package:car_app/core/resources/AppStyle.dart';
import 'package:car_app/core/resources/AssetsManager.dart';
import 'package:car_app/core/resources/RoutesManager.dart';
import 'package:car_app/core/resources/customFiled.dart';
import 'package:car_app/ui/login/widgets/customButtom.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late TextEditingController emailController;

  late TextEditingController passwordController;

  @override
  void initState() {
    super.initState();
    emailController = TextEditingController();
    passwordController = TextEditingController();
  }

  @override
  void dispose() {
    super.dispose();
    emailController.dispose();
    passwordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: Colors.transparent,
        body: SafeArea(
            child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              AssetsManager.background,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: width * 0.08, vertical: height * 0.08),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    CustomFiled(
                        hint: "E-mail",
                        validation: (value) => validateEmail(value),
                        controller: emailController,
                        icon: const Icon(Icons.email_outlined)),
                    const SizedBox(
                      height: 35,
                    ),
                    CustomFiled(
                        hint: "Password",
                        ispass: true,
                        validation: (value) => validatePasswordStrong(value),
                        controller: passwordController,
                        icon: const Icon(Icons.lock)),
                    const SizedBox(
                      height: 16,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                            onPressed: () {
                              Navigator.pushNamed(
                                  context, RoutesManager.createAcc);
                            },
                            child: Text(
                              "Forgot Password?",
                              style: AppStyle.signText.copyWith(
                                fontSize: 16,
                              ),
                            )),
                      ],
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomButtom(
                      onPressed: () {},
                      title: "Login",
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Don’t Have Account ?"),
                        TextButton(
                            onPressed: () {
                              Navigator.pushNamed(
                                  context, RoutesManager.createAcc);
                            },
                            child: Text("Create New Account ?",
                                style: AppStyle.signText)),
                      ],
                    ),
                  ],
                ),
              ),
            )
          ],
        )));
  }
}
