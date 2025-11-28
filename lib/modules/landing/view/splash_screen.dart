import 'package:flutter/material.dart';
import 'package:movies_app/config/constants.dart';
import 'package:movies_app/modules/landing/logic/splash_logic.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  SplashLogic logic = SplashLogic();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    logic.init();
  }
  @override
  Widget build(BuildContext context) {
    logic.context = context;
    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: SizedBox(
        width: screenWidth,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(width: 5),
            Image.asset("assets/images/logo.png"),
            Column(
              children: [
                Image.asset("assets/images/route_logo.png"),
                Text(
                  "Supervised by Mohamed Nabil",
                  style: TextStyle(color: kWhiteColor, fontSize: 16),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

