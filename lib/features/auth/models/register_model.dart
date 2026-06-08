class RegisterModel {
  final String name;
  final String username;
  final String email;
  final String phone;
  final String password;

  RegisterModel({
    required this.name,
    required this.username,
    required this.email,
    required this.phone,
    required this.password,
  });

  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "username": username,
      "email": email,
      "phone": phone,
      "password": password,
    };
  }
}