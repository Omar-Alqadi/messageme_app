import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:messageme_app/core/errors/exception.dart';
import 'package:messageme_app/core/shared/loading_dialog.dart';
import 'package:messageme_app/data/services/auth_api_services.dart';
import 'package:messageme_app/features/auth/controllers/email_verification_screen.dart';
import 'package:messageme_app/features/home/views/home_screen.dart';
// import 'package:messageme_app/features/auth/views/email_verification_screen.dart'; 

class SignInController extends GetxController {
  final AuthApiServices _authApiServices = AuthApiServices();

  String? emailError;
  String? passwordError;
  late TextEditingController emailController;
  late TextEditingController passwordController;

  @override
  void onInit() {
    super.onInit();
    emailController = TextEditingController();
    passwordController = TextEditingController();
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  Future<void> signIn({required String email, required String password}) async {
    emailError = null;
    passwordError = null;
    update();

    if (email.isEmpty) emailError = "هذا الحقل مطلوب";
    if (password.isEmpty) passwordError = "هذا الحقل مطلوب";

    if (emailError != null || passwordError != null) {
      update();
      return;
    }

    try {
      showLoading();
      final response = await _authApiServices.signIn(
        email: email,
        password: password,
      );

      if (response == true) {
        // التحقق هل البريد مفعل أم لا
        bool verified = await _authApiServices.isEmailVerified();

        if (verified) {
          Get.offAll(() => const HomeScreen());
        } else {
          if (Get.isDialogOpen!) Get.back(); // إغلاق الـ Loading
          
          // الانتقال لصفحة التفعيل
          Get.to(() => const EmailVerificationScreen()); 
          
          // ملاحظة: يفضل عمل signOut هنا إذا كنت لا تريد بقاء الجلسة مفتوحة
          await _authApiServices.signOut();
        }
        // ----------------------------
      }
    } on InvalidCredentialsException {
      if (Get.isDialogOpen!) Get.back();
      emailError = "البريد الإلكتروني أو كلمة المرور غير صحيحة";
      update();
    } on NetworkException {
      if (Get.isDialogOpen!) Get.back();
      Get.snackbar("خطأ", "خطأ في الاتصال يرجى التحقق من الإنترنت");
    } catch (e) {
      if (Get.isDialogOpen!) Get.back();
      // print("Error Details: ${e.toString()}");
      emailError = "حدث خطأ غير متوقع، حاول لاحقاً";
      update();
    }
  }

  // دالة إعادة إرسال الرابط (تستدعى من صفحة التفعيل)
  Future<void> resendVerificationEmail() async {
    try {
      await _authApiServices.sendEmailVerification();
      Get.snackbar("نجاح", "تم إعادة إرسال رابط التحقق إلى بريدك");
    } catch (e) {
      Get.snackbar("خطأ", "فشل إرسال الرابط، حاول لاحقاً");
    }
  }
}