import 'package:youtube_explaination/feature/auth/login/model/user_model.dart';

class RegisterModel {
  bool? result;
  String? message;
  UserModel? user;
  String? accessToken;
  String? refreshToken;

  RegisterModel({this.result, this.message, this.user, this.accessToken, this.refreshToken});

  RegisterModel.fromJson(Map<String, dynamic> json) {
    result = json['result'];
    accessToken = json['access_token'];
    refreshToken = json['refresh_token'];
    user = json['user'] != null ? new UserModel.fromJson(json['user']) : null;
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['result'] = result;
    data['access_token'] = accessToken;
    data['refresh_token'] = refreshToken;
    data['message'] = message;
    if (user != null) {
      data['user'] = user!.toJson();
    }
    return data;
  }
}