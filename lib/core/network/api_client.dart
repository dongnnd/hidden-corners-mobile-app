import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/config/app_providers.dart';
import '../storage/secure_storage_service.dart';
import '../storage/storage_keys.dart';

final apiClientProvider = Provider<Dio>((ref) {
  final flavorConfig = ref.watch(appFlavorConfigProvider);

  final dio = Dio(
    BaseOptions(
      baseUrl: flavorConfig.apiBaseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      headers: const {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
    ),
  );

  dio.interceptors.add(
    _AuthTokenInterceptor(
      readAccessToken: () async {
        return ref
            .read(secureStorageServiceProvider)
            .read(StorageKeys.accessToken);
      },
    ),
  );

  if (flavorConfig.enableLogging && kDebugMode) {
    dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true));
  }

  return dio;
});

class _AuthTokenInterceptor extends QueuedInterceptor {
  _AuthTokenInterceptor({required this.readAccessToken});

  final Future<String?> Function() readAccessToken;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await readAccessToken();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    handler.next(options);
  }
}
