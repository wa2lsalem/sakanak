class RegisterRequestModel {
  final String name;
  final String secondName;
  final String email;
  final String password;
  final String phone;
  final String gender;
  final String dateOfBirth;
  final String confirmPassword;

  RegisterRequestModel({
    required this.name,
    required this.secondName,
    required this.email,
    required this.password,
    required this.phone,
    required this.gender,
    required this.dateOfBirth,
    required this.confirmPassword,
  });
}
