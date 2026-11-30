# Mealio 

Mealio is a Flutter mobile application that helps users track their daily nutrition and maintain a healthy lifestyle. It allows users to manage their health information, track food and water intake, calculate their BMI and daily calorie goals, and monitor their weekly progress.

## Features

- **User Authentication:** Sign up and log in using email and password or Google Sign-In.
- **User Profile:** Add and manage personal and health information.
- **BMI Calculator:** Calculate BMI based on height and weight.
- **Calorie Goal:** Calculate daily calorie needs based on user information and activity level.
- **Nutrition Tracking:** Search for food and view its nutritional information.
- **Meal Management:** View meals and save favorite meals.
- **Water Tracking:** Track daily water intake and monitor water goals.
- **AI Assistant:** Get meal suggestions and ask questions about food and its nutritional information using Gemini AI.
- **Weekly Progress:** View weekly nutrition and water tracking statistics.

## Technologies & Tools

- **Flutter & Dart:** Mobile application development.
- **Firebase Authentication:** User authentication and Google Sign-In.
- **Cloud Firestore:** Store and manage user data.
- **Firebase AI Logic (Gemini):** AI-powered meal suggestions and food information.
- **Dio:** Handle API requests.
- **FL Chart:** Display nutrition and weekly progress charts.
- **Flutter Secure Storage:** Securely store authentication information.
- **SharedPreferences:** Store local application preferences.
- **Image Picker:** Select images from the device.
- **Google Fonts:** Custom fonts.
- **Flutter Animate & Animate Do:** UI animations.
- **Animated Toggle Switch:** Toggle UI elements.

## System Requirements

- Flutter SDK
- Dart SDK 3.6.0 or later
- Android Studio or VS Code
- Android device or emulator
- Internet connection

## Installation & Getting Started

1. Clone the repository:

   ```bash
   git clone https://github.com/Fatmaawny/Nutrivision.git
   ```

2. Open the project folder:

   ```bash
   cd Nutrivision
   ```

3. Install the dependencies:

   ```bash
   flutter pub get
   ```

4. Configure Firebase and the required services.

5. Run the application:

   ```bash
   flutter run
   ```

## Firebase Configuration

Mealio uses Firebase Authentication, Cloud Firestore, and Firebase AI Logic.

To configure Firebase:

1. Create a project in the Firebase Console.
2. Add your Android application to the Firebase project.
3. Configure Firebase for your Flutter project.
4. Enable the required authentication methods.
5. Create a Cloud Firestore database and configure its security rules.
6. Set up Firebase AI Logic to use Gemini.

Make sure the Firebase configuration is correct before running the application.

## API Configuration

The application uses external APIs to retrieve food and nutrition information.

Make sure the required API endpoints and configurations are available before running the application.

Keep API keys and sensitive configuration details private. Avoid uploading credentials to GitHub.

## Running the Application

To check available devices:

```bash
flutter devices
```

To run the application on a specific device:

```bash
flutter run -d DEVICE_ID
```

## Build APK

To generate a release APK, run:

```bash
flutter build apk --release
```

The generated APK can be found at:

```text
build/app/outputs/flutter-apk/app-release.apk
```

## Deployment & Download

**App Name:** Mealio

**Version:** 1.0.0

**Platform:** Android

[Download Mealio APK](https://github.com/Fatmaawny/Nutrivision/releases/tag/v1.0.0)
