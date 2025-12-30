// ignore_for_file: file_names

import 'package:car_app/core/resources/AppConstants.dart';
import 'package:car_app/core/resources/AppStyle.dart';
import 'package:car_app/core/resources/AssetsManager.dart';
import 'package:car_app/core/resources/RoutesManager.dart';
import 'package:car_app/core/resources/customFiled.dart';
import 'package:car_app/ui/login/widgets/customButtom.dart';
import 'package:flutter/material.dart';

class CreateAccount extends StatefulWidget {
  const CreateAccount({super.key});

  @override
  State<CreateAccount> createState() => _CreateAccountState();
}

class _CreateAccountState extends State<CreateAccount> {
  GlobalKey<FormState> loginKey = GlobalKey<FormState>();
  late TextEditingController emailController;
  late TextEditingController passwordController;
  late TextEditingController rePasswordController;
  late TextEditingController nameController;
  @override
  void initState() {
    super.initState();
    nameController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    rePasswordController = TextEditingController();
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    rePasswordController.dispose();
    nameController.dispose();
    super.dispose();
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
                  horizontal: width * 0.11, vertical: height * 0.08),
              child: Form(
                key: loginKey,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      CustomFiled(
                          hint: "name",
                          validation: (value) => validateName(value),
                          controller: nameController,
                          icon: const Icon(Icons.person)),
                      const SizedBox(
                        height: 20,
                      ),
                      CustomFiled(
                          hint: "E-mail",
                          validation: (value) => validateEmail(value),
                          controller: emailController,
                          icon: const Icon(Icons.email_outlined)),
                      const SizedBox(
                        height: 20,
                      ),
                      CustomFiled(
                          hint: "Password",
                          ispass: true,
                          validation: validatePasswordStrong,
                          controller: passwordController,
                          icon: const Icon(Icons.lock)),
                      const SizedBox(
                        height: 20,
                      ),
                      CustomFiled(
                          hint: "RePassword",
                          ispass: true,
                          validation: (value) =>
                              validateRePassword(value, passwordController),
                          controller: rePasswordController,
                          icon: const Icon(Icons.lock)),
                      const SizedBox(
                        height: 20,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton(
                              onPressed: () {
                                Navigator.pushNamed(
                                    context, RoutesManager.login);
                              },
                              child: Text(
                                "i have account",
                                style: AppStyle.signText,
                              )),
                        ],
                      ),
                      const SizedBox(
                        height: 35,
                      ),
                      CustomButtom(
                        onPressed: () {
                          if (loginKey.currentState!.validate()) {
                            Navigator.pushReplacementNamed(
                                context, RoutesManager.login);
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text(
                                        "Please fix the errors in the form")));
                          }
                        },
                        title: "sign up",
                      ),
                    ],
                  ),
                ),
              ),
            )
          ],
        )));
  }
}
