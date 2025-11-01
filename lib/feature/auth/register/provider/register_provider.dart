import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:youtube_explaination/feature/auth/register/model/register_model.dart';
import '../../../../core/const/api_const.dart';
import '../../../../core/const/json_body_const.dart';

class RegisterProvider with ChangeNotifier {
  bool isLoading = false;
  RegisterModel? registerModel;

  Register({required String phone, required String password, required String username, required String email}) async {
    isLoading = true;
    notifyListeners();

    final response = await http.post(
      Uri.parse(ApiConst.Reg_URL), // fixed URL
      body: jsonEncode({
        JsonBodyConst.phone: phone,
        JsonBodyConst.password: password,
        JsonBodyConst.username: username,
        JsonBodyConst.email: email,
      }),
      headers: {"Content-Type": "application/json"},
    );

    isLoading = false;
    notifyListeners();

    print(response.statusCode);
    print(response.body);

    if (response.statusCode == 200) {
      var jsonBody = jsonDecode(response.body);
      registerModel = RegisterModel.fromJson(jsonBody);

      if (jsonBody["result"] == true) {
        String? accessToken = registerModel!.accessToken;
        String? refreshToken = registerModel!.refreshToken;
        print('Access Token: $accessToken');
        print('Refresh Token: $refreshToken');
      }
    }
  }
}
