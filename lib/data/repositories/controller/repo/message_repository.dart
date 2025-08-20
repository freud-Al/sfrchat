import 'package:dio/dio.dart';
import 'package:sfrchat/core/services/api_client.dart';
import 'package:sfrchat/data/model/message.dart';

class MessageRepository {
  final Dio _dio = apiClient.client;

  /// Fetch messages for a conversation (paginated)
  Future<List<Message>> getMessages(int conversationId, {int page = 1}) async {
    final response = await _dio.get(
      '/conversations/$conversationId/messages',
      queryParameters: {'page': page},
    );

    return (response.data['data'] as List)
        .map((e) => Message.fromJson(e))
        .toList();
  }

  /// Send a new message
  Future<Message> sendMessage({
    required int conversationId,
    String? content,
    List<Map<String, dynamic>>? attachments,
    int? replyTo,
  }) async {
    final response = await _dio.post(
      '/conversations/$conversationId/messages',
      data: {
        if (content != null) 'content': content,
        if (attachments != null) 'attachments': attachments,
        if (replyTo != null) 'reply_to': replyTo,
      },
    );

    return Message.fromJson(response.data['data']);
  }

  /// Edit a message
  Future<Message> editMessage({
    required int messageId,
    required String content,
  }) async {
    final response = await _dio.put(
      '/messages/$messageId',
      data: {'content': content},
    );

    return Message.fromJson(response.data['data']);
  }

  /// Delete a message (soft delete)
  Future<void> deleteMessage(int messageId) async {
    await _dio.delete('/messages/$messageId');
  }

  /// React to a message
  Future<void> react({required int messageId, required String emoji}) async {
    await _dio.post('/messages/$messageId/react', data: {'emoji': emoji});
  }

  /// Remove reaction
  Future<void> unreact({required int messageId, required String emoji}) async {
    await _dio.delete(
      '/messages/$messageId/react',
      queryParameters: {'emoji': emoji},
    );
  }
}
