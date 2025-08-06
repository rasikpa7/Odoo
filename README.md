

# Odoo Timer Application

A Flutter timer application built for tracking time spent on projects and tasks. This application demonstrates modern Flutter development practices including state management, navigation, and custom UI components.

![Odoo Timer App Screenshot 1](assets/github/odoo1.png)
![Odoo Timer App Screenshot 2](assets/github/odoo2.png)

## Features

- **Timer Management**: Create, start, pause, and stop timers
- **Project & Task Organization**: Associate timers with specific projects and tasks
- **Favorite Timers**: Mark important timers as favorites
- **Real-time Updates**: Live timer updates with accurate time tracking
- **Deep Linking**: Direct navigation to specific screens via URLs
- **Modern UI**: Clean, responsive design following Material Design principles

## Screens

### 1. Timer List Screen (`/`)
- Displays all timers in a scrollable list
- Shows timer status, total time, and project/task information
- Play/pause and stop controls for each timer
- Favorite toggle functionality
- Plus button to create new timers

### 2. Create Timer Screen (`/create`)
- Form to create new timers
- Project and task selection dropdowns
- Description input field
- Favorite checkbox option
- Validation and error handling

### 3. Task Details Screen (`/task/:taskId`)
- Task information display
- Timer controls and timesheet tracking
- Project and assignment details

## Technical Stack

- **Framework**: Flutter 3.8+
- **State Management**: Provider pattern
- **Navigation**: GoRouter for deep linking
- **Architecture**: Clean separation of concerns with models, providers, and UI layers

## Project Structure

```
lib/
├── models/           # Data models (Timer, Project, Task)
├── providers/        # State management (TimerProvider, DataProvider)
├── screens/          # UI screens
├── widgets/          # Reusable UI components
├── navigation/       # Routing configuration
├── theme/           # App theme and styling
└── main.dart        # App entry point
```

## Getting Started

### Prerequisites
- Flutter SDK 3.8.0 or higher
- Dart SDK 3.8.0 or higher

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd odoo
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the application:
```bash
flutter run
```

## State Management

The application uses Provider pattern for state management:

- **TimerProvider**: Manages timer state, including running timers and time tracking
- **DataProvider**: Manages projects and tasks data

## Navigation

Deep linking is supported with the following routes:
- `/` - Timer list screen
- `/create` - Create timer screen
- `/task/:taskId` - Task details screen

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## License

This project is for demonstration purposes as part of a technical assignment.
