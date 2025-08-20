import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sfrchat/data/models/friend_request.dart';
import 'package:sfrchat/data/repositories/controller/repo/friend_request_repository.dart';

// Repository provider
final friendRequestRepositoryProvider = Provider<FriendRequestRepository>((
  ref,
) {
  return FriendRequestRepository();
});

// Controller
class FriendRequestController
    extends StateNotifier<AsyncValue<List<FriendRequest>>> {
  final FriendRequestRepository _repository;

  FriendRequestController(this._repository)
    : super(const AsyncValue.loading()) {
    loadRequests();
  }

  /// Load all friend requests (incoming & outgoing)
  Future<void> loadRequests() async {
    state = const AsyncValue.loading();
    try {
      final requests = await _repository.getAll();
      state = AsyncValue.data(requests);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  /// Send a friend request
  Future<void> send(String username, {String? message}) async {
    try {
      final request = await _repository.send(username, message: message);
      state = state.whenData((list) => [...list, request]);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  /// Accept a friend request
  Future<void> accept(String username) async {
    try {
      final updated = await _repository.accept(username);
      state = state.whenData((list) {
        return list.map((r) {
          // Match by sender's username
          if (r.sender?.username == username) {
            return updated;
          }
          return r;
        }).toList();
      });
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  /// Reject a friend request
  Future<void> reject(String username) async {
    try {
      final updated = await _repository.reject(username);
      state = state.whenData((list) {
        return list.map((r) {
          if (r.sender?.username == username) {
            return updated;
          }
          return r;
        }).toList();
      });
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  /// Cancel a sent friend request
  Future<void> cancel(String username) async {
    try {
      await _repository.cancel(username);
      state = state.whenData((list) {
        return list.where((r) => r.recipient?.username != username).toList();
      });
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}

// Provider for the controller
final friendRequestControllerProvider = StateNotifierProvider<
  FriendRequestController,
  AsyncValue<List<FriendRequest>>
>((ref) {
  final repo = ref.read(friendRequestRepositoryProvider);
  return FriendRequestController(repo);
});
