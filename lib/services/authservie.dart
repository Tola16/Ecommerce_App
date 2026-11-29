import 'package:dio/dio.dart';
import 'package:ecomm/model/auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Authservie {
  static Dio dio = Dio();
  static const String baseUrl = "https://e-shoppingapi.runasp.net/api";

  static Future<AuthModel> Login({
    required String email,
    required String Pass,
  }) async {
    Response response = await dio.post(
      "$baseUrl/auth/login",
      data: {"email": email, "password": Pass},
    );
    AuthModel auth = AuthModel.fromJSon(response.data);
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString("token", auth.data!["token"]);
    return auth;
  }

  static Future<AuthModel> signUpData({
    required String name,
    required String phone,
    required String email,
    required String password,
  }) async {
    Response response = await dio.post(
      "$baseUrl/auth/register",
      data: {
        "name": name,
        "phone": phone,
        "email": email,
        "password": password,
      },
    );

    return AuthModel.fromJSon(response.data);
  }
}
