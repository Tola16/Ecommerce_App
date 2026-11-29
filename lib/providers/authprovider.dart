import 'package:ecomm/model/auth.dart';
import 'package:ecomm/services/authservie.dart';
import 'package:flutter/material.dart';

class Authprovider extends ChangeNotifier {
  AuthModel? auth;

  Future<bool> loginDataProvider({
    required String email,
    required String password,
  }) async {
    final tempModel = await Authservie.Login(email: email, Pass: password);
    auth = tempModel;
    return tempModel.status;
  }

  Future<bool> signUpDataProvider({
    required String name,
    required String phone,
    required String email,
    required String password,
  }) async {
    final tempModel = await Authservie.signUpData(
      name: name,
      phone: phone,
      email: email,
      password: password,
    );
    auth = tempModel;
    return tempModel.status;
  }
}
