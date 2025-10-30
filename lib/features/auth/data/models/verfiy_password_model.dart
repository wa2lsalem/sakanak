class VerfiyPasswordModel {
  final String messge;

  VerfiyPasswordModel({required this.messge});
  factory VerfiyPasswordModel.fromJson(Map<String, dynamic> jsonData) {
    return VerfiyPasswordModel(messge: jsonData['message']);
  }
}
