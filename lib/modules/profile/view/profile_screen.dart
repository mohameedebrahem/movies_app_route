import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movies_app/config/constants.dart';
import 'package:movies_app/modules/home/view/home_screen.dart';
import 'package:movies_app/modules/profile/view/edit_profile_screen.dart';
import 'package:movies_app/util/components/custom_button.dart';

class ProfileScreen extends ConsumerWidget {
  final tabViewProvider = StateProvider<int?>((ref)=>null);
  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final tab = ref.watch(tabViewProvider);
    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            Container(

              width: screenWidth,
              color: kDarkGreyColor,
              child: Column(
                children: [
                if(tab == null)  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          children: [
                            Image.asset(
                              "assets/images/circle_avatar1.png",
                              width: 118,
                              height: 118,
                            ),
                            SizedBox(height: 10),
                            Text(
                              "John Safwat",
                              style: TextStyle(
                                color: kWhiteColor,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            Text(
                              "15",
                              style: TextStyle(
                                color: kWhiteColor,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 10),
                            Text(
                              "Wish List",
                              style: TextStyle(
                                color: kWhiteColor,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            Text(
                              "10",
                              style: TextStyle(
                                color: kWhiteColor,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 10),
                            Text(
                              "History",
                              style: TextStyle(
                                color: kWhiteColor,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  if(tab == null) Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Row(
                      children: [
                        CustomButton(
                            width: screenWidth/1.6,
                            text: "Edit Profile", onTap: (){
                              Navigator.push(context, MaterialPageRoute(builder: (context) => EditProfileScreen() ));
                        }),
                        SizedBox(width: 10,),
                        CustomButton(
                          width: screenWidth/4,
                          text: "Exit", onTap: (){
                            Navigator.push(context , MaterialPageRoute(builder: (context)=> HomeScreen()));
                        },color: Colors.red,textColor: kWhiteColor,),
                      ],
                    ),
                  ),
                  if(tab != null)  SizedBox(height: 20,),
                  Row(
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap:(){
                            ref.read(tabViewProvider.notifier).state = 1;
                          },
                          child: Column(
                            children: [
                              Icon(Icons.list,color: kPrimaryColor,size: 30,),
                              SizedBox(height: 10,),
                              Text("Watch List",style: TextStyle(color: kWhiteColor,fontSize: 20),),
                              SizedBox(height: 17,),
                              Container(
                                width: screenWidth/2,
                                height: 2,
                                color: tab == 1 ? kPrimaryColor : Colors.transparent,
                              )
                            ],
                          ),
                        ),
                      ),
                      Expanded(
                        child: InkWell(
                          onTap:(){
                            ref.read(tabViewProvider.notifier).state = 2;
                          },
                          child: Column(
                            children: [
                              Icon(Icons.folder,color: kPrimaryColor,size: 30,),
                              SizedBox(height: 10,),
                              Text("History",style: TextStyle(color: kWhiteColor,fontSize: 20),),
                              SizedBox(height: 17,),
                              Container(
                                width: screenWidth/2,
                                height: 2,
                                color: tab == 2 ? kPrimaryColor : Colors.transparent,
                              )
                            ],
                          ),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),

          ],
        ),
      ),
    );
  }
}
