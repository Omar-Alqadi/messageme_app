import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:messageme_app/core/errors/exception.dart';
import 'package:messageme_app/core/shared/loading_dialog.dart';
import 'package:messageme_app/data/services/auth_api_services.dart';
import 'package:messageme_app/features/auth/controllers/email_verification_screen.dart';

class RigesterController extends GetxController {
  final AuthApiServices _authApiServices = AuthApiServices();

  String? nameError;
  String? emailError;
  String? passwordError;
  late TextEditingController emailController;
  late TextEditingController passwordController;
  late TextEditingController nameController;

  @override
  void onInit() {
    super.onInit();
    nameController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  Future<void> createAccount({
    required String name,
    required String email,
    required String password,
  }) async {
    nameError = null;
    emailError = null;
    passwordError = null;
    update();

    if (name.isEmpty) nameError = "هذا الحقل مطلوب";
    if (email.isEmpty) emailError = "هذا الحقل مطلوب";
    if (password.isEmpty) passwordError = "هذا الحقل مطلوب";

    if (nameError != null || emailError != null || passwordError != null) {
      update();
      return;
    }

    try {
      showLoading();
      final response = await _authApiServices.createAccount(
        name: name,
        email: email,
        password: password,
      );

      if (response) {
        // إرسال بريد التحقق فوراً بعد إنشاء الحساب

        await _authApiServices.sendEmailVerification();
        if (Get.isDialogOpen!) Get.back(); // إغلاق Loading dialog

        Get.to(() => const EmailVerificationScreen());

        await _authApiServices.signOut(); // تسجيل الخروج بعد إرسال رابط التحقق

        // Get.snackbar(
        //   "تفعيل الحساب",
        //   "تم إرسال رابط التحقق إلى بريدك الإلكتروني بنجاح.",
        //   snackPosition: SnackPosition.BOTTOM,
        //   backgroundColor: Colors.green.withValues(alpha: 0.5),
        //   colorText: Colors.white,
        //   duration: const Duration(seconds: 4),
        // );

        // العودة لصفحة تسجيل الدخول بدلاً من الدخول المباشر
        // Get.to(() => const SigninScreen());
      }
    } on EmailAlreadyInUseException {
      Get.back();
      emailError = "هذا البريد مستخدم بالفعل من قبل حساب آخر";
      update();
    } on WeakPasswordException {
      Get.back();
      passwordError = "كلمة المرور ضعيفة جداً";
      update();
    } on NetworkException {
      Get.back();
      Get.snackbar("خطأ", "خطأ في الاتصال يرجى التحقق من الإنترنت");
    } catch (e) {
      Get.back();
      // print("Error Details: ${e.toString()}");
      emailError = "حدث خطأ غير متوقع، حاول لاحقاً";
      update();
    }
  }
}
