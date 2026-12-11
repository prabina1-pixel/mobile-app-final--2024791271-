# 🍽️ Recipe Explorer – Flutter Mobile Application
## Student Information
Name: Kumal Prabina
Id: 2024791271

## 1. Project Overview

**Recipe Explorer** is a mobile application developed using Flutter and Dart. The application allows users to explore different recipes, search for meals, view recipe details, and save their favorite recipes for future reference.

The main purpose of this application is to help users discover meals easily and access cooking information through a simple and user-friendly mobile interface.

The application uses **TheMealDB API** to retrieve recipe information.

## 2. Project Objectives

- Develop a user-friendly recipe mobile application.
- Allow users to browse different food recipes.
- Provide a search function to find specific meals.
- Display detailed information about selected recipes.
- Allow users to save and manage favorite recipes.
- Practice Flutter mobile application development and API integration.

## 3. Main Features

### 🏠 Home Screen
- Display available recipes.
- Browse meal categories.
- Explore different food options.

### 🔍 Search Screen
- Search recipes by meal name.
- Retrieve matching recipes from the API.
- Display search results.

### 📖 Recipe Details
- Display recipe images.
- Show recipe names and descriptions.
- Provide ingredients and cooking instructions.

### ❤️ Favorites
- Save favorite recipes.
- View saved recipes.
- Store favorites locally using SharedPreferences.

### 👤 About Screen
- Display application information.
- Provide project and developer information.

### 🧭 Navigation
- Navigate between Home, Search, and Favorites screens.
- Use Flutter navigation to move between pages.

## 4. Technologies Used

| Technology | Purpose |
|---|---|
| Flutter | Mobile application framework |
| Dart | Programming language |
| TheMealDB API | Recipe data source |
| HTTP | API communication |
| JSON | Data handling |
| SharedPreferences | Local favorite storage |
| Android Studio | Android emulator |
| VS Code | Code development |
| Git & GitHub | Version control |

## 5. API Integration

This application uses TheMealDB API to retrieve recipe information.

**API Base URL:**

`https://www.themealdb.com/api/json/v1/1`

The API provides:
- Meal search results.
- Meal categories.
- Meal details.
- Recipe ingredients.
- Cooking instructions.
- Meal images.

API documentation: https://www.themealdb.com/api.php

## 6. Project Structure

```text
final_project/
│
├── lib/
│   ├── main.dart
│   │
│   ├── models/
│   │
│   ├── services/
│   │   ├── meal_api.dart
│   │   └── favorites_storage.dart
│   │
│   ├── screens/
│   │   ├── home_screen.dart
│   │   ├── search_screen.dart
│   │   ├── favorites_screen.dart
│   │   ├── meal_detail_screen.dart
│   │   └── about_screen.dart
│   │
│   └── widgets/
│
├── android/
├── ios/
├── test/
├── assets/
│
├── pubspec.yaml
└── README.md
```

## 7. Installation and Setup

### Requirements

- Flutter SDK
- Dart SDK
- Visual Studio Code
- Android Studio
- Android Emulator or Android Device
- Internet connection

### Step 1: Clone the Repository

```bash
git clone YOUR_GITHUB_REPOSITORY_URL
```

### Step 2: Open the Project

```bash
cd final_project
```

### Step 3: Install Dependencies

```bash
flutter pub get
```

### Step 4: Check Flutter Configuration

```bash
flutter doctor
```

### Step 5: Check Available Devices

```bash
flutter devices
```

### Step 6: Run the Application

```bash
flutter run
```

## 8. Testing

The application can be tested by performing the following activities:

1. Launch the application.
2. Check whether recipes appear on the Home screen.
3. Browse different meal categories.
4. Search for a particular recipe.
5. Open a recipe to view its details.
6. Add a recipe to Favorites.
7. Restart the application and check whether favorite recipes remain saved.
8. Navigate between all application screens.

Run Flutter analysis:

```bash
flutter analyze
```

Run automated tests:

```bash
flutter test
```

## 9. Expected Results

After successfully running the application, users should be able to:

- Browse different recipes.
- Search for their preferred meals.
- View recipe details and ingredients.
- Access cooking instructions.
- Save favorite recipes locally.
- Navigate smoothly between application screens.

## 10. Future Improvements

- Add user registration and login.
- Add personalized recipe recommendations.
- Include cooking videos.
- Add meal planning functionality.
- Provide nutritional information.
- Improve the user interface and experience.

## 11. Conclusion

Recipe Explorer is a Flutter-based mobile application designed to make discovering and exploring recipes easier and more convenient.

Through this project, we demonstrate the practical use of Flutter, Dart, REST API integration, JSON data handling, local data storage, and mobile application navigation.

This project also provides practical experience in developing, testing, and managing a complete mobile application.

---

**Project Name:** Quick Recipe  
**Platform:** Android Mobile Application  
**Framework:** Flutter  
**Programming Language:** Dart  
**API:** TheMealDB  
**Version:** 1.0.0

**Developed as a Flutter Mobile Application Project.**

Screenshots

Home Page
![Home page](screenshots/Screenshot%202026-12-11%20at%201.05.53 PM.png)

Meal list
![Meals ](screenshots/Screenshot%202026-12-11%20at%201.06.55 PM.png)

Favorites
![Favorite Page](screenshots/Screenshot%202026-12-11%20at%201.08.30 PM.png)
![Favorite Page](screenshots/Screenshot%202026-12-11%20at%201.09.03 PM.png)