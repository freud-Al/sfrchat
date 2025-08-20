import 'package:dio/dio.dart';
import 'package:sfrchat/core/services/api_client.dart';
import 'package:sfrchat/data/models/user.dart';

class UserRepository {
  final Dio _dio = apiClient.client;

  Future<List<User>> getAll({String? query, int page = 1}) async {
    final response = await _dio.get(
      '/users',
      queryParameters: {if (query != null) 'q': query, 'page': page},
    );
    return (response.data['data'] as List)
        .map((e) => User.fromJson(e))
        .toList();
  }

  Future<User> getByUsername(String username) async {
    final response = await _dio.get('/users/$username');
    return User.fromJson(response.data);
  }

  Future<User> update(Map<String, dynamic> data) async {
    final response = await _dio.put('/users', data: data);
    return User.fromJson(response.data['user']);
  }
}
