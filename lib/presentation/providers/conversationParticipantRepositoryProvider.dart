import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sfrchat/data/models/conversation_participant.dart';
import 'package:sfrchat/data/repositories/controller/repo/conversation_participant_repository.dart';

// 1️⃣ Repository Provider
final conversationParticipantRepositoryProvider =
    Provider<ConversationParticipantRepository>((ref) {
      return ConversationParticipantRepository();
    });

// 2️⃣ StateNotifier for managing participants
class ConversationParticipantController
    extends StateNotifier<AsyncValue<List<ConversationParticipant>>> {
  final ConversationParticipantRepository _repository;

  ConversationParticipantController(this._repository)
    : super(const AsyncValue.loading());

  /// Load all participants for a conversation
  Future<void> loadParticipants(int conversationId) async {
    state = const AsyncValue.loading();
    try {
      final participants = await _repository.getAll(conversationId);
      state = AsyncValue.data(participants);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  /// Add a participant
  Future<void> addParticipant(
    int conversationId,
    int userId,
    String role,
  ) async {
    try {
      final newParticipant = await _repository.add(
        conversationId,
        userId,
        role: role,
      );
      state = state.whenData((list) => [...list, newParticipant]);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  /// Remove a participant by ID
  Future<void> removeParticipant(int participantId) async {
    try {
      await _repository.remove(participantId);
      state = state.whenData(
        (list) => list.where((p) => p.id != participantId).toList(),
      );
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}

// 3️⃣ Provider for the controller
final conversationParticipantControllerProvider = StateNotifierProvider.family<
  ConversationParticipantController,
  AsyncValue<List<ConversationParticipant>>,
  int
>((ref, conversationId) {
  final repo = ref.read(conversationParticipantRepositoryProvider);
  final controller = ConversationParticipantController(repo);
  controller.loadParticipants(conversationId); // Load immediately
  return controller;
});
