import 'package:dio/dio.dart';

import '../../../../core/errors/app_error.dart';
import '../../domain/models/auth_session.dart';
import '../../domain/repositories/auth_repository.dart';
import '../data_sources/auth_local_data_source.dart';
import '../data_sources/auth_remote_data_source.dart';
import '../dtos/login_request_dto.dart';
import '../mappers/auth_session_mapper.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  @override
  Future<AuthSession> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final response = await remoteDataSource.signIn(
        LoginRequestDto(email: email, password: password),
      );
      await localDataSource.persistSession(response);
      return response.toDomain();
    } on AppError {
      rethrow;
    } on DioException catch (error) {
      throw AppError.network(message: error.message);
    } catch (error) {
      throw AppError.unknown(message: error.toString());
    }
  }

  @override
  Future<AuthSession?> readSession() async {
    try {
      final response = await localDataSource.readSession();
      return response?.toDomain();
    } on AppError {
      rethrow;
    } catch (error) {
      throw AppError.unknown(message: error.toString());
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await localDataSource.clearSession();
    } on AppError {
      rethrow;
    } catch (error) {
      throw AppError.unknown(message: error.toString());
    }
  }
}
