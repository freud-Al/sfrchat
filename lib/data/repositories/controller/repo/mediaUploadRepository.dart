import 'package:dio/dio.dart';
import 'package:sfrchat/core/services/api_client.dart';

class MediaUploadRepository {
  final Dio _dio = apiClient.client;

  /// Add an optional callback for upload progress
  Future<String> upload(
    String filePath, {
    void Function(int sent, int total)? onSendProgress,
  }) async {
    final formData = FormData.fromMap({
      'file': await MultipartFile.fromFile(filePath),
    });

    final response = await _dio.post(
      '/upload',
      data: formData,
      onSendProgress: onSendProgress, // <-- pass it here
    );

    return response.data['url']; // assuming API returns uploaded file URL
  }
}
