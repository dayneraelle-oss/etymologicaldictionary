# Etymological Dictionary

A Flutter app for browsing and managing an etymological dictionary with Firebase integration.

## Features

- Browse words with definitions, etymology, examples, synonyms, and antonyms
- Search functionality
- Add new words
- User authentication
- Pull-to-refresh

## Setup

1. **Install Flutter**: Make sure you have Flutter installed. [Get started](https://flutter.dev/docs/get-started/install)

2. **Firebase Setup**:
   - Create a Firebase project at [Firebase Console](https://console.firebase.google.com/)
   - Enable Authentication (Email/Password)
   - Enable Firestore Database
   - Enable Storage (if needed for images)
   - Add your app (Android/iOS/Web) in Firebase project settings

3. **Configure Firebase**:
   - Run `flutterfire configure` in the project directory
   - Or manually update `lib/firebase_options.dart` with your Firebase config values from the console

4. **Firestore Rules** (example):
   ```
   rules_version = '2';
   service cloud.firestore {
     match /databases/{database}/documents {
       match /words/{word} {
         allow read, write: if request.auth != null;
       }
     }
   }
   ```

5. **Install Dependencies**:
   ```
   flutter pub get
   ```

6. **Run the App**:
   ```
   flutter run
   ```

## Project Structure

- `lib/main.dart`: App entry point with Firebase initialization and auth state management
- `lib/screens/`: UI screens (Home, Word Details, Add Word, Login)
- `lib/models/`: Data models (WordModel)
- `lib/services/`: Firebase services (Auth, Firestore, Storage)
- `lib/widgets/`: Reusable widgets (SearchBar, WordCard)

## Usage

- Register/Login with email and password
- View the list of words
- Search for specific words
- Tap on a word to see details
- Add new words using the + button
- Pull down to refresh the list
- Logout using the logout button in the app bar
