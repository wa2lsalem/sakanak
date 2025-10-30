class SendOtpModel {
  final String message;
  final String key;
  final String token;

  SendOtpModel({required this.message, required this.key, required this.token});

  factory SendOtpModel.fromJson(Map<String, dynamic> jsonData) {
    return SendOtpModel(
      message: jsonData['message'],
      key: jsonData['key'],
      token: jsonData['data']['reset_token'],
    );
  }
}
