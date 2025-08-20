import 'package:sfrchat/data/models/user.dart';
import 'package:sfrchat/data/repositories/controller/repo/user_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Repository Provider (singleton)
final userRepositoryProvider = Provider<UserRepository>((ref) {
  return UserRepository();
});

/// Controller (Notifier) for managing users list + search
class UserController extends StateNotifier<AsyncValue<List<User>>> {
  final UserRepository _repository;

  UserController(this._repository) : super(const AsyncValue.loading());

  Future<void> fetchUsers({String? query, int page = 1}) async {
    state = const AsyncValue.loading();
    try {
      final users = await _repository.getAll(query: query, page: page);
      state = AsyncValue.data(users);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}

/// Provider for UserController
final userControllerProvider =
    StateNotifierProvider<UserController, AsyncValue<List<User>>>((ref) {
      final repo = ref.watch(userRepositoryProvider);
      return UserController(repo);
    });

/// Provider for fetching single user by username
final userByUsernameProvider = FutureProvider.family<User, String>((
  ref,
  username,
) async {
  final repo = ref.watch(userRepositoryProvider);
  return repo.getByUsername(username);
});

/// Provider for updating user
final updateUserProvider = FutureProvider.family<User, Map<String, dynamic>>((
  ref,
  data,
) async {
  final repo = ref.watch(userRepositoryProvider);
  return repo.update(data);
});
