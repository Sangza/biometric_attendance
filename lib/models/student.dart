class Student {
  final int? id;
  final String name;
  final String matricNumber;
  final String course;
  final String level;
  final String? biometricId;
  final DateTime createdAt;

  Student({
    this.id,
    required this.name,
    required this.matricNumber,
    required this.course,
    required this.level,
    this.biometricId,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Student copyWith({
    int? id,
    String? name,
    String? matricNumber,
    String? course,
    String? level,
    String? biometricId,
    DateTime? createdAt,
  }) {
    return Student(
      id: id ?? this.id,
      name: name ?? this.name,
      matricNumber: matricNumber ?? this.matricNumber,
      course: course ?? this.course,
      level: level ?? this.level,
      biometricId: biometricId ?? this.biometricId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'matricNumber': matricNumber,
      'course': course,
      'level': level,
      'biometricId': biometricId,
      'createdAt': createdAt.millisecondsSinceEpoch,
    };
  }

  factory Student.fromMap(Map<String, dynamic> map) {
    return Student(
      id: map['id'],
      name: map['name'],
      matricNumber: map['matricNumber'],
      course: map['course'],
      level: map['level'],
      biometricId: map['biometricId'],
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt']),
    );
  }

  @override
  String toString() {
    return 'Student(id: $id, name: $name, matricNumber: $matricNumber, course: $course, level: $level, biometricId: $biometricId, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Student &&
        other.id == id &&
        other.name == name &&
        other.matricNumber == matricNumber &&
        other.course == course &&
        other.level == level &&
        other.biometricId == biometricId;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        name.hashCode ^
        matricNumber.hashCode ^
        course.hashCode ^
        level.hashCode ^
        biometricId.hashCode;
  }
}
