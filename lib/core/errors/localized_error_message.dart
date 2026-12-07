import 'package:material_ui/material_ui.dart';
import 'package:movify/l10n/app_localizations.dart';

/// Maps known [Failure.errorMessage] strings to localized UI text, falling back
/// to [message] for dynamic server or Firebase error messages.
String localizedErrorMessage(BuildContext context, String message) {
  final l10n = AppLocalizations.of(context)!;

  return switch (message) {
    'The request was cancelled. Please try again.' =>
      l10n.errorRequestCancelled,
    'Connection timed out. Please try again.' => l10n.errorConnectionTimeout,
    'Request timed out while sending. Please try again.' =>
      l10n.errorSendTimeout,
    'Server took too long to respond. Please try again.' =>
      l10n.errorReceiveTimeout,
    'Could not verify secure connection. Please try again.' =>
      l10n.errorBadCertificate,
    'No internet connection. Please try again.' => l10n.errorNoInternet,
    'Something went wrong. Please try again.' => l10n.errorSomethingWentWrong,
    'Server error. Please try again later.' => l10n.errorServer,
    'Content not found. Please try again.' => l10n.errorContentNotFound,
    'Please use a sign-in method to continue.' => l10n.errorAuthMethodRequired,
    'Password is too weak.' => l10n.errorWeakPassword,
    'An account already exists for that email.' => l10n.errorEmailInUse,
    'No user found for that email.' => l10n.errorUserNotFound,
    'Wrong password provided for that user.' => l10n.errorWrongPassword,
    'Authentication failed. Please try again.' => l10n.errorAuthFailed,
    _ => message,
  };
}
