sealed class AppError implements Exception {
  const AppError({this.message});

  const factory AppError.network({String? message}) = NetworkAppError;
  const factory AppError.unauthorized({String? message}) = UnauthorizedAppError;
  const factory AppError.storage({String? message}) = StorageAppError;
  const factory AppError.firebase({String? message}) = FirebaseAppError;
  const factory AppError.unknown({String? message}) = UnknownAppError;

  final String? message;
}

final class NetworkAppError extends AppError {
  const NetworkAppError({super.message});
}

final class UnauthorizedAppError extends AppError {
  const UnauthorizedAppError({super.message});
}

final class StorageAppError extends AppError {
  const StorageAppError({super.message});
}

final class FirebaseAppError extends AppError {
  const FirebaseAppError({super.message});
}

final class UnknownAppError extends AppError {
  const UnknownAppError({super.message});
}
