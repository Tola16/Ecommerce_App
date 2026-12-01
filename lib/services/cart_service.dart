import 'package:dio/dio.dart';
import 'package:ecomm/model/cart_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartService {
  static Dio dio = Dio();
  static const String baseUrl = "https://e-shoppingapi.runasp.net/api";

  static Future<CartModel> getCart() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("token");
    final response = await dio.get(
      "$baseUrl/Cart",
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );
    return CartModel.fromJson(response.data);
  }

  static Future addToCart({
    required int productid,
    required int quantity,
  }) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("token");
    final response = await dio.post(
      "$baseUrl/Cart",
      data: {"productId": productid, "quantity": quantity},
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );
  }

  static Future updateCart({
    required int productid,
    required int quantity,
  }) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("token");
    final response = await dio.put(
      "$baseUrl/Cart",
      data: {"productId": productid, "quantity": quantity},
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );
  }

  static Future<void> deleteCart(int cartItemId) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String? token = prefs.getString("token");

    await dio.delete(
      "$baseUrl/Cart/$cartItemId",
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );
  }
}
