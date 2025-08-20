import 'package:dio/dio.dart';
import 'package:sfrchat/core/services/api_client.dart';

class ReadReceiptRepository {
  final Dio _dio = apiClient.client;

  /// Mark all unread messages in a conversation as read
  Future<void> markAsRead(int conversationId) async {
    try {
      final response = await _dio.post('/conversations/$conversationId/read');
      // Optionally, you can return the count or last_read_message_id
      return response.data;
    } catch (e) {
      rethrow;
    }
  }
}
