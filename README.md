# Mealio 

Mealio is a Flutter mobile application that helps users track their daily nutrition and maintain a healthy lifestyle. Users can manage their health goals, monitor their food and water intake, and track their progress over time.

The app also provides AI-powered meal recommendations and nutritional information to help users make better food choices.

## Features

### 1. Authentication & User Profile
- User login and authentication.
- Collect and manage personal information.
- Store user data using Firebase.
- Personalize nutrition goals based on user information.

### 2. Home Screen
- Display an overview of the user's daily nutritional information.
- Show nutrition statistics and health goals.
- Provide quick access to the main application features.

### 3. BMI & Calorie Goals
- Calculate the user's Body Mass Index (BMI).
- Calculate daily calorie requirements based on personal information and activity level.
- Display the daily calorie goal.
- Track progress toward calorie goals.

### 4. Water Tracking
- Display the user's daily water intake goal.
- Record daily water consumption.
- Track progress toward the water goal.

### 5. Meals & Nutrition Tracking
- Browse a list of suggested meals.
- Select meals and add them to the daily food log.
- Create custom meals.
- Save meals based on their corresponding dates.
- Track daily calorie consumption.
- Monitor protein, carbohydrates, and fats intake.
- Compare daily calorie intake with the user's calorie goal.

### 6. Weekly Progress
- Track daily calorie consumption throughout the week.
- Monitor weekly protein, carbohydrates, and fats intake.
- Track daily water consumption.
- View progress toward nutritional and hydration goals.
- Display weekly statistics using charts and progress indicators.

### 7. AI Meal Recommendations
- Get meal recommendations using an AI API.
- Explore similar meal suggestions.
- Generate nutritional information for meals.

## Technologies & Tools

- **Flutter & Dart:** Mobile application development.
- **Firebase Authentication:** User authentication.
- **Cloud Firestore:** Storing user profiles, meals, and daily tracking data.
- **Dio:** Handling API requests.
- **FL Chart:** Displaying nutrition and weekly progress charts.
- **Shared Preferences:** Local data storage.
- **Google Fonts:** Custom fonts.
- **Image Picker:** Selecting images from the device.
- **Flutter Animate & Animate Do:** UI animations.
- **Animated Toggle Switch:** Interactive toggle components.

## Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK 
- Android Studio or VS Code
- A Firebase project
- Required API credentials

### Installation

1. Clone the repository:

   ```bash
   git clone https://github.com/Fatmaawny/Nutrivision.git
   ```

2. Navigate to the project directory:

   ```bash
   cd mealio
   ```

3. Install dependencies:

   ```bash
   flutter pub get
   ```

4. Configure Firebase for the project.

5. Add the required API credentials.

6. Run the application:

   ```bash
   flutter run
   ```

## Firebase Configuration

Mealio uses Firebase Authentication and Cloud Firestore.

To set up Firebase:

1. Create a project in the Firebase Console.
2. Register your application.
3. Add the required Firebase configuration files.
4. Enable the authentication providers used by the application.
5. Set up Cloud Firestore and configure its security rules.

## API Configuration

The application uses an AI API to provide meal recommendations and nutritional information.

Make sure to configure the required API key before using these features.
