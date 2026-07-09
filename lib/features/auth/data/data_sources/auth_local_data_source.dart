import 'dart:convert';

import '../../../../core/errors/app_error.dart';
import '../../../../core/storage/preferences_service.dart';
import '../../../../core/storage/secure_storage_service.dart';
import '../../../../core/storage/storage_keys.dart';
import '../dtos/login_response_dto.dart';

abstract interface class AuthLocalDataSource {
  Future<void> persistSession(LoginResponseDto response);

  Future<LoginResponseDto?> readSession();

  Future<void> clearSession();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  AuthLocalDataSourceImpl({
    required this.secureStorageService,
    required this.preferencesService,
  });

  final SecureStorageService secureStorageService;
  final PreferencesService preferencesService;

  @override
  Future<void> persistSession(LoginResponseDto response) async {
    try {
      await secureStorageService.write(
        StorageKeys.authSession,
        jsonEncode(response.toJson()),
      );
      await secureStorageService.write(
        StorageKeys.accessToken,
        response.accessToken,
      );
      await secureStorageService.write(
        StorageKeys.refreshToken,
        response.refreshToken,
      );
      await preferencesService.setString(
        StorageKeys.lastUsedEmail,
        response.email,
      );
    } catch (error) {
      throw AppError.storage(message: error.toString());
    }
  }

  @override
  Future<LoginResponseDto?> readSession() async {
    try {
      final rawSession = await secureStorageService.read(
        StorageKeys.authSession,
      );
      if (rawSession == null || rawSession.isEmpty) {
        return null;
      }

      return LoginResponseDto.fromJson(
        jsonDecode(rawSession) as Map<String, dynamic>,
      );
    } catch (error) {
      throw AppError.storage(message: error.toString());
    }
  }

  @override
  Future<void> clearSession() async {
    try {
      await secureStorageService.delete(StorageKeys.authSession);
      await secureStorageService.delete(StorageKeys.accessToken);
      await secureStorageService.delete(StorageKeys.refreshToken);
    } catch (error) {
      throw AppError.storage(message: error.toString());
    }
  }
}
