import 'package:dio/dio.dart';
import 'package:sfrchat/core/services/api_client.dart';
import 'package:sfrchat/data/models/friend_request.dart';

class FriendRequestRepository {
  final Dio _dio = apiClient.client;

  Future<List<FriendRequest>> getAll() async {
    final response = await _dio.get('/friend-requests');
    return (response.data as List)
        .map((e) => FriendRequest.fromJson(e))
        .toList();
  }

  Future<FriendRequest> send(String username, {String? message}) async {
    final response = await _dio.post(
      '/friend-requests/$username',
      data: {'message': message},
    );
    return FriendRequest.fromJson(response.data);
  }

  Future<FriendRequest> accept(String username) async {
    final response = await _dio.put('/friend-requests/$username/accept');
    return FriendRequest.fromJson(response.data);
  }

  Future<FriendRequest> reject(String username) async {
    final response = await _dio.put('/friend-requests/$username/reject');
    return FriendRequest.fromJson(response.data);
  }

  Future<void> cancel(String username) async {
    await _dio.delete('/friend-requests/$username/cancel');
  }
}
