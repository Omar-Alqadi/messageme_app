import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:messageme_app/features/auth/view/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: "MessageMe App",
      home: SplashScreen(),
      // initialRoute: WelcoomScreen.screenRoute,

      // routes: {
      //   WelcoomScreen.screenRoute: (context) => WelcoomScreen(),
      //   SigninScreen.screenRoute: (context) => SigninScreen(),
      //   RegisterScreen.screenRoute: (context) => RegisterScreen(),
      //   ChatScreen.screenRoute: (context) => ChatScreen(),
      // },
    );
  }
}
