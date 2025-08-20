import 'package:dio/dio.dart';
import 'package:sfrchat/core/services/api_client.dart';
import 'package:sfrchat/data/models/conversation_participant.dart';

class ConversationParticipantRepository {
  final Dio _dio = apiClient.client;
  final String endpoint = '/conversation-participants';

  /// Get all participants of a given conversation
  Future<List<ConversationParticipant>> getAll(int conversationId) async {
    final response = await _dio.get(
      endpoint,
      queryParameters: {'conversation_id': conversationId},
    );

    final data = response.data;
    if (data is List) {
      return data.map((e) => ConversationParticipant.fromJson(e)).toList();
    } else if (data is Map && data['data'] is List) {
      // handle case where backend uses pagination
      return (data['data'] as List)
          .map((e) => ConversationParticipant.fromJson(e))
          .toList();
    }
    throw Exception("Unexpected response format from $endpoint");
  }

  /// Add a participant to a conversation
  Future<ConversationParticipant> add(
    int conversationId,
    int userId, {
    String role = 'member',
  }) async {
    final response = await _dio.post(
      endpoint,
      data: {
        'conversation_id': conversationId,
        'user_id': userId,
        'role': role,
      },
    );
    return ConversationParticipant.fromJson(response.data);
  }

  /// Remove participant by participant row ID
  Future<void> remove(int id) async {
    await _dio.delete('$endpoint/$id');
  }
}
