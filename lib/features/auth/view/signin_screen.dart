import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:messageme_app/core/constant/image.dart';
import 'package:messageme_app/core/shared/my_button.dart';
import 'package:messageme_app/core/shared/my_text_field.dart';
import 'package:messageme_app/core/shared/widgets/my_appbar.dart';
import 'package:messageme_app/features/auth/controllers/sign_in_controller.dart';
import 'package:messageme_app/features/auth/view/register_screen.dart';

class SigninScreen extends StatefulWidget {
  const SigninScreen({super.key});

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
  final MyAppBar _myAppBar = MyAppBar();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
          _myAppBar.textAndStyleAppBar(text: "Sign In") as PreferredSizeWidget,
      backgroundColor: Colors.white,
      body: GetBuilder<SignInController>(
        init: SignInController(),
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
                    color: Colors.yellow[800]!,
                    title: "Sign In",
                    onPressed: () {
                      // print(controller.emailController);
                      // print(controller.passwordController);
                      controller.signIn(
                        email: controller.emailController.text,
                        password: controller.passwordController.text,
                      );
                    },
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Don't have an account?"),
                      TextButton(
                        onPressed: () {
                          Get.off(() => const RegisterScreen());
                          setState(() {});
                        },
                        child: Text(
                          "Create one",
                          style: TextStyle(color: Colors.yellow[800]),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
