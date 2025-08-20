import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sfrchat/data/model/contact.dart';
import 'package:sfrchat/data/repositories/controller/repo/contact_repository.dart';

/// Repo provider
final contactRepositoryProvider = Provider<ContactRepository>((ref) {
  return ContactRepository();
});

/// Controller provider
final contactControllerProvider =
    StateNotifierProvider<ContactController, AsyncValue<List<Contact>>>((ref) {
  final repo = ref.watch(contactRepositoryProvider);
  return ContactController(repo);
});

class ContactController extends StateNotifier<AsyncValue<List<Contact>>> {
  final ContactRepository _repository;

  ContactController(this._repository) : super(const AsyncValue.loading()) {
    loadContacts();
  }

  Future<void> loadContacts() async {
    state = const AsyncValue.loading();
    try {
      final contacts = await _repository.getAll();
      state = AsyncValue.data(contacts);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  /// Update nickname by username on the server,
  /// then replace the local item by **id** from the updated object.
  Future<void> updateNickname(String username, String nickname) async {
    try {
      final updated = await _repository.updateNickname(username, nickname);
      state = state.whenData((contacts) {
        return contacts
            .map((c) => c.id == updated.id ? updated : c)
            .toList();
      });
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  /// Remove contact by username on the server,
  /// then **reload** to avoid relying on username locally.
  Future<void> remove(String username) async {
    try {
      await _repository.remove(username);
      await loadContacts(); // safest + consistent with backend truth
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
