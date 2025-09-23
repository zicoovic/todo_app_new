# Task Management Widget - Challenge 1

A Flutter application demonstrating Clean Architecture principles with interactive task management features.

## Features

### Core Functionality

- **Swipe to Delete**: Users can swipe tasks from right to left to delete them
- **Drag to Reorder**: Tasks can be reordered by dragging using the handle icon
- **Confirmation Dialog**: Shows confirmation dialog before deleting any task
- **Undo Functionality**: Provides undo option via SnackBar after deletion
- **Priority System**: Tasks have color-coded priorities (Urgent, High, Medium, Low)
- **Persistent Storage**: Tasks are saved using SharedPreferences

### Requirements Implemented

- ✅ Dismissible widget for swipe-to-delete functionality
- ✅ ReorderableListView for drag-to-reorder
- ✅ Confirmation dialog before deletion
- ✅ Undo functionality using SnackBar
- ✅ Sample tasks included

## Architecture

### Clean Architecture Structure

```
lib/
├── features/
│   ├── data/
│   │   ├── models/
│   │   │   └── todo.dart
│   │   └── service/
│   │       └── todo_service.dart
│   └── presentation/
│       ├── screens/
│       │   └── home_screen.dart
│       └── widgets/
│           ├── custom_bottom_sheet.dart
│           ├── custom_form_field.dart
│           └── todo_list_widget.dart
└── main.dart
```

This structure follows Clean Architecture principles with clear separation between data and presentation layers.

### Layer Responsibilities

- **Data Layer**: Todo model and TodoService for data management
- **Presentation Layer**: Screens and widgets for UI components
- **Service Layer**: Business logic and data persistence

## Technical Implementation

### Key Widgets Used

- **ReorderableListView**: Enables drag-to-reorder functionality
- **Dismissible**: Provides swipe-to-delete feature
- **AlertDialog**: Shows confirmation before deletion
- **SnackBar**: Displays undo option
- **SharedPreferences**: Persists data locally

### Priority System

Tasks are categorized by priority levels:

- **Urgent** (Red)
- **High** (Orange)
- **Medium** (Amber)
- **Low** (Green)

## Usage

1. **Add Task**: Tap the floating action button to add new tasks
2. **Delete Task**: Swipe task from right to left, confirm deletion
3. **Undo Delete**: Tap "Undo" in the SnackBar that appears after deletion
4. **Reorder Tasks**: Use the drag handle icon to reorder tasks
5. **View Priority**: Tasks are color-coded based on their priority level

## Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  shared_preferences: ^2.2.2
```

## Screenshots

<table>
<tr>
<td><img src="screenshots/main-screen.png" width="200" alt="Main Screen"/></td>
<td><img src="screenshots/add-task.png" width="200" alt="Add Task"/></td>
<td><img src="screenshots/delete-confirmation.png" width="200" alt="Delete Dialog"/></td>
<td><img src="screenshots/undo-feature.png" width="200" alt="Undo SnackBar"/></td>
<td><img src="screenshots/no-tasks.png" width="200" alt="No Tasks"/></td>
</tr>
<tr>
<td align="center">Main Screen</td>
<td align="center">Add Task</td>
<td align="center">Delete Confirmation</td>
<td align="center">Undo Feature</td>
<td align="center">No Tasks</td>
</tr>
</table>

## Getting Started

1. Clone the repository
2. Run `flutter pub get`
3. Run `flutter run`

## Sample Data

The app includes sample tasks on first run:

- Buy milk (Urgent)
- Buy eggs (Urgent)
- Additional sample task (varies by priority)

## Future Enhancements

- Task completion status
- Due dates and reminders
- Search and filter functionality
- Categories and tags
- Cloud synchronization
