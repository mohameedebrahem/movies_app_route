import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:movies_app/config/constants.dart';
import 'package:movies_app/util/components/custom_button.dart';

import '../../../util/services/api_manager.dart';
import '../../search/widgets/movie_card.dart';

class MovieDetailsScreen extends StatelessWidget {
  MovieDetailsScreen({this.movieId});
  String? movieId;
  Map movie = {};
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: SafeArea(
        child:


        FutureBuilder<Response>(
          future: ApiManger.getMovieDetails(
            id:movieId??"0" ,
          ), // async work
          builder:
              (
              BuildContext context,
              AsyncSnapshot<Response> snapshot,
              ) {
            switch (snapshot.connectionState) {
              case ConnectionState.waiting:
                return Text('Loading....');
              default:
                if (snapshot.hasError) {
                  return Text('Error: ${snapshot.error}');
                } else {
                  movie = jsonDecode(snapshot.data!.body)['data']['movie'];
                  return SingleChildScrollView(
                    primary: true,
                    child: Column(
                      children: [
                        Container(

                          width: screenWidth,
                          height: screenHeight / 1.5,
                          decoration: BoxDecoration(
                              image: DecorationImage(
                                  fit: BoxFit.cover,
                                  image: NetworkImage(movie['large_cover_image']))
                          ),
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: 20),
                            width: screenWidth,
                            height: screenHeight / 1.5,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.bottomCenter,
                                end: Alignment.topCenter,
                                colors: [
                                  kBackgroundColor,
                                  kBackgroundColor.withValues(alpha: 0.3),
                                ],
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    IconButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                      icon: Icon(Icons.arrow_back_ios, color: kWhiteColor),
                                    ),

                                    Icon(Icons.bookmark,color: kWhiteColor,)
                                  ],
                                ),
                                Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(movie['title']??"",style: TextStyle(
                                        color: kWhiteColor,
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold
                                    ),),
                                    SizedBox(height: 10,),
                                    Text(movie['year'].toString()??"",style: TextStyle(
                                        color: Color(0xFFADADAD),
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold
                                    ),),

                                  ],
                                )
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Column(
                            children: [
                              CustomButton(text: "Watch", onTap: (){},color: Color(0xFFE82626),textColor: kWhiteColor,),
                              SizedBox(height: 20,),
                              Row(
                                children: [
                                  Expanded(child: Container(
                                    padding: EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: kDarkGreyColor,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(Icons.favorite,color: kPrimaryColor,size: 30,),
                                        SizedBox(width: 10,),
                                        Text(movie['like_count']?.toString()??"",style: TextStyle(
                                            color: kWhiteColor,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 24
                                        ),)
                                      ],
                                    ),
                                  )),
                                  SizedBox(width: 16,),
                                  Expanded(child: Container(
                                    padding: EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: kDarkGreyColor,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(Icons.access_time_filled_rounded,color: kPrimaryColor,size: 30,),
                                        SizedBox(width: 10,),
                                        Text(movie['runtime']?.toString()??"",style: TextStyle(
                                            color: kWhiteColor,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 24
                                        ),)
                                      ],
                                    ),
                                  )),
                                  SizedBox(width: 16,),
                                  Expanded(child: Container(
                                    padding: EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: kDarkGreyColor,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(Icons.star_rate_rounded,color: kPrimaryColor,size: 30,),
                                        SizedBox(width: 10,),
                                        Text(movie['rating']?.toString()??"",style: TextStyle(
                                            color: kWhiteColor,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 24
                                        ),)
                                      ],
                                    ),
                                  )),

                                ],
                              ),
                              SizedBox(height: 20,),
                              Align(
                                alignment: Alignment.topLeft,
                                child: Text("Screenshots",style: TextStyle(
                                    color: kWhiteColor,
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold
                                ),),
                              ),
                              SizedBox(height: 20,),
                              Column(
                                children: List.generate(3, (i)=>Container(
                                  margin: EdgeInsets.symmetric(vertical: 6.5),
                                  width: screenWidth,
                                  height: screenHeight/5,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(16),
                                      image: DecorationImage(image: NetworkImage(movie['large_screenshot_image${i+1}'],),fit: BoxFit.cover)
                                  ),
                                ),),
                              ),
                              SizedBox(height: 20,),
                              // Align(
                              //   alignment: Alignment.topLeft,
                              //   child: Text("Similar",style: TextStyle(
                              //       color: kWhiteColor,
                              //       fontSize: 24,
                              //       fontWeight: FontWeight.bold
                              //   ),),
                              // ),
                              // SizedBox(height: 20,),
                              // GridView.builder(
                              //   itemCount:
                              //   4,
                              //   physics: NeverScrollableScrollPhysics(),
                              //   shrinkWrap: true,
                              //   padding: EdgeInsets.all(20),
                              //   gridDelegate:
                              //   SliverGridDelegateWithFixedCrossAxisCount(
                              //     crossAxisCount: 2,
                              //     childAspectRatio: 0.7,
                              //   ),
                              //   itemBuilder: (context, index) {
                              //     return Padding(
                              //       padding: const EdgeInsets.all(5.0),
                              //       child: MovieCard(
                              //         {},
                              //       ),
                              //     );
                              //   },
                              // ),
                              // SizedBox(height: 20,),
                              Align(
                                alignment: Alignment.topLeft,
                                child: Text("Summary",style: TextStyle(
                                    color: kWhiteColor,
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold
                                ),),
                              ),
                              SizedBox(height: 10,),
                              Text(movie['description_full']??"",style: TextStyle(
                                  color: kWhiteColor,
                                  fontSize: 16
                              ),),
                              SizedBox(height: 20,),
                              Align(
                                alignment: Alignment.topLeft,
                                child: Text("Cast",style: TextStyle(
                                    color: kWhiteColor,
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold
                                ),),
                              ),
                              Column(
                                children: List.generate(movie['cast']?.length??0, (i)=>Container(
                                  padding: EdgeInsets.all(10),
                                  margin: EdgeInsets.symmetric(vertical: 10),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(16),
                                    color: kDarkGreyColor
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 70,
                                        height: 70,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(10),
                                          image: DecorationImage(image: NetworkImage(movie['cast'][i]['url_small_image']??""),fit: BoxFit.cover)
                                        ),
                                      ),
                                      SizedBox(width: 10,),
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text("Name: ${movie['cast'][i]['name']??""}",style: TextStyle(
                                            color: kWhiteColor,
                                            fontSize: 20
                                          ),),
                                          Text("Character: ${movie['cast'][i]['character_name']??""}",style: TextStyle(
                                              color: kWhiteColor,
                                              fontSize: 20
                                          ),)
                                        ],
                                      )
                                    ],
                                  ),
                                ),),
                              ),
                              SizedBox(height: 20,),
                              Align(
                                alignment: Alignment.topLeft,
                                child: Text("Genres",style: TextStyle(
                                    color: kWhiteColor,
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold
                                ),),
                              ),
                              GridView.builder(
                                itemCount:
                                movie['genres'].length,
                                physics: NeverScrollableScrollPhysics(),
                                shrinkWrap: true,
                                gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 3,
                                  childAspectRatio: 2,
                                ),
                                itemBuilder: (context, index) {
                                  return Container(
                                    padding: EdgeInsets.all(10),
                                    margin: EdgeInsets.all(10),
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: kDarkGreyColor,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(movie['genres'][index].toString()??"",style: TextStyle(
                                      color: kWhiteColor,
                                      fontSize: 16
                                    ),),
                                  );
                                },
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  );
                }
            }
          },
        )
        ,
      ),
    );
  }
}
