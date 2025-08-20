import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sfrchat/data/model/message.dart';
import 'package:sfrchat/data/repositories/controller/repo/message_repository.dart';

final messageRepositoryProvider = Provider<MessageRepository>((ref) {
  return MessageRepository();
});

class MessageController extends StateNotifier<AsyncValue<List<Message>>> {
  final MessageRepository _repository;
  final int conversationId;

  MessageController(this._repository, this.conversationId)
    : super(const AsyncValue.loading()) {
    loadMessages();
  }

  Future<void> loadMessages({int page = 1}) async {
    state = const AsyncValue.loading();
    try {
      final messages = await _repository.getMessages(
        conversationId,
        page: page,
      );
      state = AsyncValue.data(messages);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> sendMessage({
    String? content,
    List<Map<String, dynamic>>? attachments,
    int? replyTo,
  }) async {
    try {
      final newMessage = await _repository.sendMessage(
        conversationId: conversationId,
        content: content,
        attachments: attachments,
        replyTo: replyTo,
      );
      state = state.whenData((messages) => [newMessage, ...messages]);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> editMessage(int messageId, String content) async {
    try {
      final updated = await _repository.editMessage(
        messageId: messageId,
        content: content,
      );
      state = state.whenData(
        (messages) =>
            messages.map((m) => m.id == messageId ? updated : m).toList(),
      );
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> deleteMessage(int messageId) async {
    try {
      await _repository.deleteMessage(messageId);
      state = state.whenData(
        (messages) => messages.where((m) => m.id != messageId).toList(),
      );
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> react(int messageId, String emoji) async {
    try {
      await _repository.react(messageId: messageId, emoji: emoji);
      // Optional: you can update local message reactions here
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> unreact(int messageId, String emoji) async {
    try {
      await _repository.unreact(messageId: messageId, emoji: emoji);
      // Optional: update local reactions
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
