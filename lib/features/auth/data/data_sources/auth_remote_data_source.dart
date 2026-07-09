import 'package:dio/dio.dart';

import '../../../../core/errors/app_error.dart';
import '../dtos/login_request_dto.dart';
import '../dtos/login_response_dto.dart';

abstract interface class AuthRemoteDataSource {
  Future<LoginResponseDto> signIn(LoginRequestDto request);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  AuthRemoteDataSourceImpl(this._client);

  final Dio _client;

  static const _demoEmail = 'demo@hiddencorners.game';
  static const _demoPassword = 'password123';

  @override
  Future<LoginResponseDto> signIn(LoginRequestDto request) async {
    if (_client.options.baseUrl.isEmpty) {
      throw const AppError.network();
    }

    await Future<void>.delayed(const Duration(milliseconds: 900));

    if (request.email.trim().toLowerCase() != _demoEmail ||
        request.password != _demoPassword) {
      throw const AppError.unauthorized();
    }

    return LoginResponseDto(
      userId: 'demo-user',
      displayName: 'Cozy Explorer',
      email: request.email.trim().toLowerCase(),
      accessToken: 'demo-access-token',
      refreshToken: 'demo-refresh-token',
    );
  }
}
