class LoginResponseModel {
  final bool status;
  final String message;
  final int? userId;

  LoginResponseModel({
    required this.status,
    required this.message,
    this.userId,
  });

  factory LoginResponseModel.fromJson(
      Map<String, dynamic> json) {
    return LoginResponseModel(
      status: json["status"] ?? false,
      message: json["message"] ?? "",
      userId: json["user_id"],
    );
  }
}