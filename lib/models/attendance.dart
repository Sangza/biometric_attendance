class Attendance {
  final int? id;
  final int studentId;
  final String course;
  final DateTime date;
  final String time;
  final String status; // 'present', 'absent', 'late'
  final String? sessionId;
  final DateTime createdAt;

  Attendance({
    this.id,
    required this.studentId,
    required this.course,
    required this.date,
    required this.time,
    required this.status,
    this.sessionId,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Attendance copyWith({
    int? id,
    int? studentId,
    String? course,
    DateTime? date,
    String? time,
    String? status,
    String? sessionId,
    DateTime? createdAt,
  }) {
    return Attendance(
      id: id ?? this.id,
      studentId: studentId ?? this.studentId,
      course: course ?? this.course,
      date: date ?? this.date,
      time: time ?? this.time,
      status: status ?? this.status,
      sessionId: sessionId ?? this.sessionId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'studentId': studentId,
      'course': course,
      'date': date.millisecondsSinceEpoch,
      'time': time,
      'status': status,
      'sessionId': sessionId,
      'createdAt': createdAt.millisecondsSinceEpoch,
    };
  }

  factory Attendance.fromMap(Map<String, dynamic> map) {
    return Attendance(
      id: map['id'],
      studentId: map['studentId'],
      course: map['course'],
      date: DateTime.fromMillisecondsSinceEpoch(map['date']),
      time: map['time'],
      status: map['status'],
      sessionId: map['sessionId'],
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt']),
    );
  }

  @override
  String toString() {
    return 'Attendance(id: $id, studentId: $studentId, course: $course, date: $date, time: $time, status: $status, sessionId: $sessionId, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Attendance &&
        other.id == id &&
        other.studentId == studentId &&
        other.course == course &&
        other.date == date &&
        other.time == time &&
        other.status == status &&
        other.sessionId == sessionId;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        studentId.hashCode ^
        course.hashCode ^
        date.hashCode ^
        time.hashCode ^
        status.hashCode ^
        sessionId.hashCode;
  }
}
