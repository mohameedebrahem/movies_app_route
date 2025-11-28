import 'package:flutter/material.dart';
import 'package:movies_app/modules/profile/logic/profile_logic.dart';
import 'package:movies_app/util/components/custom_button.dart';
import 'package:movies_app/util/components/custom_text_field.dart';

import '../../../config/constants.dart';

class EditProfileScreen extends StatelessWidget {
  ProfileLogic logic = ProfileLogic();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: (){
                      Navigator.pop(context);
                    },
                      child: Icon(Icons.arrow_back_rounded, color: kPrimaryColor)),
                  Text(
                    "Pick Avatar",
                    style: TextStyle(color: kPrimaryColor, fontSize: 16,fontWeight: FontWeight.bold),
                  ),
                  SizedBox(width: 40),
                ],
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(height: 60,),
                      Image(
                        image: AssetImage("assets/images/circle_avatar1.png"),
                        width: 150,
                        height: 150,
                      ),
                      SizedBox(height: 35,),
                      CustomTextField(
                        width: screenWidth / 1.2,
                        controller: logic.name,
                        icon: Icon(Icons.email, color: kWhiteColor),
                        hint: "Name",
                      ),
                      SizedBox(height: 20),
                      CustomTextField(
                        width: screenWidth / 1.2,
                        controller: logic.email,
                        icon: Icon(Icons.email, color: kWhiteColor),
                        hint: "Email",
                      ),
                      SizedBox(height: 20),
                      CustomTextField(
                        width: screenWidth / 1.2,
                        controller: logic.password,
                        icon: Icon(Icons.email, color: kWhiteColor),
                        hint: "Password",
                        secure: true,
                      ),
                      SizedBox(height: 20),
                      CustomTextField(
                        width: screenWidth / 1.2,
                        controller: logic.confirmPassword,
                        icon: Icon(Icons.email, color: kWhiteColor),
                        hint: "Confirm Password",
                        secure: true,
                      ),
                      SizedBox(height: 20),
                      CustomTextField(
                        width: screenWidth / 1.2,
                        controller: logic.phone,
                        icon: Icon(Icons.phone, color: kWhiteColor),
                        hint: "Phone Number",
                      ),
                      SizedBox(height: 30,),
                      InkWell(
                        onTap: (){
                        },
                        child: Align(
                          alignment: Alignment.topLeft,
                          child: Text(
                            "Reset Password",
                            style: TextStyle(color: kWhiteColor, fontSize: 16),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 10),
              CustomButton(
                text: "Delete Account",
                onTap: () {
                  logic.delete(context);
                },
                color: kRedColor,
                textColor: kWhiteColor,
              ),
              SizedBox(height: 10),
              CustomButton(
                text: "Update Data",
                onTap: () {
                  logic.update(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
