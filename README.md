# Health Awareness App

A comprehensive Flutter application designed to promote health awareness and wellness tracking. This app helps users monitor their physical and mental health through various tools including BMI calculation, mental health tracking, nutrition advice, symptom checking, and educational health tips.

## Features

### Core Functionality
- **User Authentication**: Secure signup and login using Firebase Authentication
- **BMI Calculator**: Calculate Body Mass Index with personalized results and recommendations
- **Mental Health Tracker**: Log daily mood, stress levels, and mental health notes
- **AI Nutrition Advisor**: Get personalized nutrition advice and meal recommendations
- **Symptom Checker**: Check symptoms and receive general health guidance
- **Health Tips**: Access curated health tips and wellness information
- **Health Quiz**: Interactive quiz to test and improve health knowledge

### Technical Features
- Cross-platform support (Android, iOS, Web, Desktop)
- Real-time data synchronization with Firebase Firestore
- Offline data caching capabilities
- Responsive UI design
- Secure user data management

## Technology Stack

### Frontend
- **Flutter**: Cross-platform UI framework
- **Dart**: Programming language

### Backend & Services
- **Firebase Authentication**: User authentication and authorization
- **Cloud Firestore**: NoSQL database for user data and records
- **Firebase Analytics**: User behavior tracking and analytics
- **Firebase Crashlytics**: Error reporting and crash analysis

### Development Tools
- **Android Studio / VS Code**: IDE for development
- **Flutter SDK**: Framework development kit
- **Firebase CLI**: Firebase project management

## Prerequisites

Before running this application, ensure you have the following installed:

- Flutter SDK (version 3.0 or higher)
- Dart SDK (comes with Flutter)
- Android Studio or VS Code with Flutter extensions
- Firebase CLI
- Git

### System Requirements
- Android: API level 21+ (Android 5.0+)
- iOS: iOS 11.0+
- Web: Modern web browsers with JavaScript enabled

## Installation & Setup

### 1. Clone the Repository
```bash
git clone https://github.com/your-username/health-awareness-app.git
cd health-awareness-app
```

### 2. Install Dependencies
```bash
flutter pub get
```

### 3. Firebase Setup

#### Create a Firebase Project
1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Create a new project or use an existing one
3. Enable Authentication and Firestore Database

#### Configure Firebase for Flutter
1. Install Firebase CLI:
   ```bash
   npm install -g firebase-tools
   ```

2. Login to Firebase:
   ```bash
   firebase login
   ```

3. Initialize Firebase in your project:
   ```bash
   flutterfire configure
   ```
   - Select your Firebase project
   - Choose platforms: Android, iOS, Web

4. This will generate:
   - `lib/firebase_options.dart`
   - `android/app/google-services.json`
   - `ios/Runner/GoogleService-Info.plist`
   - `web/index.html` (updated with Firebase config)

#### Manual Firebase Configuration (Alternative)
If `flutterfire configure` doesn't work, manually add the config files:

1. Download `google-services.json` from Firebase Console > Project Settings > General > Your apps
2. Place it in `android/app/`
3. Download `GoogleService-Info.plist` and place it in `ios/Runner/`
4. Update `web/index.html` with your Firebase config

### 4. Configure Firebase Security Rules

Update your Firestore rules in Firebase Console:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users can read and write their own data
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
  }
}
```

## Running the Application

### Development Mode
```bash
flutter run
```

### Build for Specific Platforms

#### Android APK
```bash
flutter build apk --release
```

#### iOS (on macOS)
```bash
flutter build ios --release
```

#### Web
```bash
flutter build web --release
```

#### Windows
```bash
flutter build windows --release
```

#### Linux
```bash
flutter build linux --release
```

#### macOS
```bash
flutter build macos --release
```

## Project Structure

```
health_awareness_app/
├── android/                 # Android platform code
├── ios/                     # iOS platform code
├── lib/                     # Flutter source code
│   ├── main.dart           # App entry point
│   ├── firebase_options.dart # Firebase configuration
│   ├── home_page.dart      # Main dashboard
│   ├── login_page.dart     # User login
│   ├── signup_page.dart    # User registration
│   ├── bmi_page.dart       # BMI calculator
│   ├── bmi_result_page.dart # BMI results display
│   ├── mental_health_tracker_page.dart # Mental health logging
│   ├── ai_nutrition_advisor_page.dart # Nutrition advice
│   ├── ai_symptom_checker_page.dart # Symptom checking
│   ├── health_tips_page.dart # Health tips
│   ├── quiz_intro_page.dart # Quiz introduction
│   └── quiz_page.dart      # Health quiz
├── web/                     # Web platform code
├── windows/                 # Windows platform code
├── linux/                   # Linux platform code
├── macos/                   # macOS platform code
├── test/                    # Unit and widget tests
├── pubspec.yaml            # Flutter dependencies
├── firebase.json           # Firebase deployment config
└── README.md               # This file
```

## Data Model

### Firestore Collections
- `users/{uid}/profile` - User profile information
- `users/{uid}/bmiRecords` - BMI calculation history
- `users/{uid}/mentalEntries` - Mental health tracking entries
- `users/{uid}/quizHistory` - Quiz attempt records
- `users/{uid}/symptomChecks` - Symptom check history

## Testing

### Run Tests
```bash
flutter test
```

### Integration Tests
```bash
flutter drive --target=test_driver/app.dart
```

## Deployment

### Firebase Hosting (Web)
```bash
firebase init hosting
firebase deploy --only hosting
```

### App Stores
- **Google Play Store**: Upload the APK generated from `flutter build apk`
- **Apple App Store**: Upload the IPA from `flutter build ios`

## Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## Code Style

This project follows Flutter's recommended code style. Run the following to format code:

```bash
flutter format lib/
flutter analyze
```

## Troubleshooting

### Common Issues

1. **Firebase configuration errors**
   - Ensure `google-services.json` and `GoogleService-Info.plist` are correctly placed
   - Verify Firebase project configuration matches your app

2. **Build failures**
   - Run `flutter clean` and `flutter pub get`
   - Check Flutter and Dart versions

3. **Platform-specific issues**
   - Android: Ensure Android SDK is properly configured
   - iOS: Ensure Xcode and CocoaPods are installed

### Getting Help
- Check Flutter documentation: https://docs.flutter.dev/
- Firebase documentation: https://firebase.google.com/docs
- Create an issue in this repository

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Acknowledgments

- Flutter team for the amazing framework
- Firebase for backend services
- Open source community for various packages used

---

**Note**: This app is for educational and informational purposes only. It is not a substitute for professional medical advice, diagnosis, or treatment. Always seek the advice of your physician or other qualified health provider with any questions you may have regarding a medical condition.
