import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:movies_app/modules/auth/view/login_screen.dart';
import 'package:movies_app/modules/profile/view/profile_screen.dart';
import 'package:movies_app/util/services/api_manager.dart';

class ProfileLogic {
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

  void delete(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        content: SizedBox(
          width: 60,
          height: 60,
          child: Center(child: CircularProgressIndicator()),
        ),
      ),
    );

    ApiManger.deleteProfile().then((value) {
      print(value.body);
      Navigator.pop(context);
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => LoginScreen()),
      );
    });
  }

  void update(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        content: SizedBox(
          width: 60,
          height: 60,
          child: Center(child: CircularProgressIndicator()),
        ),
      ),
    );

    ApiManger.updateProfile( name: name.text,
      email: email.text,
      password: password.text,
      confirmPassword: confirmPassword.text,
      phone: phone.text,).then((
      value,
    ) {
      print(value.body);
      Navigator.pop(context);
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => ProfileScreen()),
      );
    });
  }
}
