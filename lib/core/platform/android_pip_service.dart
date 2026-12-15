import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Bridges Android's native Picture-in-Picture API (`com.rami.movify/pip`).
class AndroidPipService {
  AndroidPipService._() {
    _channel.setMethodCallHandler(_handleMethodCall);
  }

  static final AndroidPipService instance = AndroidPipService._();

  static const MethodChannel _channel = MethodChannel('com.rami.movify/pip');

  /// Whether the app is currently displayed in Android system PiP mode.
  final ValueNotifier<bool> isInPip = ValueNotifier<bool>(false);

  Future<void> _handleMethodCall(MethodCall call) async {
    if (call.method == 'onPipChanged') {
      isInPip.value = call.arguments == true;
    }
  }

  /// Returns `true` on Android 8.0+ devices that support system PiP.
  Future<bool> isSupported() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
      return false;
    }
    try {
      return await _channel.invokeMethod<bool>('isPipSupported') ?? false;
    } on PlatformException {
      return false;
    }
  }

  /// Enters Android system PiP mode with a 16:9 aspect ratio.
  Future<bool> enterPip() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
      return false;
    }
    try {
      return await _channel.invokeMethod<bool>('enterPip') ?? false;
    } on PlatformException {
      return false;
    }
  }
}
