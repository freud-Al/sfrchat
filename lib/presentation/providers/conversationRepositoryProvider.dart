import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sfrchat/data/models/conversation.dart';
import 'package:sfrchat/data/repositories/controller/repo/conversation_repository.dart';

// 1️⃣ Repository Provider
final conversationRepositoryProvider = Provider<ConversationRepository>((ref) {
  return ConversationRepository();
});

// 2️⃣ StateNotifier for Conversations
class ConversationController
    extends StateNotifier<AsyncValue<List<Conversation>>> {
  final ConversationRepository _repository;

  ConversationController(this._repository) : super(const AsyncValue.loading()) {
    loadConversations();
  }

  /// Load all conversations
  Future<void> loadConversations() async {
    state = const AsyncValue.loading();
    try {
      final conversations = await _repository.getAll();
      state = AsyncValue.data(conversations);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  /// Create a direct conversation
  Future<void> createDirect(String username) async {
    try {
      final newConversation = await _repository.createDirect(username);
      state = state.whenData((list) => [...list, newConversation]);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  /// Create a group conversation
  Future<void> createGroup(Map<String, dynamic> data) async {
    try {
      final newGroup = await _repository.createGroup(data);
      state = state.whenData((list) => [...list, newGroup]);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  /// Update conversation name
  Future<void> updateName(int id, String name) async {
    try {
      final updated = await _repository.updateName(id, name);
      state = state.whenData(
        (list) => list.map((c) => c.id == id ? updated : c).toList(),
      );
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  /// Update conversation avatar
  Future<void> updateAvatar(int id, String avatarUrl) async {
    try {
      final updated = await _repository.updateAvatar(id, avatarUrl);
      state = state.whenData(
        (list) => list.map((c) => c.id == id ? updated : c).toList(),
      );
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  /// Leave a conversation
  Future<void> leave(int id) async {
    try {
      await _repository.leave(id);
      state = state.whenData((list) => list.where((c) => c.id != id).toList());
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  /// Delete a conversation
  Future<void> delete(int id) async {
    try {
      await _repository.delete(id);
      state = state.whenData((list) => list.where((c) => c.id != id).toList());
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}

// 3️⃣ Provider for the controller
final conversationControllerProvider = StateNotifierProvider<
  ConversationController,
  AsyncValue<List<Conversation>>
>((ref) {
  final repo = ref.read(conversationRepositoryProvider);
  return ConversationController(repo);
});
