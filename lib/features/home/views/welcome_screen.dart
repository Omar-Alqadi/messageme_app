import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:messageme_app/core/constant/image.dart';
import 'package:messageme_app/core/shared/my_button.dart';
import 'package:messageme_app/features/auth/view/register_screen.dart';
import 'package:messageme_app/features/auth/view/signin_screen.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Column(
              children: [
                SizedBox(height: 180, child: Image.asset(MyAppImage.loge)),
                Text(
                  "MessageMe",
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.w900,
                    color: Color(0xff2e386b),
                  ),
                ),
              ],
            ),
            SizedBox(height: 30),
            MyButton(
              title: "Sgin In",
              color: Colors.yellow[900]!,
              onPressed: () {
                Get.to(() => SigninScreen());
              },
            ),
            MyButton(
              title: "Register",
              color: Colors.blue[800]!,
              onPressed: () {
                Get.to(() => RegisterScreen());
              },
            ),
          ],
        ),
      ),
    );
  }
}
