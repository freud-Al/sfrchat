import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/services/storage_service.dart';

final themeProvider = StateNotifierProvider<ThemeNotifier, bool>((ref) {
  return ThemeNotifier();
});

class ThemeNotifier extends StateNotifier<bool> {
  ThemeNotifier() : super(false) {
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    final isDark = await StorageService.getBool('isDarkMode') ?? false;
    state = isDark;
  }

  Future<void> toggleTheme() async {
    state = !state;
    await StorageService.setBool('isDarkMode', state);
  }
}
