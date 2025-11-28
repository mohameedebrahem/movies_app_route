import 'package:flutter/material.dart';
import 'package:movies_app/config/constants.dart';
import 'package:movies_app/util/components/custom_text_field.dart';

import '../../../util/components/bottom_navigation_bar.dart';

class DiscoverScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      bottomNavigationBar: BottomNavBar(screen: "discover"),
      body: SafeArea(
        child: SizedBox(
          width: screenWidth,
          child: Column(
            children: [
              CustomTextField(
                width: screenWidth / 1.1,
                controller: TextEditingController(),
                icon: Icon(Icons.search, color: kWhiteColor),
                hint: "Search",
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
