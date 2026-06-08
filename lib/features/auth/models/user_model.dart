class UserModel {
  final int id;
  final String name;
  final String username;
  final String email;
  final String phone;
  final bool isApproved;

  UserModel({
    required this.id,
    required this.name,
    required this.username,
    required this.email,
    required this.phone,
    required this.isApproved,
  });

  factory UserModel.fromJson(
      Map<String, dynamic> json) {
    return UserModel(
      id: json["id"],
      name: json["name"] ?? "",
      username: json["username"] ?? "",
      email: json["email"] ?? "",
      phone: json["phone"] ?? "",
      isApproved: json["is_approved"] ?? false,
    );
  }
}