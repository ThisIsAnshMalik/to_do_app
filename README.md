# Task Manager App

A beautiful and feature-rich task management application built with Flutter, featuring CRUD operations, local storage, notifications, and category management.

## 🚀 Features

### Core Functionality

- ✅ **Full CRUD Operations**: Create, Read, Update, and Delete tasks
- 💾 **Local Storage**: Persistent data storage using Hive
- 🔔 **Notifications**: Smart reminders for task due dates
- 🏷️ **Categories**: Organize tasks by Personal, Work, Shopping, Health, and Other
- ⚡ **Priority Levels**: Set task priority (Low, Medium, High)
- 📅 **Due Dates & Times**: Schedule tasks with specific deadlines
- ✨ **Task Completion**: Mark tasks as complete with celebration notifications

### State Management

- 🎯 **GetX**: Reactive state management for smooth performance
- 🔄 **Real-time Updates**: Instant UI updates on data changes
- 📊 **Statistics**: Track total, pending, and completed tasks

### User Interface

- 🎨 **Modern Design**: Clean Material Design 3 UI
- 🌈 **Category Filtering**: Filter tasks by category
- 👁️ **Toggle Completed**: Show/hide completed tasks
- 📱 **Responsive Layout**: Works on all screen sizes
- 🎭 **Priority Indicators**: Visual priority badges
- 📅 **Date Formatting**: Beautiful date and time displays

## 🛠️ Technologies Used

- **Flutter** - Cross-platform UI framework
- **GetX** (^4.6.6) - State management and navigation
- **Hive** (^2.2.3) - Fast, lightweight NoSQL database
- **Hive Flutter** (^1.1.0) - Hive integration for Flutter
- **Flutter Local Notifications** (^17.2.2) - Local push notifications
- **Timezone** (^0.9.4) - Timezone support for scheduled notifications
- **Intl** (^0.19.0) - Date and time formatting

## 📁 Project Structure

```
lib/
├── main.dart                      # App entry point and initialization
├── models/
│   ├── task.dart                  # Task model with Hive annotations
│   └── task.g.dart               # Generated Hive adapters
├── services/
│   ├── storage_service.dart       # Hive database operations
│   └── notification_service.dart  # Notification management
├── controllers/
│   └── task_controller.dart       # GetX controller for task management
└── screens/
    ├── home_screen.dart           # Main task list screen
    └── add_edit_task_screen.dart  # Add/Edit task form
```

## 🎯 Key Components

### Models

- **Task**: Main task model with properties like title, description, category, priority, due date, and completion status
- **TaskCategory**: Enum for task categories (Personal, Work, Shopping, Health, Other)
- **TaskPriority**: Enum for priority levels (Low, Medium, High)

### Services

- **StorageService**: Manages all Hive database operations (CRUD)
- **NotificationService**: Handles local notifications and scheduling

### Controllers

- **TaskController**: Manages task state, filtering, sorting, and business logic

### Screens

- **HomeScreen**: Displays task list with statistics, category filters, and actions
- **AddEditTaskScreen**: Form for creating and editing tasks

## 🚦 Getting Started

### Prerequisites

- Flutter SDK (3.8.1 or higher)
- Dart SDK
- Android Studio / VS Code
- iOS Simulator / Android Emulator

### Installation

1. Clone the repository:

```bash
git clone <repository-url>
cd to_do_app
```

2. Install dependencies:

```bash
flutter pub get
```

3. Generate Hive adapters:

```bash
dart run build_runner build --delete-conflicting-outputs
```

4. Run the app:

```bash
flutter run
```

## 📱 Usage

### Adding a Task

1. Tap the "Add Task" floating action button
2. Enter task title (required)
3. Add description (optional)
4. Select category (Personal, Work, Shopping, Health, Other)
5. Set priority level (Low, Medium, High)
6. Choose due date and time (optional)
7. Enable notification reminder (requires due date and time)
8. Tap "Add Task" to save

### Editing a Task

1. Tap on any task in the list
2. Modify the desired fields
3. Tap "Update Task" to save changes

### Completing a Task

- Tap the checkbox next to any task to mark it as complete
- A celebration notification will appear!

### Filtering Tasks

- Use the category chips at the top to filter by category
- Tap "All" to show all tasks
- Use the eye icon in the app bar to toggle completed tasks visibility

### Deleting Tasks

- Tap the delete icon on any task card
- Confirm the deletion in the dialog
- Or use "Clear Completed" in the menu to remove all completed tasks

## 🔔 Notifications

The app supports local notifications for task reminders:

- Schedule notifications for specific dates and times
- Receive alerts even when the app is closed
- Get celebration notifications when completing tasks
- Automatic notification cleanup when tasks are deleted

## 💾 Data Persistence

All tasks are stored locally using Hive database:

- Fast read/write operations
- No internet connection required
- Data persists across app restarts
- Efficient storage with type adapters

## 🎨 Customization

### Adding New Categories

Edit `lib/models/task.dart`:

```dart
enum TaskCategory {
  personal,
  work,
  shopping,
  health,
  other,
  yourNewCategory, // Add here
}
```

### Changing Theme

Edit `lib/main.dart`:

```dart
colorScheme: ColorScheme.fromSeed(
  seedColor: Colors.blue, // Change color here
  brightness: Brightness.light,
),
```

## 📝 License

This project is created for educational purposes.

## 👨‍💻 Developer

Built with ❤️ using Flutter

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
