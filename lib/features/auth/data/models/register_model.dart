import 'package:sakanak_app/core/utils/api_key.dart';

class RegisterModel {
  final String? key;
  final String message;
  final RegisterData? data;
  final Map<String, dynamic>? errors;

  RegisterModel({this.key, required this.message, this.data, this.errors});

  factory RegisterModel.fromJson(Map<String, dynamic> json) {
    return RegisterModel(
      key: json[ApiKeys.key],
      message: json[ApiKeys.message] ?? '',
      data:
          json[ApiKeys.data] != null &&
              json[ApiKeys.data] is Map<String, dynamic>
          ? RegisterData.fromJson(json[ApiKeys.data])
          : null,
      errors: json['errors'],
    );
  }
}

class RegisterData {
  final int id;
  final String name;
  final String secondName;
  final String email;
  final String dateOfBirth;
  final String phone;
  final String gender;
  final String token;

  RegisterData({
    required this.id,
    required this.name,
    required this.secondName,
    required this.email,
    required this.dateOfBirth,
    required this.phone,
    required this.gender,
    required this.token,
  });

  factory RegisterData.fromJson(Map<String, dynamic> json) {
    return RegisterData(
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
