import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class StepsLogic {
  List<Step> steps = [
    Step(
      title: "Discover Movies",
      description:
          "Explore a vast collection of movies in all qualities and genres. Find your next favorite film with ease.",
      imagePath: "assets/images/bg_1.png",
      color: Color(0xFF084250)
    ),
    Step(
      title: "Explore All Genres",
      description:
          "Discover movies from every genre, in all available qualities. Find something new and exciting to watch every day.",
      imagePath: "assets/images/bg_2.png",
      color: Color(0xFF85210E)
    ),
    Step(
      title: "Create Watch lists",
      description:
          "Save movies to your watchlist to keep track of what you want to watch next. Enjoy films in various qualities and genres.",
      imagePath: "assets/images/bg_3.png",
        color: Color(0xFF4C2471)
    ),
    Step(
      title: "Rate, Review, and Learn",
      description:
          "Share your thoughts on the movies you've watched. Dive deep into film details and help others discover great movies with your reviews.",
      imagePath: "assets/images/bg_4.png",
        color: Color(0xFF601321)
    ),
    Step(title: "Start Watching Now", imagePath: "assets/images/bg_5.png",
        color: Color(0xFF2A2C30)),
  ];

  final refreshProvider = StateProvider<String?>((ref)=>null);
  PageController pageController = PageController();
  int page = 0;


}

class Step {
  Step({this.description, this.imagePath, this.title,this.color});
  String? imagePath;
  String? title;
  String? description;
  Color? color;
}
