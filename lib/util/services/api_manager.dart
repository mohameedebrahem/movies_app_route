import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:movies_app/config/user_data.dart';

class ApiManger {
  static const String baseUrl = "https://route-movie-apis.vercel.app/";

  static Future<http.Response> login({String? email, String? password}) async {
    return await http.post(
      Uri.parse("${baseUrl}auth/login"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"email": email, "password": password}),
    );
  }

  static Future<http.Response> getMovies({String? query}) async {
    return await http.get(
      Uri.parse(
        "https://yts.lt/api/v2/list_movies.json${query != null?"?query_term=$query":""}",
      ),
      headers: {"Content-Type": "application/json"},
    );
  }

  static Future<http.Response> getMovieDetails({required String id}) async {
    return await http.get(
      Uri.parse(
        "https://yts.lt/api/v2/movie_details.json?movie_id=$id&with_images=true&with_cast=true",
      ),
      headers: {"Content-Type": "application/json"},
    );
  }

  static Future<http.Response> register({
    String? name,
    String? email,
    String? password,
    String? confirmPassword,
    String? phone,
  }) async {
    return await http.post(
      Uri.parse("${baseUrl}auth/register"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "name": name,
        "email": email,
        "password": password,
        "confirmPassword": confirmPassword,
        "phone": phone,
        "avaterId": 1,
      }),
    );
  }



  static Future<http.Response> deleteProfile() async {
    return await http.delete(
      Uri.parse("${baseUrl}profile"),
      headers: {"Content-Type": "application/json","Authorization":"Bearer ${UserData.token}"},
    );
  }

  static Future<http.Response> updateProfile({
    String? name,
    String? email,
    String? password,
    String? confirmPassword,
    String? phone,
  }) async {
    return await http.patch(
      Uri.parse("${baseUrl}profile"),
      headers: {"Content-Type": "application/json","Authorization":"Bearer ${UserData.token}"},
      body: jsonEncode({
       if((name??"").isNotEmpty) "name": name,
        if((email??"").isNotEmpty) "email": email,
        if((password??"").isNotEmpty) "password": password,
        if((confirmPassword??"").isNotEmpty) "confirmPassword": confirmPassword,
        if((phone??"").isNotEmpty) "phone": phone,
         "avaterId": 1,
      }),
    );
  }
}
