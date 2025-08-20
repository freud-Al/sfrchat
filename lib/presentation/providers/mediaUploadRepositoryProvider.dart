import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sfrchat/data/repositories/controller/repo/mediaUploadRepository.dart';

final mediaUploadRepositoryProvider = Provider<MediaUploadRepository>((ref) {
  return MediaUploadRepository();
});

/// State class for upload
class UploadState {
  final bool isLoading;
  final String? url;
  final double progress; // 0.0 - 1.0
  final String? error;

  UploadState({
    this.isLoading = false,
    this.url,
    this.progress = 0.0,
    this.error,
  });

  UploadState copyWith({
    bool? isLoading,
    String? url,
    double? progress,
    String? error,
  }) {
    return UploadState(
      isLoading: isLoading ?? this.isLoading,
      url: url ?? this.url,
      progress: progress ?? this.progress,
      error: error ?? this.error,
    );
  }
}

class MediaUploadController extends StateNotifier<UploadState> {
  final MediaUploadRepository _repository;

  MediaUploadController(this._repository) : super(UploadState());

  /// Upload a file and update state
  Future<void> uploadFile(String filePath) async {
    state = state.copyWith(isLoading: true, progress: 0.0, error: null);

    try {
      final url = await _repository.upload(
        filePath,
        onSendProgress: (sent, total) {
          if (total != 0) {
            state = state.copyWith(progress: sent / total);
          }
        },
      );

      state = state.copyWith(isLoading: false, url: url, progress: 1.0);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString(), progress: 0.0);
    }
  }

  /// Reset state
  void reset() {
    state = UploadState();
  }
}

final mediaUploadControllerProvider =
    StateNotifierProvider<MediaUploadController, UploadState>((ref) {
  final repo = ref.watch(mediaUploadRepositoryProvider);
  return MediaUploadController(repo);
});
