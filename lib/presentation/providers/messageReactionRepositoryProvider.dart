import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sfrchat/data/model/message_reaction.dart';
import 'package:sfrchat/data/repositories/controller/repo/message_reaction_repository.dart';

final messageReactionRepositoryProvider = Provider<MessageReactionRepository>((
  ref,
) {
  return MessageReactionRepository();
});

class MessageReactionController
    extends StateNotifier<AsyncValue<List<MessageReaction>>> {
  final MessageReactionRepository _repository;
  final int messageId;

  MessageReactionController(this._repository, this.messageId)
    : super(const AsyncValue.loading()) {
    loadReactions();
  }

  Future<void> loadReactions() async {
    state = const AsyncValue.loading();
    try {
      final reactions = await _repository.getAll(messageId);
      state = AsyncValue.data(reactions);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> addReaction(String emoji) async {
    try {
      final reaction = await _repository.create(messageId, emoji);
      state = state.whenData((reactions) => [...reactions, reaction]);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> removeReaction(String emoji) async {
    try {
      await _repository.delete(messageId, emoji);
      state = state.whenData(
        (reactions) => reactions.where((r) => r.emoji != emoji).toList(),
      );
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
