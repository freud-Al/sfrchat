import 'package:dio/dio.dart';
import 'package:sfrchat/core/services/api_client.dart';
import 'package:sfrchat/data/models/user.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthRepository {
  final Dio _dio = apiClient.client;
  static const _tokenKey = 'auth_token';

  /// Register a new user
  Future<User> register({
    required String username,
    required String email,
    required String password,
    String? firstName,
    String? lastName,
    required String passwordConfirmation,
  }) async {
    final response = await _dio.post(
      '/register',
      data: {
        'username': username,
        'email': email,
        'password': password,
        'password_confirmation': passwordConfirmation,
        'first_name': firstName,
        'last_name': lastName,
      },
    );

    await saveToken(response.data['access_token']);
    return User.fromJson(response.data['user']);
  }

  /// Login existing user
  Future<User> login({
    required String username,
    required String password,
  }) async {
    final response = await _dio.post(
      '/login',
      data: {'username': username, 'password': password},
    );

    await saveToken(response.data['access_token']);
    return User.fromJson(response.data['user']);
  }

  /// Get current logged-in user
  Future<User> me() async {
    final response = await _dio.get('/user');
    return User.fromJson(response.data);
  }

  /// Logout
  Future<void> logout() async {
    await _dio.post('/logout');
    await removeToken();
  }

  /// Store token locally
  Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, token);
  }

  /// Retrieve token
  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }

  /// Remove token
  Future<void> removeToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
  }
}
