import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:biometric_attendance/models/student.dart';
import 'package:biometric_attendance/models/attendance.dart';

class DatabaseService {
  static final DatabaseService instance = DatabaseService._internal();
  static Database? _database;

  DatabaseService._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'biometric_attendance.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _createTables,
    );
  }

  Future<void> initializeDatabase() async {
    await database;
  }

  Future<void> _createTables(Database db, int version) async {
    // Students table
    await db.execute('''
      CREATE TABLE students(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        matricNumber TEXT UNIQUE NOT NULL,
        course TEXT NOT NULL,
        level TEXT NOT NULL,
        biometricId TEXT,
        createdAt INTEGER NOT NULL
      )
    ''');

    // Attendance table
    await db.execute('''
      CREATE TABLE attendance(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        studentId INTEGER NOT NULL,
        course TEXT NOT NULL,
        date INTEGER NOT NULL,
        time TEXT NOT NULL,
        status TEXT NOT NULL,
        sessionId TEXT,
        createdAt INTEGER NOT NULL,
        FOREIGN KEY (studentId) REFERENCES students (id)
      )
    ''');
  }

  // Student operations
  Future<int?> insertStudent(Student student) async {
    final db = await database;
    return await db.insert('students', student.toMap());
  }

  Future<List<Student>> getStudents() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('students');
    return List.generate(maps.length, (i) => Student.fromMap(maps[i]));
  }

  Future<bool> updateStudent(Student student) async {
    final db = await database;
    final result = await db.update(
      'students',
      student.toMap(),
      where: 'id = ?',
      whereArgs: [student.id],
    );
    return result > 0;
  }

  Future<bool> deleteStudent(int id) async {
    final db = await database;
    final result = await db.delete(
      'students',
      where: 'id = ?',
      whereArgs: [id],
    );
    return result > 0;
  }

  Future<Student?> getStudentByMatricNumber(String matricNumber) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'students',
      where: 'matricNumber = ?',
      whereArgs: [matricNumber],
    );
    if (maps.isNotEmpty) {
      return Student.fromMap(maps.first);
    }
    return null;
  }

  // Attendance operations
  Future<int?> insertAttendance(Attendance attendance) async {
    final db = await database;
    return await db.insert('attendance', attendance.toMap());
  }

  Future<List<Attendance>> getAttendanceRecords({
    String? course,
    DateTime? date,
  }) async {
    final db = await database;
    String? whereClause;
    List<Object>? whereArgs;

    if (course != null && date != null) {
      whereClause = 'course = ? AND date = ?';
      whereArgs = [course, date.millisecondsSinceEpoch];
    } else if (course != null) {
      whereClause = 'course = ?';
      whereArgs = [course];
    } else if (date != null) {
      whereClause = 'date = ?';
      whereArgs = [date.millisecondsSinceEpoch];
    }

    final List<Map<String, dynamic>> maps = await db.query(
      'attendance',
      where: whereClause,
      whereArgs: whereArgs,
      orderBy: 'date DESC, time DESC',
    );
    return List.generate(maps.length, (i) => Attendance.fromMap(maps[i]));
  }

  Future<bool> updateAttendance(Attendance attendance) async {
    final db = await database;
    final result = await db.update(
      'attendance',
      attendance.toMap(),
      where: 'id = ?',
      whereArgs: [attendance.id],
    );
    return result > 0;
  }

  Future<bool> deleteAttendance(int id) async {
    final db = await database;
    final result = await db.delete(
      'attendance',
      where: 'id = ?',
      whereArgs: [id],
    );
    return result > 0;
  }

  Future<void> close() async {
    final db = await database;
    await db.close();
  }
}
