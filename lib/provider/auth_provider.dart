import 'package:flutter/material.dart';

import 'package:khana_go/model/user_model.dart';
import 'package:khana_go/services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  AuthProvider({AuthService? authService})
    : _authService = authService ?? AuthService();

  final AuthService _authService;

  UserModel? currentUser;

  String? accessToken;
  String? refreshToken;

  bool isLoading = false;

  String? errorMessage;

  bool get isAuthenticated {
    return accessToken != null;
  }

  Future<bool> login(String email, String password) async {
    isLoading = true;
    errorMessage = null;

    notifyListeners();

    try {
      // Send email and password to AuthService.
      final tokens = await _authService.login(email, password);

      // Store the tokens after successful login.
      accessToken = tokens.accessToken;
      refreshToken = tokens.refreshToken;

      // Get the user's information using the access token.
      currentUser = await _authService.getProfile(accessToken!);

      return true;
    } catch (e) {
      errorMessage = e.toString().replaceFirst('Exception: ', '');

      accessToken = null;
      refreshToken = null;
      currentUser = null;

      return false;
    } finally {
      isLoading = false;

      notifyListeners();
    }
  }

  void logout() {
    accessToken = null;
    refreshToken = null;
    currentUser = null;
    errorMessage = null;

    notifyListeners();
  }
}
