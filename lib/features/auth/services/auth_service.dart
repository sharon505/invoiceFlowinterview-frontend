import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../../../network/api_end_points.dart';
import '../models/auth_response_model.dart';
import '../models/login_model.dart';
import '../models/register_model.dart';
import '../models/user_model.dart';

class AuthService {
  Future<AuthResponseModel> login(LoginModel model) async {
    try {
      debugPrint("LOGIN URL : ${ApiEndpoints.login()}");
      debugPrint("LOGIN REQUEST : ${jsonEncode(model.toJson())}");

      final response = await http.post(
        ApiEndpoints.login(),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(model.toJson()),
      );

      debugPrint("LOGIN STATUS : ${response.statusCode}");
      debugPrint("LOGIN RESPONSE : ${response.body}");

      return AuthResponseModel.fromJson(
        jsonDecode(response.body),
      );
    } catch (e) {
      debugPrint("LOGIN ERROR : $e");

      return AuthResponseModel(
        status: false,
        message: e.toString(),
      );
    }
  }

  Future<AuthResponseModel> register(
      RegisterModel model,
      ) async {
    try {
      final response = await http.post(
        ApiEndpoints.register(),
        headers: {
          "Content-Type": "application/json",
        },
        body: jsonEncode(model.toJson()),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 201) {
        return AuthResponseModel.fromJson(data);
      }

      String errorMessage = "Registration Failed";

      if (data is Map<String, dynamic>) {
        errorMessage = data.values.first.first.toString();
      }

      return AuthResponseModel(
        status: false,
        message: errorMessage,
      );
    } catch (e) {
      return AuthResponseModel(
        status: false,
        message: e.toString(),
      );
    }
  }

  Future<List<UserModel>> getUsers() async {
    try {
      debugPrint("GET USERS URL : ${ApiEndpoints.users()}");

      final response = await http.get(
        ApiEndpoints.users(),
      );

      debugPrint("GET USERS STATUS : ${response.statusCode}");
      debugPrint("GET USERS RESPONSE : ${response.body}");

      if (response.statusCode == 200) {
        final List data =
        jsonDecode(response.body);

        return data
            .map(
              (e) => UserModel.fromJson(e),
        )
            .toList();
      }

      return [];
    } catch (e) {
      debugPrint("GET USERS ERROR : $e");
      return [];
    }
  }

  Future<bool> approveUser(
      int userId,
      ) async {
    try {
      debugPrint(
        "APPROVE USER URL : ${ApiEndpoints.approveUser(userId)}",
      );

      final response = await http.put(
        ApiEndpoints.approveUser(userId),
      );

      debugPrint(
        "APPROVE USER STATUS : ${response.statusCode}",
      );
      debugPrint(
        "APPROVE USER RESPONSE : ${response.body}",
      );

      return response.statusCode == 200;
    } catch (e) {
      debugPrint("APPROVE USER ERROR : $e");
      return false;
    }
  }

  Future<bool> deleteUser(
      int userId,
      ) async {
    try {
      debugPrint(
        "DELETE USER URL : ${ApiEndpoints.deleteUser(userId)}",
      );

      final response = await http.delete(
        ApiEndpoints.deleteUser(userId),
      );

      debugPrint(
        "DELETE USER STATUS : ${response.statusCode}",
      );
      debugPrint(
        "DELETE USER RESPONSE : ${response.body}",
      );

      return response.statusCode == 200;
    } catch (e) {
      debugPrint("DELETE USER ERROR : $e");
      return false;
    }
  }
}