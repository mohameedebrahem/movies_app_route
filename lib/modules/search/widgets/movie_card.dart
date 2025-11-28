import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:movies_app/modules/home/view/movie_details_screen.dart';

import '../../../config/constants.dart';

class MovieCard extends StatelessWidget {
  MovieCard(this.movie);
  Map? movie;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>MovieDetailsScreen(
          movieId: movie?['id'].toString()??"",
        )));
      },
      borderRadius: BorderRadius.circular(15),
      child: Container(
        width: screenWidth / 2.5,
        height: screenHeight / 3,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          image: DecorationImage(
            image: NetworkImage( movie?['large_cover_image']??"",),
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
                  movie?['rating'].toString()??"",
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
  }
}
