import 'package:flutter/material.dart';

class MyTextField extends StatefulWidget {
  const MyTextField({
    super.key,
    required this.hint,
    this.isPassword = false,
    required this.keyBoardType,
    required this.textInputAction,
    this.errorText, required this.controller,
  });
  final String hint;
  final bool isPassword;
  final TextInputType keyBoardType;
  final TextInputAction textInputAction;
  final String? errorText;
  final TextEditingController controller;

  @override
  State<MyTextField> createState() => _MyTextFieldState();
}

class _MyTextFieldState extends State<MyTextField> {
  // final String userEmail;
  bool isShow = false;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      forceErrorText: widget.errorText,
      keyboardType: widget.keyBoardType,
      textInputAction: widget.textInputAction,
      obscureText: widget.isPassword ? !isShow : false,
      decoration: InputDecoration(
        suffixIcon: widget.isPassword
            ? IconButton(
                onPressed: () {
                  isShow = !isShow;
                  setState(() {});
                },
                icon: Icon(isShow ? Icons.visibility : Icons.visibility_off),
              )
            : null,
        hintText: widget.hint,
        contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 30),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.orange, width: 1),
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.blue, width: 2),
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
      ),
    );
  }
}
