import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:movify/core/errors/expections.dart';
import 'package:movify/core/errors/failure.dart';
import 'package:movify/features/auth/data/data_sources/remote/auth_remote_data_source.dart';
import 'package:movify/features/auth/data/models/user_model.dart';

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final FirebaseAuth firebaseAuth;
  final GoogleSignIn googleSignIn;
  final FirebaseFirestore firestore;

  AuthRemoteDataSourceImpl({
    required this.firebaseAuth,
    required this.googleSignIn,
    required this.firestore,
  });

  @override
  Future<UserModel?> getCurrentUser() async {
    try {
      // Await authStateChanges().first to ensure the Firebase SDK has
      // finished restoring the session from local storage on app boot.
      // This prevents the race condition where currentUser is null immediately after initializeApp.
      final user = await firebaseAuth.authStateChanges().first;
      if (user == null) {
        return null;
      }
      return UserModel.fromFirebaseUser(user);
    } on FirebaseAuthException catch (e) {
      throw ServerFailure(
        errorMessage: e.message ?? 'Failed to get current user',
      );
    }
  }

  Future<OAuthCredential> _authenticateWithGoogle() async {
    final googleUser = await googleSignIn.authenticate(
      scopeHint: const ['email', 'profile'],
    );
    return GoogleAuthProvider.credential(
      idToken: googleUser.authentication.idToken,
    );
  }

  @override
  Future<UserModel> signInWithGoogle() async {
    try {
      final credential = await _authenticateWithGoogle();
      final userCredential = await firebaseAuth.signInWithCredential(
        credential,
      );
      final user = userCredential.user;
      if (user == null) {
        throw const ServerFailure(errorMessage: 'Google sign in failed');
      }
      return UserModel.fromFirebaseUser(user);
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled ||
          e.code == GoogleSignInExceptionCode.interrupted) {
        throw CancelledException(e.description ?? '');
      }
      throw ServerFailure(
        errorMessage: e.description ?? 'Google sign in failed',
      );
    } on FirebaseAuthException catch (e) {
      throw ServerFailure(errorMessage: e.message ?? 'An error occurred');
    } on CancelledException catch (e) {
      throw CancelledException(e.message);
    } catch (e) {
      throw ServerFailure(errorMessage: e.toString());
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await Future.wait([firebaseAuth.signOut(), googleSignIn.signOut()]);
    } on FirebaseAuthException catch (e) {
      throw ServerFailure(errorMessage: e.message ?? 'An error occurred');
    } catch (e) {
      throw ServerFailure(errorMessage: e.toString());
    }
  }

  @override
  Future<void> deleteUserAccount() async {
    try {
      final user = firebaseAuth.currentUser;
      if (user != null) {
        // 1. Delete all Firestore data (Favorites) first
        final userDocRef = firestore.collection('users').doc(user.uid);
        final favoritesRef = userDocRef.collection('favorites');

        final snapshots = await favoritesRef.get();
        final batch = firestore.batch();
        for (final doc in snapshots.docs) {
          batch.delete(doc.reference);
        }
        // Also delete the parent user document itself
        batch.delete(userDocRef);
        await batch.commit();

        // 2. Finally, delete the Firebase Auth account
        try {
          await user.delete();
        } on FirebaseAuthException catch (e) {
          if (e.code == 'requires-recent-login') {
            try {
              final credential = await _authenticateWithGoogle();
              await user.reauthenticateWithCredential(credential);
              await user.delete(); // Try deleting again after re-auth
            } on GoogleSignInException catch (signInError) {
              if (signInError.code == GoogleSignInExceptionCode.canceled ||
                  signInError.code == GoogleSignInExceptionCode.interrupted) {
                throw const ServerFailure(
                  errorMessage:
                      'Re-authentication is required to delete your account. Please try logging in again.',
                );
              }
              throw ServerFailure(
                errorMessage:
                    signInError.description ??
                    'Google re-authentication failed',
              );
            }
          } else {
            rethrow;
          }
        }
      }
    } on FirebaseAuthException catch (e) {
      throw ServerFailure(errorMessage: e.message ?? 'An error occurred');
    } catch (e) {
      throw ServerFailure(errorMessage: e.toString());
    }
  }
}
