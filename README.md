# Biometric Attendance App

A Flutter-based biometric attendance system designed for tablets, allowing lecturers to manage student attendance using biometric authentication.

## Features

### 🔐 Authentication
- Lecturer login system with secure credentials
- Session management and logout functionality

### 👥 Student Management
- Student registration with personal details
- Course and level assignment
- Matric number tracking

### 📱 Attendance Sessions
- Start/stop attendance sessions for specific courses
- Biometric authentication for students
- Real-time attendance tracking
- Session ID management

### 📊 Reports & Analytics
- Daily attendance summaries
- Course-specific reports
- Present/Absent/Late statistics
- Export functionality (coming soon)

### 🔒 Security Features
- Biometric authentication using device capabilities
- Secure local database storage
- Session-based attendance tracking

## Getting Started

### Prerequisites
- Flutter SDK (3.7.2 or higher)
- Android Studio / Xcode for device testing
- A device with biometric capabilities (fingerprint/face recognition)

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd biometric_attendance
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

### Demo Credentials
- **Username:** admin
- **Password:** admin123

## App Structure

```
lib/
├── main.dart                 # Main app entry point
├── models/                   # Data models
│   ├── student.dart         # Student entity
│   └── attendance.dart      # Attendance entity
├── providers/               # State management
│   ├── auth_provider.dart   # Authentication state
│   ├── student_provider.dart # Student data management
│   └── attendance_provider.dart # Attendance data management
├── screens/                 # UI screens
│   ├── login_screen.dart    # Lecturer login
│   ├── home_screen.dart     # Main dashboard
│   ├── student_registration_screen.dart # Add students
│   ├── attendance_session_screen.dart # Manage sessions
│   └── reports_screen.dart  # View reports
├── services/                # Business logic
│   ├── database_service.dart # SQLite operations
│   └── biometric_service.dart # Biometric authentication
└── widgets/                 # Reusable UI components
```

## Usage

### 1. Lecturer Login
- Use the demo credentials to access the system
- Secure authentication required for all operations

### 2. Student Registration
- Add new students with complete details
- Assign courses and levels
- Generate unique matric numbers

### 3. Attendance Sessions
- Select a course for the session
- Start the attendance session
- Students authenticate using biometrics
- Mark attendance in real-time
- End session when complete

### 4. Reports
- View daily attendance summaries
- Filter by course and date
- Export data for administrative use

## Technical Details

### Dependencies
- **local_auth**: Biometric authentication
- **sqflite**: Local SQLite database
- **provider**: State management
- **intl**: Date formatting
- **path**: File path utilities

### Database Schema
- **Students Table**: Personal and academic information
- **Attendance Table**: Session-based attendance records
- **Foreign Key Relationships**: Maintain data integrity

### Biometric Integration
- Supports fingerprint and face recognition
- Fallback to simulated authentication for demo
- Secure template storage (device-only)

## Security Considerations

- Biometric data never leaves the device
- Local database encryption (can be enhanced)
- Session-based authentication
- No cloud data transmission (optional feature)

## Future Enhancements

- [ ] Cloud synchronization (Firebase)
- [ ] Advanced reporting and analytics
- [ ] Multi-language support
- [ ] Offline mode improvements
- [ ] Push notifications
- [ ] Student mobile app companion

## Contributing

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Create a Pull Request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For support and questions, please open an issue in the repository.

---

**Note**: This is a demo application. For production use, implement proper security measures, error handling, and testing procedures.
