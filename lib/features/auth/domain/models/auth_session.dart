import 'package:json_annotation/json_annotation.dart';

part 'auth_session.g.dart';

@JsonSerializable()
class AuthSession {
  const AuthSession({
    required this.userId,
    required this.displayName,
    required this.email,
    required this.accessToken,
    required this.refreshToken,
  });

  factory AuthSession.fromJson(Map<String, dynamic> json) {
    return _$AuthSessionFromJson(json);
  }

  final String userId;
  final String displayName;
  final String email;
  final String accessToken;
  final String refreshToken;

  Map<String, dynamic> toJson() => _$AuthSessionToJson(this);

  AuthSession copyWith({
    String? userId,
    String? displayName,
    String? email,
    String? accessToken,
    String? refreshToken,
  }) {
    return AuthSession(
      userId: userId ?? this.userId,
      displayName: displayName ?? this.displayName,
      email: email ?? this.email,
      accessToken: accessToken ?? this.accessToken,
      refreshToken: refreshToken ?? this.refreshToken,
    );
  }
}
