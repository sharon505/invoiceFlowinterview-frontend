import 'package:flutter/material.dart';

import '../models/auth_response_model.dart';
import '../models/login_model.dart';
import '../models/register_model.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  AuthResponseModel? loginResponse;
  AuthResponseModel? registerResponse;

  int? _userId;

  int? get userId => _userId;

  List<UserModel> users = [];

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  // ---------------- LOGIN ----------------

  Future<bool> login(
      LoginModel model,
      ) async {
    _setLoading(true);

    loginResponse =
    await _authService.login(model);

    if (loginResponse?.status == true) {
      _userId = loginResponse?.userId;

      debugPrint(
        "LOGGED IN USER ID : $_userId",
      );
    }

    _setLoading(false);

    return loginResponse?.status ?? false;
  }

  // ---------------- REGISTER ----------------

  Future<bool> register(
      RegisterModel model,
      ) async {
    _setLoading(true);

    registerResponse =
    await _authService.register(model);

    _setLoading(false);

    return registerResponse?.status ?? false;
  }

  // ---------------- GET USERS ----------------

  Future<void> getUsers() async {
    _setLoading(true);

    users = await _authService.getUsers();

    _setLoading(false);
  }

  // ---------------- APPROVE USER ----------------

  Future<bool> approveUser(
      int userId,
      ) async {
    _setLoading(true);

    final result =
    await _authService.approveUser(
      userId,
    );

    if (result) {
      await getUsers();
    }

    _setLoading(false);

    return result;
  }

  // ---------------- DELETE USER ----------------

  Future<bool> deleteUser(
      int userId,
      ) async {
    _setLoading(true);

    final result =
    await _authService.deleteUser(
      userId,
    );

    if (result) {
      users.removeWhere(
            (user) => user.id == userId,
      );

      notifyListeners();
    }

    _setLoading(false);

    return result;
  }

  // ---------------- LOGOUT ----------------

  void logout() {
    _userId = null;
    loginResponse = null;

    notifyListeners();
  }

  // ---------------- CLEAR ----------------

  void clear() {
    _userId = null;

    loginResponse = null;
    registerResponse = null;

    users.clear();

    notifyListeners();
  }
}