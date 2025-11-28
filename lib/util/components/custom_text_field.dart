import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:movies_app/config/constants.dart';

class CustomTextField extends StatelessWidget {
  CustomTextField({
    required this.controller,
    this.action,
    required this.icon,
    required this.hint,
    this.width,
    this.secure,
  });
  TextEditingController controller = TextEditingController();
  String hint;
  Icon icon;
  Widget? action;
  double? width;
  bool? secure = false;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
      width: width ?? screenWidth,
      decoration: BoxDecoration(
        color: kDarkGreyColor,
        borderRadius: BorderRadius.circular(15),
      ),
      child: TextField(
        controller: controller,
        style: TextStyle(
          color: kWhiteColor,
        ),
        obscureText: secure??false,
        decoration: InputDecoration(
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 10,vertical: 20),
          hintText: hint,
          prefixIcon: icon,
          suffixIcon: action,
          hintStyle: TextStyle(color: kWhiteColor),
        ),
      ),
    );
  }
}
