import 'package:dio/dio.dart';
import 'package:sfrchat/core/services/api_client.dart';
import 'package:sfrchat/data/model/contact.dart';

class ContactRepository {
  final Dio _dio = apiClient.client;

  Future<List<Contact>> getAll() async {
    final response = await _dio.get('/contacts');
    return (response.data as List).map((e) => Contact.fromJson(e)).toList();
  }

  Future<Contact> updateNickname(String username, String nickname) async {
    final response = await _dio.put(
      '/contacts/$username',
      data: {'nickname': nickname},
    );
    return Contact.fromJson(response.data);
  }

  Future<void> remove(String username) async {
    await _dio.delete('/contacts/$username');
  }
}
