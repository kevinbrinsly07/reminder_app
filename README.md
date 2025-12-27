# Appointment Reminder App

A modern, sleek Flutter application designed for small businesses to efficiently manage appointments and send automatic reminders. Built with a black-and-white Material 3 theme for a professional look.

## Features

- **User Authentication**: Secure email/password login for business owners.
- **Appointment Management**: Create, read, update, and delete appointments with customer details.
- **Status Tracking**: Track appointment statuses (Scheduled, Confirmed, Completed, Cancelled).
- **Automatic Reminders**: Email notifications 24 hours and 1 hour before appointments (via Firebase Cloud Functions).
- **Push Notifications**: Real-time FCM notifications for updates.
- **Modern UI**: Clean, responsive design with Material 3 components and dark theme.
- **Cross-Platform**: Runs on Android, iOS, Web, and Desktop.

## Tech Stack

- **Frontend**: Flutter (Dart)
- **Backend**: Firebase (Authentication, Firestore, Cloud Messaging, Cloud Functions)
- **Email Service**: SendGrid
- **State Management**: Provider
- **UI Framework**: Material 3

## Screenshots

*(Add screenshots here after taking them)*

## Prerequisites

- Flutter SDK (3.0+)
- Firebase CLI
- Node.js (for Cloud Functions)
- SendGrid account

## Installation

### 1. Clone the Repository
```bash
git clone https://github.com/yourusername/reminder_app.git
cd reminder_app
```

### 2. Install Flutter Dependencies
```bash
flutter pub get
```

### 3. Firebase Setup
1. Create a Firebase project at [Firebase Console](https://console.firebase.google.com/).
2. Enable Authentication (Email/Password).
3. Enable Firestore Database.
4. Enable Cloud Messaging.
5. Enable Cloud Functions.

### 4. Android Setup
1. In Firebase Console > Project Settings > General > Your apps > Add Android app.
2. Package name: `com.example.reminder_app`
3. Add SHA-1 fingerprint: `B6:1F:AE:43:FC:C2:39:07:A4:16:DF:F9:F6:B7:DF:1E:17:A4:21:FE`
4. Download `google-services.json` and place it in `android/app/`.

### 5. iOS Setup (Optional)
1. Add iOS app in Firebase Console.
2. Download `GoogleService-Info.plist` and place it in `ios/Runner/`.

### 6. Cloud Functions Setup
1. Install Firebase CLI: `npm install -g firebase-tools`
2. Login: `firebase login`
3. Initialize: `firebase init` (select Functions and Firestore)
4. Set SendGrid API key: `firebase functions:config:set sendgrid.key="YOUR_SENDGRID_API_KEY"`
5. Deploy functions: `firebase deploy --only functions`

### 7. SendGrid Setup
1. Create account at [SendGrid](https://sendgrid.com).
2. Verify sender email.
3. Get API key and set it in Firebase config.

## Usage

### Running the App
```bash
flutter run
```

### Testing Functions
```bash
firebase emulators:start
```

### Building for Release
```bash
flutter build apk  # For Android
flutter build ios  # For iOS
```

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/
│   └── appointment.dart      # Appointment model
│   └── user.dart             # User model
├── providers/
│   └── auth_provider.dart    # Authentication state
├── screens/
│   ├── login_screen.dart     # Login page
│   ├── dashboard_screen.dart # Main dashboard
│   ├── add_appointment_screen.dart # Add/Edit appointments
│   └── appointment_detail_screen.dart # Appointment details
├── services/
│   ├── auth_service.dart     # Firebase Auth
│   ├── firestore_service.dart # Firestore operations
│   └── fcm_service.dart      # Push notifications
├── utils/
│   ├── date_formatter.dart   # Date utilities
│   └── validators.dart       # Input validation
└── widgets/
    └── appointment_card.dart # Appointment list item
```

## Contributing

1. Fork the repository.
2. Create a feature branch: `git checkout -b feature-name`
3. Commit changes: `git commit -am 'Add feature'`
4. Push to branch: `git push origin feature-name`
5. Submit a pull request.

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Future Enhancements

- SMS reminders via Twilio
- Customer-facing app
- Analytics and reporting
- Multi-language support
- Offline mode
