import 'package:flutter/material.dart';

class AttendanceSessionScreen extends StatefulWidget {
  const AttendanceSessionScreen({super.key});

  @override
  State<AttendanceSessionScreen> createState() => _AttendanceSessionScreenState();
}

class _AttendanceSessionScreenState extends State<AttendanceSessionScreen> {
  String? _selectedCourse;
  bool _isSessionActive = false;
  bool _isLoading = false;
  final List<String> _courses = [
    'Computer Science',
    'Mathematics',
    'Physics',
    'Chemistry',
    'Biology',
    'Engineering',
    'Medicine',
    'Law',
    'Business',
    'Arts',
  ];

  // Mock student data with biometric info for demo
  final List<Map<String, dynamic>> _mockStudents = [
    {
      'name': 'John Doe', 
      'matric': 'CS001', 
      'level': '200 Level',
      'biometricType': 'Fingerprint',
      'biometricRegistered': true,
    },
    {
      'name': 'Jane Smith', 
      'matric': 'CS002', 
      'level': '200 Level',
      'biometricType': 'Face Recognition',
      'biometricRegistered': true,
    },
    {
      'name': 'Mike Johnson', 
      'matric': 'CS003', 
      'level': '200 Level',
      'biometricType': 'Fingerprint',
      'biometricRegistered': true,
    },
    {
      'name': 'Sarah Wilson', 
      'matric': 'CS004', 
      'level': '200 Level',
      'biometricType': 'Iris Scan',
      'biometricRegistered': true,
    },
  ];

  void _startSession() {
    if (_selectedCourse == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a course first'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      _isSessionActive = true;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Attendance session started for $_selectedCourse'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _endSession() {
    setState(() {
      _isSessionActive = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Attendance session ended'),
        backgroundColor: Colors.orange,
      ),
    );
  }

  Future<void> _markAttendance(Map<String, dynamic> student) async {
    if (!_isSessionActive) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No active session. Please start a session first.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (!student['biometricRegistered']) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Student has no registered biometric data'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      // Show biometric authentication dialog
      final isAuthenticated = await _showBiometricAuthDialog(context, student);
      
      if (!mounted) return;

      if (isAuthenticated) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${student['name']} authenticated and marked present'),
            backgroundColor: Colors.green,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Biometric authentication failed'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<bool> _showBiometricAuthDialog(BuildContext context, Map<String, dynamic> student) async {
    return showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(
              _getBiometricIcon(student['biometricType']),
              color: Colors.blue,
              size: 24,
            ),
            const SizedBox(width: 8),
            const Text('Biometric Authentication'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Authenticating: ${student['name']}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('Biometric Type: ${student['biometricType']}'),
            const SizedBox(height: 16),
            const Text(
              'Please authenticate using your registered biometric data...',
              style: TextStyle(fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 16),
            const LinearProgressIndicator(),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
        ],
      ),
    ).then((_) async {
      // Simulate authentication process
      await Future.delayed(const Duration(seconds: 2));
      return true; // Simulate successful authentication
    });
  }

  IconData _getBiometricIcon(String biometricType) {
    switch (biometricType) {
      case 'Fingerprint':
        return Icons.fingerprint;
      case 'Face Recognition':
        return Icons.face;
      case 'Iris Scan':
        return Icons.visibility;
      default:
        return Icons.fingerprint;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Attendance Session'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.orange, Colors.orangeAccent],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Session Control Card
                Card(
                  elevation: 8,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              _isSessionActive ? Icons.play_circle : Icons.stop_circle,
                              color: _isSessionActive ? Colors.green : Colors.red,
                              size: 32,
                            ),
                            const SizedBox(width: 12),
                            Text(
                              _isSessionActive ? 'Session Active' : 'Session Inactive',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: _isSessionActive ? Colors.green : Colors.red,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        
                        // Course Selection
                        DropdownButtonFormField<String>(
                          value: _selectedCourse,
                          decoration: const InputDecoration(
                            labelText: 'Select Course',
                            prefixIcon: Icon(Icons.school),
                            border: OutlineInputBorder(),
                          ),
                          items: _courses.map((String course) {
                            return DropdownMenuItem<String>(
                              value: course,
                              child: Text(course),
                            );
                          }).toList(),
                          onChanged: _isSessionActive ? null : (String? newValue) {
                            setState(() {
                              _selectedCourse = newValue;
                            });
                          },
                        ),
                        const SizedBox(height: 20),

                        // Session Control Buttons
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                onPressed: _isSessionActive ? null : _startSession,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.green,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child: const Text(
                                  'Start Session',
                                  style: TextStyle(fontSize: 16),
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: _isSessionActive ? _endSession : null,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.red,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child: const Text(
                                  'End Session',
                                  style: TextStyle(fontSize: 16),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // Students List
                Expanded(
                  child: Card(
                    elevation: 8,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(20),
                          child: Text(
                            'Students (${_mockStudents.length})',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Expanded(
                          child: ListView.builder(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            itemCount: _mockStudents.length,
                            itemBuilder: (context, index) {
                              final student = _mockStudents[index];
                              return Card(
                                margin: const EdgeInsets.only(bottom: 12),
                                child: ListTile(
                                  leading: CircleAvatar(
                                    backgroundColor: Colors.orange.shade100,
                                    child: Icon(
                                      _getBiometricIcon(student['biometricType']),
                                      color: Colors.orange.shade700,
                                      size: 20,
                                    ),
                                  ),
                                  title: Text(
                                    student['name'],
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  subtitle: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text('${student['matric']} • ${student['level']}'),
                                      Text(
                                        '${student['biometricType']}',
                                        style: TextStyle(
                                          color: student['biometricRegistered'] 
                                              ? Colors.green 
                                              : Colors.red,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                  trailing: ElevatedButton(
                                    onPressed: _isLoading || !_isSessionActive
                                        ? null
                                        : () => _markAttendance(student),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.orange,
                                      foregroundColor: Colors.white,
                                    ),
                                    child: const Text('Authenticate'),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
