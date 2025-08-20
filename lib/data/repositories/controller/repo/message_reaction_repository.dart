import 'package:dio/dio.dart';
import 'package:sfrchat/core/services/api_client.dart';
import 'package:sfrchat/data/model/message_reaction.dart';

class MessageReactionRepository {
  final Dio _dio = apiClient.client;
  final String endpoint = '/message-reactions';

  Future<MessageReaction> create(int messageId, String emoji) async {
    final response = await _dio.post(
      '/messages/$messageId/react',
      data: {'emoji': emoji},
    );
    return MessageReaction.fromJson(response.data);
  }

  Future<void> delete(int messageId, String emoji) async {
    await _dio.delete('/messages/$messageId/react', data: {'emoji': emoji});
  }

  Future<List<MessageReaction>> getAll(int messageId) async {
    final response = await _dio.get('$endpoint?message_id=$messageId');
    return (response.data as List)
        .map((e) => MessageReaction.fromJson(e))
        .toList();
  }
}
