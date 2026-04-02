import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:messageme_app/core/constant/image.dart';
import 'package:messageme_app/core/shared/my_button.dart';
import 'package:messageme_app/core/shared/my_text_field.dart';
import 'package:messageme_app/core/shared/widgets/my_appbar.dart';
import 'package:messageme_app/features/auth/controllers/register_controller.dart';
import 'package:messageme_app/features/auth/view/signin_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final MyAppBar _myAppBar = MyAppBar();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
          _myAppBar.textAndStyleAppBar(text: "Register") as PreferredSizeWidget,
      backgroundColor: Colors.white,
      body: GetBuilder<RigesterController>(
        init: RigesterController(),
        builder: (controller) {
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: 50),
                  SizedBox(height: 180, child: Image.asset(MyAppImage.loge)),
                  SizedBox(height: 50),
                  MyTextField(
                    controller: controller.nameController,
                    errorText: controller.nameError,
                    hint: "Enter Your Name",
                    keyBoardType: TextInputType.name,
                    textInputAction: TextInputAction.next,
                  ),
                  SizedBox(height: 20),
                  MyTextField(
                    controller: controller.emailController,
                    errorText: controller.emailError,
                    hint: "Enter Your Email",
                    keyBoardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                  ),
                  SizedBox(height: 20),
                  MyTextField(
                    controller: controller.passwordController,
                    errorText: controller.passwordError,
                    hint: "Enter Your Password",
                    keyBoardType: TextInputType.visiblePassword,
                    textInputAction: TextInputAction.done,

                    isPassword: true,
                  ),
                  SizedBox(height: 20),
                  MyButton(
                    color: Colors.yellow[900]!,
                    title: "Register",
                    onPressed: () {
                      controller.createAccount(
                        name: controller.nameController.text,
                        email: controller.emailController.text,
                        password: controller.passwordController.text,
                      );
                    },
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Already have an account?"),
                      TextButton(
                        onPressed: () {
                          Get.off(() => const SigninScreen());
                          setState(() {});
                        },
                        child: Text(
                          "Sign In",
                          style: TextStyle(color: Colors.yellow[800]),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  // Row(
                  //   mainAxisAlignment: MiddlewareRunner(CircleAvatar),
                  //   crossAxisAlignment: CrossAxisAlignment.center,
                  //   children: [
                  //     Text("Entaer Yoiur Name"),

                  //   ],
                  // )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
