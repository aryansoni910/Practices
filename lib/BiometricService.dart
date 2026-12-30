
import 'package:flutter/services.dart';

class BiometricService {
  static const MethodChannel _channel =
  MethodChannel('com.example.app/biometric');

  static Future<String> checkBiometric() async {
    return await _channel.invokeMethod<String>(
      'checkBiometric',
    ) ??
        'not_available';
  }

  static Future<bool> authenticate() async {
    try {
      final result = await _channel.invokeMethod<String>(
        'authenticate',
      );

      return result == 'success';
    } on PlatformException catch (e) {
      print("Biometric Error: ${e.message}");
      return false;
    }
  }
}
