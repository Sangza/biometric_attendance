import 'package:flutter/material.dart';
import 'package:biometric_attendance/screens/login_screen.dart';
import 'package:biometric_attendance/screens/home_screen.dart';

void main() {
  runApp(const BiometricAttendanceApp());
}

class BiometricAttendanceApp extends StatelessWidget {
  const BiometricAttendanceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Biometric Attendance',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      home: const LoginScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
