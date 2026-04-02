import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/state_manager.dart';
import 'package:messageme_app/data/services/auth_api_services.dart';
import 'package:messageme_app/features/home/views/home_screen.dart';
import 'package:messageme_app/features/home/views/welcome_screen.dart';

class SplashController extends GetxController {
  final AuthApiServices _authApiServices = AuthApiServices();

  //Function for Splash Controller
  Future<void> getUserInfo() async {
    final response = await _authApiServices.getUserInfo();
    await Future.delayed(Duration(seconds: 2));
    if (response) {
      Get.offAll(() => HomeScreen());
    } else {
      Get.offAll(() => WelcomeScreen());
    }
  }

  @override
  void onInit() {
    super.onInit();
    getUserInfo();
  }
}
