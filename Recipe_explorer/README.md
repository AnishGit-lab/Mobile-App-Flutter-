# 🍽️ MoM Recipe – Recipe Explorer App

**A Flutter-based recipe discovery application powered by TheMealDB API.**

MoM Recipe is a mobile application developed as an individual final project for the **Mobile App Design (Flutter), Semester 2026-2** course.

The application helps users discover meals from different categories, explore recipes, view ingredients and cooking instructions, search for meals, and save their favorite recipes for later.

---

## 👨‍💻 Author Information

| Detail | Information |
|---|---|
| **Student Name** | Kandel Anish |
| **Student ID** | 2024891090 |
| **Project Name** | MoM Recipe |
| **Course** | Mobile App Design (Flutter) |
| **Semester** | 2026-2 |
| **Development Framework** | Flutter |
| **Programming Language** | Dart |

---

## 📱 About the Project

MoM Recipe is designed to make discovering and preparing meals easier through a simple and user-friendly mobile interface.

Users can browse different food categories, select a meal, and view its complete recipe information, including ingredients, measurements, cooking instructions, and related details.

The application retrieves recipe information from the public TheMealDB API and provides features such as favorites, search, random recipe discovery, and dark mode.

---

## ✨ Main Features

### 1. Home Screen
- Displays available recipe categories.
- Shows category images and names.
- Allows users to select a category and explore its meals.
- Includes a random recipe feature.
- Supports pull-to-refresh to reload categories.

### 2. Category Meal List
- Displays meals belonging to the selected category.
- Shows meal thumbnails and names.
- Allows users to select a meal to view its complete recipe.
- Supports pull-to-refresh to reload meals.

### 3. Meal Detail Screen
- Displays the selected meal image and name.
- Shows meal category and country/area information.
- Displays ingredients and their measurements.
- Presents cooking instructions as individually numbered steps.
- Provides a YouTube video link when available.
- Allows users to add or remove meals from Favorites.

### 4. Search Recipes
- Allows users to search for meals by name.
- Displays matching recipes.
- Handles empty search results with a readable message.

### 5. Favorites
- Allows users to save their favorite recipes.
- Displays saved recipes in a dedicated Favorites section.
- Supports removing recipes from Favorites.
- Uses SharedPreferences to preserve favorites between app launches.

### 6. Random Recipe
- Provides a button to discover a random meal.
- Fetches a random recipe from TheMealDB.
- Opens the complete recipe details.

### 7. Dark Mode
- Supports light and dark themes.
- Provides a more comfortable viewing experience in different lighting conditions.

### 8. About
- Provides information about the application and its developer.
- Displays the author's name, student ID, and profile photo.

### 9. Error Handling and User Experience
- Displays loading indicators while retrieving information.
- Provides error messages and retry options when requests fail.
- Handles categories or searches with no available results.
- Uses a clean and easy-to-navigate interface.

---

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| **Flutter** | Mobile application framework |
| **Dart** | Programming language |
| **TheMealDB API** | Recipe and meal information |
| **HTTP** | API communication |
| **SharedPreferences** | Local storage for favorite recipes |
| **URL Launcher** | Opens external YouTube video links |
| **Material Design** | Application interface and UI components |
| **Android Studio** | Android emulator and development environment |
| **Visual Studio Code** | Source code editing |

---

## 🌐 API Information

This application uses the public **TheMealDB API** to retrieve recipe information.

**API Base URL:**

https://www.themealdb.com/api/json/v1/1

The following API endpoints are used:

| Endpoint | Description |
|---|---|
| `/categories.php` | Retrieves available meal categories |
| `/filter.php?c=Seafood` | Retrieves meals from a selected category |
| `/lookup.php?i=52772` | Retrieves complete meal details |
| `/search.php?s=chicken` | Searches meals by name |
| `/random.php` | Retrieves a random meal |
| `/filter.php?a=Italian` | Retrieves meals by area/country |

