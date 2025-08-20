import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sfrchat/data/model/message_read_status.dart';
import 'package:sfrchat/data/repositories/controller/repo/message_read_status_repository.dart';

final messageReadStatusRepositoryProvider =
    Provider<MessageReadStatusRepository>((ref) {
      return MessageReadStatusRepository();
    });

class MessageReadStatusController
    extends StateNotifier<AsyncValue<List<MessageReadStatus>>> {
  final MessageReadStatusRepository _repository;
  final int messageId;

  MessageReadStatusController(this._repository, this.messageId)
    : super(const AsyncValue.loading()) {
    loadReadStatuses();
  }

  Future<void> loadReadStatuses() async {
    state = const AsyncValue.loading();
    try {
      final statuses = await _repository.getAll(messageId);
      state = AsyncValue.data(statuses);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> markAsRead(int conversationId) async {
    try {
      await _repository.markAsRead(conversationId);
      // Optionally refresh the statuses after marking as read
      await loadReadStatuses();
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
