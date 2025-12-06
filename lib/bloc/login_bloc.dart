import 'dart:convert';
import 'package:izzamart/helpers/api.dart';
import 'package:izzamart/helpers/api_url.dart';
import 'package:izzamart/model/login.dart';

class LoginBloc {
  static Future<Login> login({String? email, String? password}) async {
    String apiUrl = ApiUrl.login;

    var body = {
      "email": email,
      "password": password,
    };

    var response = await Api().post(apiUrl, body);
    var jsonObj = json.decode(response.body);
    return Login.fromJson(jsonObj);
  }
}