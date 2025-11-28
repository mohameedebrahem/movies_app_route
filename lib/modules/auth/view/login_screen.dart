import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movies_app/config/constants.dart';
import 'package:movies_app/modules/auth/logic/login_logic.dart';
import 'package:movies_app/modules/auth/view/forget_password_screen.dart';
import 'package:movies_app/modules/auth/view/register_screen.dart';
import 'package:movies_app/modules/home/view/home_screen.dart';
import 'package:movies_app/util/components/custom_button.dart';
import 'package:movies_app/util/components/custom_text_field.dart';

class LoginScreen extends StatelessWidget {
  LoginLogic logic = LoginLogic();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: SizedBox(
        width: screenWidth,
        child: SingleChildScrollView(
          child: Column(
            children: [
              Image.asset("assets/images/logo.png"),
              CustomTextField(
                width: screenWidth / 1.2,
                controller: logic.email,
                icon: Icon(Icons.email, color: kWhiteColor),
                hint: "Email",
              ),
              SizedBox(height: 20),
              Consumer(
                builder: (context, ref, child) {
                  final show = ref.watch(logic.showPasswordProvider);
                  return CustomTextField(
                    width: screenWidth / 1.2,
                    controller: logic.password,
                    icon: Icon(Icons.lock, color: kWhiteColor),
                    hint: "Password",
                    secure: show,
                    action: InkWell(
                      onTap: (){
                        ref.read(logic.showPasswordProvider.notifier).state = !show;
                      },
                      child: Icon(
                        show ? Icons.remove_red_eye : Icons.password,
                        color: kWhiteColor,
                      ),
                    ),
                  );
                },
              ),
              SizedBox(height: 10),
              Align(
                alignment: Alignment.centerRight,
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ForgetPasswordScreen(),
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40.0),
                    child: Text(
                      "Forget Password ?",
                      style: TextStyle(color: kPrimaryColor),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 40),
              CustomButton(
                text: "Login",
                onTap: () {
                  logic.login(context);
                },
                width: screenWidth / 1.2,
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Dont Have Account ? ",
                    style: TextStyle(color: kWhiteColor),
                  ),
                  SizedBox(width: 5),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => RegisterScreen(),
                        ),
                      );
                    },
                    child: Text(
                      "Create One ",
                      style: TextStyle(
                        color: kPrimaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: screenWidth / 5,
                    height: 1,
                    color: kPrimaryColor,
                  ),
                  SizedBox(width: 10),
                  Text("OR", style: TextStyle(color: kPrimaryColor)),
                  SizedBox(width: 10),
                  Container(
                    width: screenWidth / 5,
                    height: 1,
                    color: kPrimaryColor,
                  ),
                ],
              ),
              SizedBox(height: 28),
              CustomButton(
                text: "Login with Google",
                onTap: () {},
                width: screenWidth / 1.2,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
