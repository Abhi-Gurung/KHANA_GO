import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:khana_go/model/user_model.dart';

class AuthService {
  static const String loginUrl = "https://api.escuelajs.co/api/v1/auth/login";

  static const String profileUrl =
      "https://api.escuelajs.co/api/v1/auth/profile";

  Future<AuthTokens> login(String email, String password) async {
    final response = await http.post(
      Uri.parse(loginUrl),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"email": email, "password": password}),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      final data = jsonDecode(response.body);

      return AuthTokens.fromJson(data);
    }

    if (response.statusCode == 401) {
      throw Exception("Invalid email or password");
    }
    throw Exception("Login failed: ${response.statusCode}");
  }

  // get user profile
  Future<UserModel> getProfile(String accessToken) async {
    final response = await http.get(
      Uri.parse(profileUrl),
      headers: {"Authorization": "Bearer $accessToken"},
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      return UserModel.fromJson(data);
    }

    throw Exception("Failed to load user profile");
  }
}
