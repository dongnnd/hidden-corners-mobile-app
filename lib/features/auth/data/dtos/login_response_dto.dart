import 'package:json_annotation/json_annotation.dart';

part 'login_response_dto.g.dart';

@JsonSerializable()
class LoginResponseDto {
  const LoginResponseDto({
    required this.userId,
    required this.displayName,
    required this.email,
    required this.accessToken,
    required this.refreshToken,
  });

  factory LoginResponseDto.fromJson(Map<String, dynamic> json) {
    return _$LoginResponseDtoFromJson(json);
  }

  final String userId;
  final String displayName;
  final String email;
  final String accessToken;
  final String refreshToken;

  Map<String, dynamic> toJson() => _$LoginResponseDtoToJson(this);
}
