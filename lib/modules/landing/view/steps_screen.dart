import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movies_app/config/constants.dart';
import 'package:movies_app/modules/landing/logic/steps_logic.dart';

import '../../../util/components/custom_button.dart';
import '../../auth/view/login_screen.dart';

class StepsScreen extends ConsumerWidget {
  StepsLogic logic = StepsLogic();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(logic.refreshProvider);
    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: Container(
        width: screenWidth,
        height: screenHeight,
        decoration: BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.fill,
            image: AssetImage(logic.steps[logic.page].imagePath ?? ""),
          ),
        ),
        child: Container(
          width: screenWidth,
          height: screenHeight,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
              colors: [
                logic.steps[logic.page].color ?? Colors.black,
                logic.steps[logic.page].color?.withValues(alpha: 0.3) ??
                    Colors.black.withValues(alpha: 0.3),
              ],
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                padding: EdgeInsets.symmetric(vertical: 34, horizontal: 24),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(40),
                    topRight: Radius.circular(40),
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: screenWidth,
                      height: screenHeight / 6,
                      child: PageView.builder(
                        controller: logic.pageController,
                        itemCount: logic.steps.length,
                        itemBuilder: (context, index) {
                          return Column(
                            children: [
                              Text(
                                logic.steps[index].title ?? "",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 24,
                                  color: kWhiteColor,
                                ),
                              ),
                              SizedBox(height: 30),
                              Text(
                                logic.steps[index].description ?? "",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 20,
                                  color: kWhiteColor,
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                    SizedBox(height: 30),
                    CustomButton(
                      text: (logic.page + 1) == logic.steps.length
                          ? "Finish"
                          : "Next",
                      onTap: () {
                        if ((logic.page + 1) == logic.steps.length) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LoginScreen(),
                            ),
                          );
                        } else {
                          logic.pageController.nextPage(
                            duration: Duration(seconds: 1),
                            curve: Curves.easeInOut,
                          );
                          logic.page++;
                          ref.read(logic.refreshProvider.notifier).state =
                              DateTime.now().toString();
                        }
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
