import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:movies_app/config/constants.dart';
import 'package:movies_app/modules/landing/view/steps_screen.dart';
import 'package:movies_app/util/components/custom_button.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});
  @override
  Widget build(BuildContext context) {
    Hive.box('app').put("opened", true);
    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: Container(
        padding: EdgeInsets.all(16),
        width: screenWidth,
        height: screenHeight,
        decoration: BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.fill,
            image: AssetImage("assets/images/on_boarding_bg.png"),
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                "Find Your Next Favorite Movie Here",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 36, color: kWhiteColor),
              ),
              Text(
                "Get access to a huge library of movies to suit all tastes. You will surely like it.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  color: kWhiteColor.withValues(alpha: 0.6),
                ),
              ),
              SizedBox(height: 30),
              CustomButton(
                text: "Explore Now",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => StepsScreen()),
                  );
                },
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
