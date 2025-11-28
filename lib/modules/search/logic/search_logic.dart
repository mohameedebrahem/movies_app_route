import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../util/services/api_manager.dart';

class SearchLogic {
  TextEditingController searchCnt = TextEditingController();
  final refreshProvider = StateProvider<String?>((ref)=>null);
}
