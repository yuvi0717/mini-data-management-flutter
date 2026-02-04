# Mini Data Management (Flutter)

This is a small Flutter application that demonstrates:

- One-time onboarding flow
- Local authentication (signup/login) with persistence
- Simple state management
- Local data storage using `shared_preferences`
- Basic navigation and UI/UX across app restarts

## Features

- **Splash + One-Time Onboarding**
  - `SplashScreen` decides where to navigate on app start.
  - `OnboardingScreen` is shown only the first time the app is opened.
  - After onboarding is completed once, it never appears again (even after restarts).

- **Local Authentication**
  - Users can **sign up** and **log in**.
  - Credentials are stored locally using `SharedPreferences` under the `users` key.
  - On successful login, the user email is stored as `logged_in_email`.
  - If a user is already logged in, the app skips the login screen on next launch and goes directly to the home screen.

- **Persistent Data Management (Addresses)**
  - Home screen lets the user add multiple addresses dynamically using two text fields and a **Done** button.
  - Addresses are stored per user in `SharedPreferences` as `addresses_<email>`.
  - All data remains available after closing and reopening the app.

## Project Structure

- `pubspec.yaml` – Flutter config + `shared_preferences` dependency.
- `lib/main.dart` – Entry point, themes, route configuration, and shared preference keys.
- `lib/screens/splash_screen.dart` – Checks onboarding + login state and routes accordingly.
- `lib/screens/onboarding_screen.dart` – One-time onboarding flow.
- `lib/screens/login_screen.dart` – Login UI and local auth using stored credentials.
- `lib/screens/signup_screen.dart` – Signup UI and user registration.
- `lib/screens/home_screen.dart` – Address management and local persistence.

## Getting Started

1. Install Flutter and Android SDK on your machine.
2. Clone or open this project.
3. From the project root (where `pubspec.yaml` is), run:

   ```bash
   flutter pub get
   flutter run
   ```

## Building the APK

From the project root:

```bash
flutter build apk --release
```

The APK will be generated at:

- `build/app/outputs/flutter-apk/app-release.apk`

# mini_data_management

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
