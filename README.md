# ai_flutter

A new Flutter project.

## Flappy Bird Game (Page1)

- Converted Page1 to a Flappy Bird game using Flame engine.
- Bird falls with gravity and can flap on tap.
- Pipes move from right to left with randomized heights (50-400px).
- Pipe gaps start between 150-250px randomly and increase by 100px every 10 seconds for progressive difficulty.
- Game speed increases by 1 unit every 10 seconds.
- Collision detection ends the game.
- Game over screen allows entering name and saving score to Firebase Firestore.
- Firebase integration for saving and retrieving scores.
- Hot reload supported during development.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Project Progress and Completed Tasks

### ✅ Completed Tasks
- [x] Create Flutter project named "ai_flutter"
- [x] Add GetX dependency to pubspec.yaml
- [x] Install dependencies with flutter pub get
- [x] Create clean architecture folder structure (data, domain, presentation)
- [x] Create NavigationController using GetX for state management
- [x] Create 5 pages (Page1, Page2, Page3, Page4, Page5)
- [x] Create MainPage with bottom navigation bar
- [x] Update main.dart to use GetX and MainPage
- [x] Implement navigation between 5 pages using GetX state management
- [x] Add Flame game engine and Firebase dependencies to pubspec.yaml
- [x] Run flutter pub get for new dependencies
- [x] Initialize Firebase in main.dart
- [x] Create Firebase service in lib/data/firebase_service.dart for saving/retrieving scores
- [x] Create score model in lib/domain/score_model.dart
- [x] Convert Page1.dart to Flappy Bird game using Flame engine
- [x] Implement Flappy Bird mechanics: bird with gravity, tap to flap, pipes moving left, collision detection
- [x] Add real-time score display (time survived)
- [x] Implement game over dialog with name input and score saving to Firebase
- [x] Add increasing speed feature: speed increases by 1 unit every 10 seconds
- [x] Add Firebase config files (google-services.json for Android, GoogleService-Info.plist for iOS)
- [x] Update TODO.md with all completed tasks
- [x] Add pull-to-refresh functionality on Score page (Page2) to refresh high scores from Firebase

### 📋 Project Structure
```
ai_flutter/
├── lib/
│   ├── data/
│   │   └── firebase_service.dart
│   ├── domain/
│   │   └── score_model.dart
│   ├── presentation/
│   │   ├── controllers/
│   │   │   └── navigation_controller.dart
│   │   ├── pages/
│   │   │   ├── main_page.dart
│   │   │   ├── page1.dart (Flappy Bird game)
│   │   │   ├── page2.dart
│   │   │   ├── page3.dart
│   │   │   ├── page4.dart
│   │   │   └── page5.dart
│   │   └── widgets/
│   ├── main.dart
├── android/app/google-services.json
├── ios/Runner/GoogleService-Info.plist
├── pubspec.yaml
├── TODO.md
└── README.md
```

### 🚀 How to Run
1. Navigate to the project directory: `cd ai_flutter`
2. Ensure Firebase project is set up and config files are in place
3. Run the app: `flutter run`

### 📱 Features Implemented
- Clean Architecture structure
- GetX state management exclusively
- Bottom navigation bar with 2 items: Game and Score
- Navigation between Game and Score pages
- **Flappy Bird Game on Game page:**
  - Bird with gravity physics
  - Tap to flap/jump
  - Pipes that move left with collision detection
  - Real-time score display (time survived in seconds)
  - Increasing difficulty: speed increases every 10 seconds
  - Pipe randomization: heights 50-400px, gaps increase by 100px with each speed increase
  - Game over screen with name input
  - Score saving to Firebase Firestore
- **Score Page:**
  - Displays high scores from Firebase
  - Shows player name, play count, and time survived
  - Sorted by highest score
  - Pull-to-refresh functionality to reload scores
- Firebase integration for data persistence
- Flame game engine for smooth game performance

### 🎮 Flappy Bird Game Details
- **Controls:** Tap anywhere on the screen to make the bird flap
- **Objective:** Avoid pipes and survive as long as possible
- **Scoring:** Score is based on time survived (in seconds)
- **Difficulty:** Speed increases by 1 pixel/second every 10 seconds
- **Pipe Randomization:** Pipe heights range from 50-400px, gaps start at 150px and increase by 100px for each speed increase for progressive difficulty
- **Firebase Features:**
  - Save score with player name
  - Store high scores in Firestore
  - Track play count

### 🔧 Dependencies Added
- `flame: ^1.10.0` - Game engine for Flutter
- `firebase_core: ^2.24.2` - Firebase core functionality
- `cloud_firestore: ^4.14.0` - Firebase Firestore for data storage
