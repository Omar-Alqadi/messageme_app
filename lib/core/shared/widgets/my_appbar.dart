import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:messageme_app/data/services/auth_api_services.dart';

class MyAppBar extends GetxController {
  final AuthApiServices _authApiServices = AuthApiServices();

  // The menuButton for Actions in AppBar
  Widget menuButton({
    required String textOfButton,
    required Widget targetScreen,
    required IconData icon,
  }) {
    return PopupMenuButton<String>(
      icon: const Icon(Icons.menu),
      onSelected: (value) {
        if (value == textOfButton) {
          _authApiServices.signOut();
          Get.offAll(() => targetScreen);
        }
      },
      itemBuilder: (BuildContext context) {
        return [
          PopupMenuItem<String>(
            value: textOfButton,
            child: Row(
              children: [
                Icon(icon, color: Colors.black),
                SizedBox(width: 10),
                Text(textOfButton),
              ],
            ),
          ),
        ];
      },
    );
  }

  //The Text and style for AppBar
  Widget textAndStyleAppBar({required String text}) {
    return AppBar(
      title: Text(
        text,
        style: TextStyle(
          fontSize: 25,
          fontWeight: FontWeight.bold,
          color: Colors.yellow[800],
        ),
      ),
      centerTitle: true,
      backgroundColor: Colors.white,
    );
  }
}
