import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movies_app/config/constants.dart';
import 'package:movies_app/modules/home/logic/home_logic.dart';
import 'package:movies_app/modules/home/view/movie_details_screen.dart';
import 'package:movies_app/modules/landing/logic/steps_logic.dart';
import 'package:movies_app/util/components/bottom_navigation_bar.dart';

class HomeScreen extends ConsumerWidget {
  CarouselSliderController carouselController = CarouselSliderController();
  HomeLogic logic = HomeLogic();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    WidgetsBinding.instance.addPostFrameCallback((callback) {
      logic.getMovies(ref);
    });

    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: Stack(
        children: [
         Consumer(builder: (context,ref,child){
           final loading  = ref.watch(logic.loadingProvider);
           return  SizedBox(
             width: screenWidth,
             height: screenHeight,
             child: PageView.builder(
               itemCount: logic.movies?.length,
               itemBuilder: (context, i) {
                 return Container(
                   width: screenWidth,
                   height: screenHeight / 1.5,
                   decoration: BoxDecoration(
                     image: DecorationImage(
                       fit: BoxFit.fill,
                       image: NetworkImage( logic.movies?[i]['background_image']??"",),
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
                           Colors.black,
                           Colors.black.withValues(alpha: 0.3),
                         ],
                       ),
                     ),
                     child: Column(
                       children: [
                         SizedBox(height: screenHeight / 6),
                         InkWell(
                           onTap: (){
                             Navigator.push(context, MaterialPageRoute(builder: (context)=>MovieDetailsScreen(
                               movieId: logic.movies?[i]['id'].toString(),
                             )));
                           },
                           child: Container(
                             width: screenWidth / 2,
                             height: screenHeight / 3,
                             decoration: BoxDecoration(
                               borderRadius: BorderRadius.circular(15),
                               image: DecorationImage(
                                 image: NetworkImage( logic.movies?[i]['large_cover_image']??"",),
                                 fit: BoxFit.fill,
                               ),
                             ),
                             child: Align(
                               alignment: Alignment.topLeft,
                               child: Container(
                                 width: 60,
                                 height: 30,
                                 padding: EdgeInsets.all(5),
                                 margin: EdgeInsets.all(10),
                                 decoration: BoxDecoration(
                                   color: Colors.black.withValues(alpha: 0.5),
                                   borderRadius: BorderRadius.circular(10),
                                 ),
                                 child: Row(
                                   mainAxisAlignment: MainAxisAlignment.center,
                                   children: [
                                     Text(
                                       logic.movies?[i]['rating'].toString()??"",
                                       style: TextStyle(
                                         color: kWhiteColor,
                                         fontSize: 12,
                                         fontWeight: FontWeight.bold,
                                       ),
                                     ),
                                     SizedBox(width: 5),
                                     Icon(
                                       Icons.star,
                                       color: Colors.orange,
                                       size: 20,
                                     ),
                                   ],
                                 ),
                               ),
                             ),
                           ),
                         ),
                       ],
                     ),
                   ),
                 );
               },
             ),
           );
         }),
          Align(
            alignment: Alignment.bottomCenter,
            child: SafeArea(
              child: SizedBox(
                width: screenWidth,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(20.0),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                            colors: [
                              Colors.black,
                              Colors.black,
                              Colors.black,
                              Colors.black.withValues(alpha: 0.3),
                              Colors.transparent,
                            ],
                          ),
                        ),
                        child: Column(
                          children: [
                            Image.asset("assets/images/wa_now.png",width: screenWidth/1.5,),
                            Row(
                              children: [
                                Text(
                                  "Action",
                                  style: TextStyle(
                                    color: kWhiteColor,
                                    fontSize: 19,
                                  ),
                                ),
                                Spacer(),
                                Text(
                                  "See More",
                                  style: TextStyle(
                                    color: kPrimaryColor,
                                    fontSize: 19,
                                  ),
                                ),
                                Icon(
                                  Icons.keyboard_arrow_right_rounded,
                                  color: kPrimaryColor,
                                ),
                              ],
                            ),
                            SizedBox(height: 20),
                            Consumer(
                              builder: (context, ref, child) {

                                final loading  = ref.watch(logic.loadingProvider);

                                return SizedBox(
                                  width: screenWidth,
                                  height: screenHeight / 3,
                                  child: loading ? Center(child: CircularProgressIndicator(),) : ListView.builder(
                                    scrollDirection: Axis.horizontal,
                                    itemCount: logic.movies?.length,
                                    itemBuilder: (context, index) {
                                      return InkWell(
                                        onTap: (){
                                          Navigator.push(context, MaterialPageRoute(builder: (context)=>MovieDetailsScreen(
                                            movieId: logic.movies?[index]['id'].toString(),
                                          )));
                                        },
                                        child: Container(
                                          margin: EdgeInsets.all(10),
                                          width: screenWidth / 2.5,
                                          height: screenHeight / 2.5,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(15),
                                            image: DecorationImage(
                                              image: NetworkImage(
                                                logic.movies?[index]['large_cover_image']??"",
                                              ),
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          child: Align(
                                            alignment: Alignment.topLeft,
                                            child: Container(
                                              width: 60,
                                              height: 30,
                                              padding: EdgeInsets.all(5),
                                              margin: EdgeInsets.all(10),
                                              decoration: BoxDecoration(
                                                color: Colors.black.withValues(
                                                  alpha: 0.5,
                                                ),
                                                borderRadius: BorderRadius.circular(
                                                  10,
                                                ),
                                              ),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  Text(
                                                    logic.movies?[index]['rating'].toString()??"",
                                                    style: TextStyle(
                                                      color: kWhiteColor,
                                                      fontSize: 12,
                                                      fontWeight: FontWeight.bold,
                                                    ),
                                                  ),
                                                  SizedBox(width: 5),
                                                  Icon(
                                                    Icons.star,
                                                    color: Colors.orange,
                                                    size: 20,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                );
                              },
                            ),
                            SizedBox(height: 20),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Align(
              alignment: Alignment.topCenter,
              child: Padding(
                padding: const EdgeInsets.only(top: 50.0),
                child: Image.asset("assets/images/av_now.png"),
              )),
          Align(
            alignment: Alignment.bottomCenter,
            child: BottomNavBar(screen: "home"
                ,),
          )
        ],
      ),
    );
  }
}
