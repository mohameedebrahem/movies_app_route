import 'package:flutter/material.dart';
import 'package:movies_app/config/constants.dart';

class CustomButton extends StatelessWidget {
  CustomButton({
    required this.text,
    required this.onTap,
    this.textColor,
    this.color,
    this.width,
  });
  Color? color;
  Color? textColor;
  String text;
  double? width;
  Function onTap;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        onTap();
      },
      child: Container(
        width: width ?? screenWidth,
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color ?? kPrimaryColor,
          borderRadius: BorderRadius.circular(15),
        ),
        alignment: Alignment.center,
        child: Text(
          text,
          style: TextStyle(
            color: textColor ?? Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
