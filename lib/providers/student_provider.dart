import 'package:flutter/material.dart';
import 'package:biometric_attendance/models/student.dart';
import 'package:biometric_attendance/services/database_service.dart';

class StudentProvider extends ChangeNotifier {
  List<Student> _students = [];
  bool _isLoading = false;

  List<Student> get students => _students;
  bool get isLoading => _isLoading;

  Future<void> loadStudents() async {
    _isLoading = true;
    notifyListeners();

    try {
      _students = await DatabaseService.instance.getStudents();
    } catch (e) {
      debugPrint('Error loading students: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> addStudent(Student student) async {
    try {
      final id = await DatabaseService.instance.insertStudent(student);
      if (id != null) {
        student = student.copyWith(id: id);
        _students.add(student);
        notifyListeners();
        return true;
      }
      return false;
    } catch (e) {
      debugPrint('Error adding student: $e');
      return false;
    }
  }

  Future<bool> updateStudent(Student student) async {
    try {
      final success = await DatabaseService.instance.updateStudent(student);
      if (success) {
        final index = _students.indexWhere((s) => s.id == student.id);
        if (index != -1) {
          _students[index] = student;
          notifyListeners();
        }
        return true;
      }
      return false;
    } catch (e) {
      debugPrint('Error updating student: $e');
      return false;
    }
  }

  Future<bool> deleteStudent(int id) async {
    try {
      final success = await DatabaseService.instance.deleteStudent(id);
      if (success) {
        _students.removeWhere((s) => s.id == id);
        notifyListeners();
        return true;
      }
      return false;
    } catch (e) {
      debugPrint('Error deleting student: $e');
      return false;
    }
  }

  Student? getStudentById(int id) {
    try {
      return _students.firstWhere((s) => s.id == id);
    } catch (e) {
      return null;
    }
  }
}
