import 'package:sakanak_app/core/utils/api_key.dart';

class LoginModel {
  final String key;
  final String message;
  final LoginData? data;
  LoginModel({required this.key, required this.message, this.data});

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    return LoginModel(
      key: json[ApiKeys.key],
      message: json[ApiKeys.message],
      data: json['data'] != null ? LoginData.formJson(json['data']) : null,
    );
  }
}

class LoginData {
  final int id;
  final String name;
  final String secondName;
  final String email;
  final String dateOfBirth;
  final String phone;
  final String gender;
  final String token;

  LoginData({
    required this.id,
    required this.name,
    required this.secondName,
    required this.email,
    required this.dateOfBirth,
    required this.phone,
    required this.gender,
    required this.token,
  });
  factory LoginData.formJson(Map<String, dynamic> json) {
    return LoginData(
      id: json[ApiKeys.id],
      name: json[ApiKeys.name],
      secondName: json[ApiKeys.secondName],
      email: json[ApiKeys.email],
      dateOfBirth: json[ApiKeys.dateOfBirth],
      phone: json[ApiKeys.phone],
      gender: json[ApiKeys.gender],
      token: json[ApiKeys.token],
    );
  }
}
