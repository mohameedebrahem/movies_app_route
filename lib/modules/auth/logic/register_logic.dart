import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:movies_app/modules/auth/view/login_screen.dart';
import 'package:movies_app/util/services/api_manager.dart';
import '../../../config/constants.dart';

class RegisterLogic {
  TextEditingController name = TextEditingController(
    text: "Mohamed Hamouda"
  );
  TextEditingController email = TextEditingController(
    text: "mhamouda@gamil.com"
  );
  TextEditingController password = TextEditingController(
    text: "Mohamed2025@"
  );
  TextEditingController confirmPassword = TextEditingController(
      text: "Mohamed2025@"

  );
  TextEditingController phone = TextEditingController(
    text: "+201008604884"
  );

  void register(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        content: Container(
          width: 60,
          height: 60,
          child: Center(child: CircularProgressIndicator()),
        ),
      ),
    );
    ApiManger.register(
      name: name.text,
      email: email.text,
      password: password.text,
      confirmPassword: confirmPassword.text,
      phone: phone.text,
    ).then((response) {
      print(response.body);
      Navigator.pop(context);
      if (response.statusCode == 201) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => LoginScreen()),
        );
      } else {
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            content: Container(
              width: screenWidth / 1.2,
              height: 50,
              child: Center(child: Text(jsonDecode(response.body)['message'].toString()??"ty")),
            ),
          ),
        );
      }
    });
  }
}
