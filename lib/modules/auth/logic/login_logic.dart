import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movies_app/config/constants.dart';
import 'package:movies_app/config/user_data.dart';
import 'package:movies_app/modules/home/view/home_screen.dart';
import 'package:movies_app/util/services/api_manager.dart';

class LoginLogic {

  final showPasswordProvider = StateProvider<bool>((ref)=>false);

  TextEditingController email = TextEditingController(
  );
  TextEditingController password = TextEditingController(
  );

  void login(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        content: Container(
          width: 60,
          height: 60,
          child: Center(
            child: CircularProgressIndicator(),
          ),
        ),
      ),
    );




    ApiManger.login(email: email.text, password: password.text).then((
      response,
    ) {
      Navigator.pop(context);
      if (response.statusCode == 200) {
        UserData.token = jsonDecode(response.body)['data'];
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => HomeScreen()),
        );
      } else {
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            content: Container(
              width: screenWidth/1.2,
              height: 50,
              child: Center(
                child: Text("Login Failed"),
              ),
            ),
          ),
        );
      }



    });
  }
}
