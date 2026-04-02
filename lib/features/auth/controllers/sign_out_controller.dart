import 'package:get/get.dart';
import 'package:messageme_app/data/services/auth_api_services.dart';
import 'package:messageme_app/features/home/views/welcome_screen.dart';

class SignOutController extends GetxController {
  final AuthApiServices _authApiServices = AuthApiServices();

  Future<void> signOut() async {
    final response = await _authApiServices.signOut();
    if (response) {
      Get.offAll(() => WelcomeScreen());
    }
  }
}
