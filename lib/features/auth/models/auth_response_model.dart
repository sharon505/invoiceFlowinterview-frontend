class AuthResponseModel {
  final bool status;
  final String message;
  final int? userId;

  AuthResponseModel({
    required this.status,
    required this.message,
    this.userId,
  });

  factory AuthResponseModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return AuthResponseModel(
      status: json["status"] ?? false,
      message: json["message"] ?? "",
      userId: json["user_id"],
    );
  }
}