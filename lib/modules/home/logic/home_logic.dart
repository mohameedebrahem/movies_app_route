import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movies_app/util/services/api_manager.dart';

class HomeLogic {
  final loadingProvider = StateProvider((ref) => false);
  bool isInit = false;
  List? movies = [];
  Future getMovies(WidgetRef ref) async {
    if (isInit == false) {
      ref.read(loadingProvider.notifier).state = true;
      ApiManger.getMovies().then((res) {
        isInit = true;
        movies = jsonDecode(res.body)['data']['movies'];
        ref.read(loadingProvider.notifier).state = false;
      });
    }
  }
}
