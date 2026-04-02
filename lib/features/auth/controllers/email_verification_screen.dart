import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:messageme_app/features/auth/controllers/sign_in_controller.dart';
import 'package:messageme_app/features/auth/view/signin_screen.dart';

class EmailVerificationScreen extends StatelessWidget {
  const EmailVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<SignInController>();

    return Scaffold(
      appBar: AppBar(title: const Text("تفعيل الحساب")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.email_outlined, size: 100, color: Colors.blue),
            const SizedBox(height: 20),
            const Text(
              "يرجى تفعيل بريدك الإلكتروني للاستمرار",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              "لقد أرسلنا رابط تفعيل إلى بريدك. إذا لم تجده، اضغط على الزر أدناه.",
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () => controller.resendVerificationEmail(),
              child: const Text("إعادة إرسال الرابط"),
            ),
            TextButton(
              onPressed: () => Get.offAll(() => const SigninScreen()),
              child: const Text("العودة لتسجيل الدخول"),
            ),
          ],
        ),
      ),
    );
  }
}