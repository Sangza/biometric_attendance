import 'package:local_auth/local_auth.dart';
import 'package:flutter/services.dart';

class BiometricService {
  static final LocalAuthentication _localAuth = LocalAuthentication();

  static Future<bool> isBiometricAvailable() async {
    try {
      final isAvailable = await _localAuth.canCheckBiometrics;
      final isDeviceSupported = await _localAuth.isDeviceSupported();
      return isAvailable && isDeviceSupported;
    } on PlatformException catch (e) {
      print('Error checking biometric availability: $e');
      return false;
    }
  }

  static Future<List<BiometricType>> getAvailableBiometrics() async {
    try {
      return await _localAuth.getAvailableBiometrics();
    } on PlatformException catch (e) {
      print('Error getting available biometrics: $e');
      return [];
    }
  }

  static Future<bool> authenticate(String reason) async {
    try {
      final isAvailable = await isBiometricAvailable();
      if (!isAvailable) {
        // For demo purposes, simulate successful authentication
        // In production, this would require actual biometric hardware
        await Future.delayed(const Duration(seconds: 2));
        return true;
      }

      return await _localAuth.authenticate(
        localizedReason: reason,
        options: const AuthenticationOptions(
          biometricOnly: true,
          stickyAuth: true,
        ),
      );
    } on PlatformException catch (e) {
      print('Error during authentication: $e');
      return false;
    }
  }

  static Future<void> registerBiometric(String userId) async {
    try {
      // In a real app, this would register the user's biometric template
      // For demo purposes, we'll just simulate the process
      await Future.delayed(const Duration(seconds: 1));
      print('Biometric registered for user: $userId');
    } catch (e) {
      print('Error registering biometric: $e');
      rethrow;
    }
  }

  static Future<bool> verifyBiometric(String userId) async {
    try {
      // In a real app, this would verify against the stored template
      // For demo purposes, we'll simulate the verification
      await Future.delayed(const Duration(seconds: 1));
      return true;
    } catch (e) {
      print('Error verifying biometric: $e');
      return false;
    }
  }
}
