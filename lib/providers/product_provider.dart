import 'package:ecomm/model/product_model.dart';
import 'package:ecomm/services/product_service.dart';
import 'package:flutter/material.dart';

class ProductProvider extends ChangeNotifier {
  ProductsModel? products;
  Future getAll() async {
    products = await ProductService.getAll();
    notifyListeners();
  }
}
