import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;

  const Failure(this.message);

  @override
  List<Object?> get props => [message];
}

// Server Failures
class ServerFailure extends Failure {
  const ServerFailure(super.message);
}

// Network Failures
class NetworkFailure extends Failure {
  const NetworkFailure(super.message);
}

// Cache Failures
class CacheFailure extends Failure {
  const CacheFailure(super.message);
}

// Validation Failures
class ValidationFailure extends Failure {
  final Map<String, String>? fieldErrors;

  const ValidationFailure(super.message, {this.fieldErrors});

  @override
  List<Object?> get props => [message, fieldErrors];
}

// Authentication Failures
class AuthFailure extends Failure {
  const AuthFailure(super.message);
}

// Not Found Failures
class NotFoundFailure extends Failure {
  const NotFoundFailure(super.message);
}

// Unauthorized Failures
class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure(super.message);
}

// Forbidden Failures
class ForbiddenFailure extends Failure {
  const ForbiddenFailure(super.message);
}

// Conflict Failures
class ConflictFailure extends Failure {
  const ConflictFailure(super.message);
}

// Unknown Failures
class UnknownFailure extends Failure {
  const UnknownFailure(super.message);
}
