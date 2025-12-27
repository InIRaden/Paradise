import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ParentalProvider extends ChangeNotifier {
  static const String _parentalModeKey = 'parental_mode_enabled';
  static const String _parentPinKey = 'parent_pin';

  bool _isParentalModeEnabled = false;
  String? _parentPin;
  bool _isLoading = false;

  bool get isParentalModeEnabled => _isParentalModeEnabled;
  bool get hasPin => _parentPin != null && _parentPin!.isNotEmpty;
  bool get isLoading => _isLoading;

  ParentalProvider();

  Future<void> loadSettings() async {
    _isLoading = true;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    _isParentalModeEnabled = prefs.getBool(_parentalModeKey) ?? false;
    _parentPin = prefs.getString(_parentPinKey);

    _isLoading = false;
    notifyListeners();
  }

  Future<void> enableParentalMode(String pin) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_parentalModeKey, true);
    await prefs.setString(_parentPinKey, pin);

    _isParentalModeEnabled = true;
    _parentPin = pin;
    notifyListeners();
  }

  Future<void> disableParentalMode() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_parentalModeKey, false);
    await prefs.remove(_parentPinKey);

    _isParentalModeEnabled = false;
    _parentPin = null;
    notifyListeners();
  }

  bool verifyPin(String pin) {
    return _parentPin == pin;
  }

  Future<void> setPin(String pin) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_parentPinKey, pin);
    _parentPin = pin;
    notifyListeners();
  }

  Future<void> removePin() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_parentPinKey);
    await prefs.setBool(_parentalModeKey, false);
    _parentPin = null;
    _isParentalModeEnabled = false;
    notifyListeners();
  }

  Future<bool> changePin(String oldPin, String newPin) async {
    if (verifyPin(oldPin)) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_parentPinKey, newPin);
      _parentPin = newPin;
      notifyListeners();
      return true;
    }
    return false;
  }
}
