import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sfrchat/data/repositories/controller/repo/user_repository.dart';
import '../../data/models/user.dart';

final userRepositoryProvider = Provider<UserRepository>((ref) {
  return UserRepository();
});

class UserNotifier extends StateNotifier<AsyncValue<User?>> {
  final UserRepository _repository;

  UserNotifier(this._repository) : super(const AsyncValue.data(null));

  Future<void> updateProfile(Map<String, dynamic> data) async {
    state = const AsyncValue.loading();
    try {
      final updatedUser = await _repository.update(data);
      state = AsyncValue.data(updatedUser);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<List<User>> searchUsers(String query, {int page = 1}) async {
    try {
      return await _repository.getAll(query: query, page: page);
    } catch (e) {
      throw Exception('Failed to search users: $e');
    }
  }

  Future<User> getUserByUsername(String username) async {
    try {
      return await _repository.getByUsername(username);
    } catch (e) {
      throw Exception('Failed to get user: $e');
    }
  }
}

final userProvider = StateNotifierProvider<UserNotifier, AsyncValue<User?>>((
  ref,
) {
  final repository = ref.watch(userRepositoryProvider);
  return UserNotifier(repository);
});
