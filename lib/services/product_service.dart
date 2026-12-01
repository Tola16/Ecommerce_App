import 'package:dio/dio.dart';
import 'package:ecomm/model/product_model.dart';

class ProductService {
  static const baseurl = "https://e-shoppingapi.runasp.net/api";
  static Dio dio = Dio();
  static Future<ProductsModel> getAll() async {
    final response = await dio.get("$baseurl/products");
    return ProductsModel.fromJson(response.data);
  }
}
