import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:movify/core/errors/expections.dart';

abstract class Failure extends Equatable {
  final String errorMessage;

  const Failure({required this.errorMessage});

  @override
  List<Object?> get props => [errorMessage];
}

class ServerFailure extends Failure {
  const ServerFailure({required super.errorMessage});

  factory ServerFailure.fromDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.cancel:
        return const ServerFailure(
          errorMessage: 'The request was cancelled. Please try again.',
        );
      case DioExceptionType.connectionTimeout:
        return const ServerFailure(
          errorMessage: 'Connection timed out. Please try again.',
        );
      case DioExceptionType.sendTimeout:
        return const ServerFailure(
          errorMessage: 'Request timed out while sending. Please try again.',
        );
      case DioExceptionType.receiveTimeout:
        return const ServerFailure(
          errorMessage: 'Server took too long to respond. Please try again.',
        );
      case DioExceptionType.badCertificate:
        return const ServerFailure(
          errorMessage: 'Could not verify secure connection. Please try again.',
        );
      case DioExceptionType.badResponse:
        return ServerFailure.fromResponse(
          e.response?.statusCode,
          e.response?.data,
        );
      case DioExceptionType.connectionError:
        return const ServerFailure(
          errorMessage: 'No internet connection. Please try again.',
        );
      case DioExceptionType.unknown:
      case DioExceptionType.transformTimeout:
        return const ServerFailure(
          errorMessage: 'Something went wrong. Please try again.',
        );
    }
  }

  factory ServerFailure.fromResponse(int? statusCode, dynamic response) {
    if (statusCode != null && statusCode >= 500) {
      return const ServerFailure(
        errorMessage: 'Server error. Please try again later.',
      );
    }
    if (statusCode == 404) {
      return const ServerFailure(
        errorMessage: 'Content not found. Please try again.',
      );
    }
    if (statusCode == 400 || statusCode == 401 || statusCode == 403) {
      final message = response is Map ? response['status_message'] : null;
      if (message is String && message.isNotEmpty) {
        return ServerFailure(errorMessage: message);
      }
    }

    return const ServerFailure(
      errorMessage: 'Something went wrong. Please try again.',
    );
  }
}

class FireBaseFailure extends Failure {
  const FireBaseFailure({required super.errorMessage});

  factory FireBaseFailure.fromAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case '':
        return const FireBaseFailure(
          errorMessage: 'Please use a sign-in method to continue.',
        );
      case 'weak-password':
        return const FireBaseFailure(errorMessage: 'Password is too weak.');
      case 'email-already-in-use':
        return const FireBaseFailure(
          errorMessage: 'An account already exists for that email.',
        );
      case 'user-not-found':
        return const FireBaseFailure(
          errorMessage: 'No user found for that email.',
        );
      case 'wrong-password':
        return const FireBaseFailure(
          errorMessage: 'Wrong password provided for that user.',
        );
      default:
        return FireBaseFailure(
          errorMessage: e.message ?? 'Authentication failed. Please try again.',
        );
    }
  }
}

class CacheFailure extends Failure {
  const CacheFailure({required super.errorMessage});

  // Optional: Create from CacheException
  factory CacheFailure.fromException(CacheException e) =>
      CacheFailure(errorMessage: e.message);
}

class CancelledFailure extends Failure {
  const CancelledFailure() : super(errorMessage: 'cancelled');
}
