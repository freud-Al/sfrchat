import 'package:dio/dio.dart';
import 'package:sfrchat/core/services/api_client.dart';
import 'package:sfrchat/data/model/message_read_status.dart';

class MessageReadStatusRepository {
  final Dio _dio = apiClient.client;

  Future<void> markAsRead(int conversationId) async {
    try {
      await _dio.post('/conversations/$conversationId/read');
    } catch (e) {
      rethrow;
    }
  }

  Future<List<MessageReadStatus>> getAll(int messageId) async {
    try {
      final response = await _dio.get(
        '/message-read-status',
        queryParameters: {'message_id': messageId},
      );

      final List<dynamic> data = response.data['data'] ?? response.data;
      return data.map((e) => MessageReadStatus.fromJson(e)).toList();
    } catch (e) {
      rethrow;
    }
  }
}
