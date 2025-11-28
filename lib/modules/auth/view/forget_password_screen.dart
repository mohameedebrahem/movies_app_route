import 'package:flutter/material.dart';
import 'package:movies_app/util/components/custom_button.dart';
import 'package:movies_app/util/components/custom_text_field.dart';

import '../../../config/constants.dart';

class ForgetPasswordScreen extends StatelessWidget {
  const ForgetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: AppBar(
        backgroundColor: kBackgroundColor,
        title: Text(
          "Forget Password",
          style: TextStyle(fontSize: 16, color: kPrimaryColor),
        ),
        centerTitle: true,
        leading: BackButton(color: kPrimaryColor),
      ),
      body: Column(
        children: [
          Align(
            alignment: Alignment.center,
            child: SizedBox(
              height: screenHeight / 3,
              child: Image.asset("assets/images/forgetPasswrod_logo.png"),
            ),
          ),
          SizedBox(height: 24),
          CustomTextField(
            width: screenWidth / 1.2,
            controller: TextEditingController(),
            icon: Icon(Icons.email, color: Colors.white),
            hint: "Email",
          ),
          SizedBox(height: 24),
          CustomButton(
            width: screenWidth / 1.2,
              text: "Verify Email", onTap: () {}),
        ],
      ),
    );
  }
}
