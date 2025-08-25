import 'package:flutter/material.dart';
import 'package:biometric_attendance/models/attendance.dart';
import 'package:biometric_attendance/services/database_service.dart';

class AttendanceProvider extends ChangeNotifier {
  List<Attendance> _attendanceRecords = [];
  bool _isLoading = false;
  String? _currentSessionId;
  String? _currentCourse;

  List<Attendance> get attendanceRecords => _attendanceRecords;
  bool get isLoading => _isLoading;
  String? get currentSessionId => _currentSessionId;
  String? get currentCourse => _currentCourse;

  Future<void> loadAttendanceRecords({String? course, DateTime? date}) async {
    _isLoading = true;
    notifyListeners();

    try {
      _attendanceRecords = await DatabaseService.instance.getAttendanceRecords(
        course: course,
        date: date,
      );
    } catch (e) {
      debugPrint('Error loading attendance records: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> markAttendance(Attendance attendance) async {
    try {
      final id = await DatabaseService.instance.insertAttendance(attendance);
      if (id != null) {
        final newAttendance = attendance.copyWith(id: id);
        _attendanceRecords.add(newAttendance);
        notifyListeners();
        return true;
      }
      return false;
    } catch (e) {
      debugPrint('Error marking attendance: $e');
      return false;
    }
  }

  Future<bool> updateAttendance(Attendance attendance) async {
    try {
      final success = await DatabaseService.instance.updateAttendance(attendance);
      if (success) {
        final index = _attendanceRecords.indexWhere((a) => a.id == attendance.id);
        if (index != -1) {
          _attendanceRecords[index] = attendance;
          notifyListeners();
        }
        return true;
      }
      return false;
    } catch (e) {
      debugPrint('Error updating attendance: $e');
      return false;
    }
  }

  void startSession(String course) {
    _currentCourse = course;
    _currentSessionId = DateTime.now().millisecondsSinceEpoch.toString();
    notifyListeners();
  }

  void endSession() {
    _currentCourse = null;
    _currentSessionId = null;
    notifyListeners();
  }

  List<Attendance> getAttendanceByDate(DateTime date) {
    return _attendanceRecords.where((a) => 
      a.date.year == date.year && 
      a.date.month == date.month && 
      a.date.day == date.day
    ).toList();
  }

  List<Attendance> getAttendanceByCourse(String course) {
    return _attendanceRecords.where((a) => a.course == course).toList();
  }

  Map<String, int> getAttendanceSummary(DateTime date) {
    final dayRecords = getAttendanceByDate(date);
    final present = dayRecords.where((a) => a.status == 'present').length;
    final absent = dayRecords.where((a) => a.status == 'absent').length;
    final late = dayRecords.where((a) => a.status == 'late').length;
    
    return {
      'present': present,
      'absent': absent,
      'late': late,
      'total': dayRecords.length,
    };
  }
}
