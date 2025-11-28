import 'package:flutter/material.dart';
import 'package:movies_app/config/constants.dart';
import 'package:movies_app/modules/auth/logic/register_logic.dart';
import '../../../util/components/custom_button.dart';
import '../../../util/components/custom_text_field.dart';

class RegisterScreen extends StatelessWidget {
  RegisterLogic registerLogic = RegisterLogic();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: AppBar(
        backgroundColor: kBackgroundColor,
        title: Text(
          "Register",
          style: TextStyle(fontSize: 16, color: kPrimaryColor),
        ),
        centerTitle: true,
        leading: BackButton(color: kPrimaryColor),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 55,
                  backgroundImage: AssetImage(
                    "assets/images/circle_avatar1.png",
                  ),
                ),
              ],
            ),
            SizedBox(height: 40),
            CustomTextField(
              width: screenWidth / 1.2,
              controller: registerLogic.name,
              icon: Icon(Icons.email, color: kWhiteColor),
              hint: "Name",
            ),
            SizedBox(height: 20),
            CustomTextField(
              width: screenWidth / 1.2,
              controller: registerLogic.email,
              icon: Icon(Icons.email, color: kWhiteColor),
              hint: "Email",
            ),
            SizedBox(height: 20),
            CustomTextField(
              width: screenWidth / 1.2,
              controller: registerLogic.password,
              icon: Icon(Icons.email, color: kWhiteColor),
              hint: "Password",
              secure: true,
            ),
            SizedBox(height: 20),
            CustomTextField(
              width: screenWidth / 1.2,
              controller: registerLogic.confirmPassword,
              icon: Icon(Icons.email, color: kWhiteColor),
              hint: "Confirm Password",
              secure: true,
            ),
            SizedBox(height: 20),
            CustomTextField(
              width: screenWidth / 1.2,
              controller: registerLogic.phone,
              icon: Icon(Icons.email, color: kWhiteColor),
              hint: "Phone Number",
            ),
            SizedBox(height: 20),
            CustomButton(
              text: "Create New Account",
              onTap: () {
                registerLogic.register(context);
              },
              width: screenWidth / 1.2,
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Already Have Account ? ",
                  style: TextStyle(color: kWhiteColor),
                ),
                SizedBox(width: 5),
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => RegisterScreen()),
                    );
                  },
                  child: Text(
                    "Sign In",
                    style: TextStyle(
                      color: kPrimaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
