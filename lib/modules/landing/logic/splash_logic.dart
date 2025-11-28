import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:movies_app/modules/auth/view/login_screen.dart';
import 'package:movies_app/modules/landing/view/onboarding_screen.dart';

class SplashLogic {
  late BuildContext context;
  init() {
    Future.delayed(Duration(seconds: 3), () {
      if(Hive.box("app").get("opened") == true){
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => LoginScreen()),
        );
      } else {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => OnboardingScreen()),
        );
      }
    });
  }
}
