import 'package:flutter/material.dart';
import '../../data/models/user_model.dart';

enum AuthState { initial, loading, authenticated, unauthenticated, error }

class AuthProvider extends ChangeNotifier {
  AuthState _state = AuthState.initial;
  UserModel? _user;
  String? _errorMessage;
  bool _isOtpVerified = false;

  AuthState get state => _state;
  UserModel? get user => _user;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _state == AuthState.authenticated;
  bool get isOtpVerified => _isOtpVerified;

  // Simulated user for demo
  final _demoUser = UserModel(
    id: '1',
    fullName: 'Ahmad Zikri',
    email: 'ahmad@example.com',
    phoneNumber: '+6281234567890',
    joinedAt: DateTime.now().subtract(const Duration(days: 30)),
    totalDetections: 156,
    activeDays: 25,
    isParentalModeEnabled: false,
  );

  Future<void> checkAuthStatus() async {
    _state = AuthState.loading;
    notifyListeners();

    // Simulate checking auth status
    await Future.delayed(const Duration(seconds: 2));

    _state = AuthState.unauthenticated;
    notifyListeners();
  }

  Future<bool> login(String email, String password) async {
    _state = AuthState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      // Demo validation
      if (email == 'demo@paradise.com' && password == '123456') {
        _user = _demoUser;
        _state = AuthState.authenticated;
        notifyListeners();
        return true;
      } else if (email.isNotEmpty && password.length >= 6) {
        _user = _demoUser.copyWith(email: email);
        _state = AuthState.authenticated;
        notifyListeners();
        return true;
      } else {
        _errorMessage = 'Email atau password salah';
        _state = AuthState.error;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = 'Terjadi kesalahan. Silakan coba lagi.';
      _state = AuthState.error;
      notifyListeners();
      return false;
    }
  }

  Future<bool> register(
    String fullName,
    String email,
    String phone,
    String password,
  ) async {
    _state = AuthState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      // Registration success - need OTP verification
      _isOtpVerified = false;
      _state = AuthState.unauthenticated;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Terjadi kesalahan saat registrasi.';
      _state = AuthState.error;
      notifyListeners();
      return false;
    }
  }

  Future<bool> verifyOtp(String otp) async {
    _state = AuthState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      // Demo: accept any 6-digit OTP
      if (otp.length == 6) {
        _isOtpVerified = true;
        _user = _demoUser;
        _state = AuthState.authenticated;
        notifyListeners();
        return true;
      } else {
        _errorMessage = 'Kode OTP tidak valid';
        _state = AuthState.error;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = 'Terjadi kesalahan. Silakan coba lagi.';
      _state = AuthState.error;
      notifyListeners();
      return false;
    }
  }

  Future<bool> sendPasswordResetEmail(String email) async {
    _state = AuthState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      _state = AuthState.unauthenticated;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Terjadi kesalahan. Silakan coba lagi.';
      _state = AuthState.error;
      notifyListeners();
      return false;
    }
  }

  Future<bool> resendOtp(String email) async {
    // Simulate resending OTP
    await Future.delayed(const Duration(seconds: 1));
    return true;
  }

  Future<void> logout() async {
    _state = AuthState.loading;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 500));

    _user = null;
    _isOtpVerified = false;
    _state = AuthState.unauthenticated;
    notifyListeners();
  }

  Future<void> updateProfile(String fullName, String? phone) async {
    if (_user != null) {
      _user = _user!.copyWith(fullName: fullName, phoneNumber: phone);
      notifyListeners();
    }
  }

  void clearError() {
    _errorMessage = null;
    if (_state == AuthState.error) {
      _state = AuthState.unauthenticated;
    }
    notifyListeners();
  }
}
