import 'dart:convert';

import 'package:flutter_bloc_demo/login/model/loginreqmodel.dart';
import 'package:flutter_bloc_demo/login/model/loginresmodel.dart';
import 'package:http/http.dart' as http;

class LoginRepo {
  Future<LoginResModel> login(String username, String password) async {
    var url = 'https://dummyjson.com/auth/login';

    LoginReqModel loginReqModel = LoginReqModel(
      username: username,
      password: password,
    );
    http.Response response = await http.post(
      Uri.parse(url),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(loginReqModel.toJson()),
    );

    try {
      if (response.statusCode == 200) {
        var result = jsonDecode(response.body);
        return LoginResModel.fromJson(result);
      } else {
          return LoginResModel();
      }
    } catch (e) {
      throw Exception(e);
    }
  }
}
