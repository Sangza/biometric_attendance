import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider extends ChangeNotifier {
  bool _isAuthenticated = false;
  String? _lecturerName;
  String? _lecturerId;

  bool get isAuthenticated => _isAuthenticated;
  String? get lecturerName => _lecturerName;
  String? get lecturerId => _lecturerId;

  AuthProvider() {
    _loadAuthState();
  }

  Future<void> _loadAuthState() async {
    final prefs = await SharedPreferences.getInstance();
    _isAuthenticated = prefs.getBool('isAuthenticated') ?? false;
    _lecturerName = prefs.getString('lecturerName');
    _lecturerId = prefs.getString('lecturerId');
    notifyListeners();
  }

  Future<bool> login(String username, String password) async {
    // Simple authentication - in production, use proper authentication
    if (username == 'admin' && password == 'admin123') {
      _isAuthenticated = true;
      _lecturerName = 'Admin Lecturer';
      _lecturerId = 'L001';
      
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isAuthenticated', true);
      await prefs.setString('lecturerName', _lecturerName!);
      await prefs.setString('lecturerId', _lecturerId!);
      
      notifyListeners();
      return true;
    }
    return false;
  }

  Future<void> logout() async {
    _isAuthenticated = false;
    _lecturerName = null;
    _lecturerId = null;
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    
    notifyListeners();
  }
}
