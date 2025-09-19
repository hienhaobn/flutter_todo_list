# Flutter Task Management App

A modern task management application built with Flutter and Provider for state management. This project demonstrates best practices for building scalable Flutter applications using the Provider pattern.

## 🌟 Features

- Task Management
  - Create, delete, and manage tasks
  - Mark tasks as complete/incomplete
- Analytics Dashboard
  - Visual task completion statistics
  - Progress tracking
- Favorite Tasks
  - Save important tasks for quick access
- Theme Support
  - Light/Dark mode toggle
  - Consistent design language
- Bottom Navigation
  - Intuitive navigation between screens
  - Persistent state across navigation

## 🏗️ Architecture

The project follows a clean architecture pattern with clear separation of concerns:

```
lib/
├── models/          # Data models
├── providers/       # State management
├── screens/         # UI screens
│   └── main/       # Main tab screens
│       └── widgets/ # Reusable widgets
└── navigator/       # Navigation logic
```

### State Management

The app uses Provider pattern for state management with the following providers:
- `TaskProvider`: Manages task data and operations
- `NavigationProvider`: Handles bottom navigation state
- `ThemeProvider`: Manages app theme settings

## 🚀 Getting Started

### Prerequisites

- Flutter (latest stable version)
- Dart SDK
- iOS Simulator or Android Emulator

### Installation

1. Clone the repository:
```bash
git clone https://github.com/hienhaobn/flutter_todo_list.git
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

## 🛠️ Technical Details

### Dependencies

- `provider: ^6.1.1`: State management solution
- `flutter_sdk`: UI toolkit

### Key Components

1. **Task Model**
   - Unique identifier
   - Title
   - Completion status
   - Creation timestamp

2. **Provider Structure**
   ```dart
   MultiProvider(
     providers: [
       ChangeNotifierProvider(create: (_) => TaskProvider()),
       ChangeNotifierProvider(create: (_) => ThemeProvider()),
       ChangeNotifierProvider(create: (_) => NavigationProvider()),
     ],
   )
   ```

3. **Screen Organization**
   - HomeScreen: Main task list
   - AnalyticsScreen: Task statistics
   - FavoriteScreen: Saved tasks
   - ProfileScreen: User settings

## 🧪 Testing

```bash
flutter test
```

The project includes widget tests to ensure UI components work as expected.

## 📱 Screenshots

![Example App](https://github.com/hienhaobn/flutter_todo_list/blob/main/readme_assets/screen_shot.png)

## 🤝 Contributing

1. Fork the Project
2. Create your Feature Branch (`git checkout -b feature/AmazingFeature`)
3. Commit your Changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the Branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details

## 🙏 Acknowledgments

- Flutter Team for the amazing framework
- Provider package maintainers
- The Flutter community for continuous support

## 📞 Contact

Your Name - [@hienhao](https://twitter.com/yourusername)
