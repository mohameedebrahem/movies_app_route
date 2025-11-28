import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:movies_app/config/constants.dart';
import 'package:movies_app/modules/discover/view/discover_screen.dart';
import 'package:movies_app/modules/home/view/home_screen.dart';
import 'package:movies_app/modules/profile/view/profile_screen.dart';

import '../../modules/search/view/search_screen.dart';

class BottomNavBar extends StatelessWidget {
  BottomNavBar({this.screen});
  String? screen;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: screenWidth/1.1,
      margin: EdgeInsets.only(bottom: 10),
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: kDarkGreyColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => HomeScreen()),
              );
            },
            child: Icon(
              Icons.home_filled,
              color: screen == "home" ? kPrimaryColor : kWhiteColor,
            ),
          ),
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SearchScreen()),
              );
            },
            child: Icon(
              Icons.search_rounded,
              color: screen == "search" ? kPrimaryColor : kWhiteColor,
            ),
          ),
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SearchScreen()),
              );
            },
            child: Icon(
              Icons.explore,
              color: screen == "explore" ? kPrimaryColor : kWhiteColor,
            ),
          ),
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ProfileScreen()),
              );
            },
            child: Icon(
              Icons.account_circle_rounded,
              color: screen == "profile" ? kPrimaryColor : kWhiteColor,
            ),
          ),
        ],
      ),
    );
  }
}
