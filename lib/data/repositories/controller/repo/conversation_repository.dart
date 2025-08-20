import 'package:dio/dio.dart';
import 'package:sfrchat/core/services/api_client.dart';
import 'package:sfrchat/data/models/conversation.dart';

class ConversationRepository {
  final Dio _dio = apiClient.client;

  Future<List<Conversation>> getAll() async {
    final response = await _dio.get('/conversations');
    return (response.data as List)
        .map((e) => Conversation.fromJson(e))
        .toList();
  }

  Future<Conversation> createDirect(String username) async {
    final response = await _dio.post('/conversations/direct/$username');
    return Conversation.fromJson(response.data);
  }

  Future<Conversation> createGroup(Map<String, dynamic> data) async {
    final response = await _dio.post('/conversations/group', data: data);
    return Conversation.fromJson(response.data);
  }

  Future<Conversation> getById(int id) async {
    final response = await _dio.get('/conversations/$id');
    return Conversation.fromJson(response.data);
  }

  Future<Conversation> updateName(int id, String name) async {
    final response = await _dio.put(
      '/conversations/$id/name',
      data: {'name': name},
    );
    return Conversation.fromJson(response.data);
  }

  Future<Conversation> updateAvatar(int id, String avatarUrl) async {
    final response = await _dio.put(
      '/conversations/$id/avatar',
      data: {'avatar': avatarUrl},
    );
    return Conversation.fromJson(response.data);
  }

  Future<void> leave(int id) async {
    await _dio.post('/conversations/$id/leave');
  }

  Future<void> delete(int id) async {
    await _dio.delete('/conversations/$id');
  }
}
