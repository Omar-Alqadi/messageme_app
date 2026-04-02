import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoadingDialog extends StatelessWidget {
  const LoadingDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: Container(
        height: 100,
        width: 100,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          color: Color(0xffD3D3D3),
        ),
        child: Center(
          child: CircularProgressIndicator(color: Colors.yellow[800]),
        ),
      ),
    );
  }
}

void showLoading() {
  Get.dialog(const LoadingDialog(), barrierDismissible: false);
}
