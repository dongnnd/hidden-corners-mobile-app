import '../../domain/models/auth_session.dart';
import '../dtos/login_response_dto.dart';

extension LoginResponseDtoMapper on LoginResponseDto {
  AuthSession toDomain() {
    return AuthSession(
      userId: userId,
      displayName: displayName,
      email: email,
      accessToken: accessToken,
      refreshToken: refreshToken,
    );
  }
}