**API Provider:** [TheMealDB](https://www.themealdb.com/)

---

## 📂 Project Structure

The main application source code is organized as follows:

```text
Recipe_explorer/
│
├── android/
│
├── assets/
│   └── images/
│       └── MY_pp_Photo.jpg
│
├── lib/
│   ├── main.dart
│   │
│   ├── models/
│   │   ├── category.dart
│   │   └── meal.dart
│   │
│   ├── services/
│   │   ├── meal_api.dart
│   │   └── favorites_storage.dart
│   │
│   ├── screens/
│   │   ├── home_screen.dart
│   │   ├── meal_list_screen.dart
│   │   ├── meal_detail_screen.dart
│   │   ├── search_screen.dart
│   │   ├── favorites_screen.dart
│   │   └── about_screen.dart
│   │
│   └── widgets/
│       └── meal_card.dart
│
├── pubspec.yaml
├── pubspec.lock
├── README.md
└── .gitignore
```

---

## ⚙️ Requirements

Before running the application, make sure you have installed:

- Flutter SDK
- Dart SDK (included with Flutter)
- Android Studio or Visual Studio Code
- Android emulator or a physical Android device
- Internet connection

**Flutter version used for development:**

```text
Flutter 3.50.1
Dart 3.14.0
```

---

## 🚀 How to Run the Project

Follow these steps to run MoM Recipe on your computer.

### Step 1: Clone the Repository

```bash
git clone YOUR_GITHUB_REPOSITORY_URL
```

### Step 2: Open the Project Folder

```bash
cd Recipe_explorer
```

### Step 3: Install Dependencies

```bash
flutter pub get
```

### Step 4: Connect an Android Device or Start an Emulator

Make sure your Android emulator is running or your Android device is connected.

To check available devices:

```bash
flutter devices
```

### Step 5: Run the Application

```bash
flutter run
```

The application should now launch on your selected device.

---

## 📸 Application Screenshots

Add screenshots of the running application in a folder named `screenshots` in the project root.

Suggested screenshots:

| Screenshot | Description |
|---|---|
| `home.png` | Home screen displaying recipe categories |
| `category_meals.png` | Meals displayed in a selected category |
| `meal_details.png` | Complete recipe with ingredients and instructions |
| `search.png` | Recipe search screen |
| `favorites.png` | Saved favorite recipes |
| `dark_mode.png` | Application in dark mode |
| `about.png` | About screen showing author information |

Example Markdown for displaying screenshots:

```markdown
### Home Screen
![Home Screen](screenshots/home.png)

### Category Meals
![Category Meals](screenshots/category_meals.png)

### Meal Details
![Meal Details](screenshots/meal_details.png)

### Favorites
![Favorites](screenshots/favorites.png)
```

*Note: Add your actual emulator screenshots to the `screenshots` folder before submitting the project.*

---

## 🔒 Internet Permission

The application requires internet access to retrieve recipe information from TheMealDB API.

The following permission is included in the Android manifest:

```xml
<uses-permission android:name="android.permission.INTERNET"/>
```

---

## 🎯 Learning Objectives

Through the development of MoM Recipe, the following Flutter and mobile application development concepts were practiced:

- Building mobile user interfaces using Flutter.
- Using Dart classes and object-oriented programming.
- Creating and navigating between multiple screens.
- Retrieving data from REST APIs.
- Parsing JSON responses into Dart model objects.
- Managing application state using `setState`.
- Saving data locally using SharedPreferences.
- Handling loading states, errors, and empty results.
- Implementing light and dark themes.
- Integrating external links using URL Launcher.
- Organizing application code into models, services, screens, and reusable widgets.

---

## 🔮 Future Improvements

Possible future improvements include:

- Adding recipe filtering by ingredients.
- Providing more advanced search options.
- Adding meal planning and weekly meal schedules.
- Allowing users to create personal recipes.
- Adding nutritional information.
- Supporting additional languages.

---

## 🙏 Acknowledgements

- **TheMealDB** – For providing the public recipe API and meal information.
- **Flutter** – For the mobile application development framework.
- **Dart** – For the programming language and development tools.
- **Mobile App Design (Flutter) Course** – For the project requirements and learning experience.

---

## 📄 License

This project was developed for educational purposes as part of the Mobile App Design (Flutter) final project.

Recipe information and images are retrieved from TheMealDB API and remain subject to their respective terms and ownership.

---

**Developed by Kandel Anish**  
**Student ID: 2024891090**  
**Project: MoM Recipe – Recipe Explorer App**