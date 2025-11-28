import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart';
import 'package:movies_app/config/constants.dart';
import 'package:movies_app/modules/search/logic/search_logic.dart';
import 'package:movies_app/util/components/custom_text_field.dart';
import 'package:movies_app/util/services/api_manager.dart';

import '../../../util/components/bottom_navigation_bar.dart';
import '../widgets/movie_card.dart';

class SearchScreen extends ConsumerWidget {
  SearchLogic logic = SearchLogic();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      bottomNavigationBar: BottomNavBar(screen: "search"),
      body: SafeArea(
        child: SizedBox(
          width: screenWidth,
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                width: screenWidth / 1.1,
                decoration: BoxDecoration(
                  color: kDarkGreyColor,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: TextField(
                  controller: logic.searchCnt,
                  onChanged: (val) {
                    Future.delayed(Duration(milliseconds: 300), () {
                      ref.read(logic.refreshProvider.notifier).state =
                          DateTime.now().toString();
                    });
                  },
                  style: TextStyle(color: kWhiteColor),
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 20,
                    ),
                    hintText: "Search",
                    prefixIcon: Icon(Icons.search, color: kWhiteColor),
                    hintStyle: TextStyle(color: kWhiteColor),
                  ),
                ),
              ),
              SizedBox(height: 20),

              Consumer(
                builder: (context, ref, child) {
                  ref.watch(logic.refreshProvider);
                  return FutureBuilder<Response>(
                    future: ApiManger.getMovies(
                      query: logic.searchCnt.text.isEmpty
                          ? null
                          : logic.searchCnt.text,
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
                                return Expanded(
                                  child: GridView.builder(
                                    itemCount:
                                        jsonDecode(
                                          snapshot.data!.body,
                                        )['data']['movies']?.length ??
                                        0,
                                    padding: EdgeInsets.all(20),
                                    gridDelegate:
                                        SliverGridDelegateWithFixedCrossAxisCount(
                                          crossAxisCount: 2,
                                          childAspectRatio: 0.7,
                                        ),
                                    itemBuilder: (context, index) {
                                      return Padding(
                                        padding: const EdgeInsets.all(5.0),
                                        child: MovieCard(
                                          jsonDecode(
                                            snapshot.data!.body,
                                          )['data']['movies'][index],
                                        ),
                                      );
                                    },
                                  ),
                                );
                              }
                          }
                        },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
