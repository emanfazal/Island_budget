import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';

class BiometricProvider extends ChangeNotifier {
  final LocalAuthentication _auth = LocalAuthentication();

  // State variables
  bool _isLoading = true;
  bool _isAuthenticating = false;
  bool _hasFaceId = false;
  bool _hasFingerprint = false;
  bool _hasScreenLock = false;
  String _detectedSecurityType = 'None';

  // Getters
  bool get isLoading => _isLoading;
  bool get isAuthenticating => _isAuthenticating;
  bool get hasFaceId => _hasFaceId;
  bool get hasFingerprint => _hasFingerprint;
  bool get hasScreenLock => _hasScreenLock;
  String get detectedSecurityType => _detectedSecurityType;

  // Constructor
  BiometricProvider() {
    _init();
  }

  Future<void> _init() async {
    await checkSecurityFeatures();
  }

  Future<void> checkSecurityFeatures() async {
    try {
      // Get available biometrics
      final availableBiometrics = await _auth.getAvailableBiometrics();

      // Check for specific biometric types
      _hasFaceId = availableBiometrics.contains(BiometricType.face);
      _hasFingerprint = availableBiometrics.contains(BiometricType.fingerprint);

      // Check if device has screen lock
      _hasScreenLock = await _checkDeviceScreenLock();

      // Determine security type
      if (_hasFaceId) {
        _detectedSecurityType = 'Face ID';
      } else if (_hasFingerprint) {
        _detectedSecurityType = 'Fingerprint';
      } else if (_hasScreenLock) {
        _detectedSecurityType = 'Device PIN';
      } else {
        _detectedSecurityType = 'None';
      }

      _isLoading = false;
      notifyListeners();
    } on PlatformException catch (e) {
      developer.log('Error checking security: ${e.code}');
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> _checkDeviceScreenLock() async {
    try {
      return await _auth.canCheckBiometrics || await _auth.isDeviceSupported();
    } catch (e) {
      return false;
    }
  }

  Future<bool> authenticate() async {
    if (_isAuthenticating) return false;

    _isAuthenticating = true;
    notifyListeners();

    try {
      final authenticated = await _auth.authenticate(
        localizedReason: 'Authenticate to access Spender',
      );

      _isAuthenticating = false;
      notifyListeners();

      return authenticated;
    } on PlatformException {
      _isAuthenticating = false;
      notifyListeners();
      return false;
    } catch (e) {
      _isAuthenticating = false;
      notifyListeners();
      return false;
    }
  }

  bool get hasAnySecurity => _hasFaceId || _hasFingerprint || _hasScreenLock;
}
