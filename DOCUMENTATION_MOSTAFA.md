# Task Management & To-Do List App - Documentation

## Student Information

**Student Name:** Mostafa Ali Mostafa  
**Student ID:** 2305616  
**Course:** Mobile App UI Implementation  
**Assignment:** Individual Task - Flutter UI Implementation

---

## Project Overview

This is a comprehensive Flutter application for managing tasks and projects with a modern, user-friendly interface. The app provides a complete solution for organizing daily tasks, tracking project progress, and maintaining productivity.

---

## Technical Specifications

### Framework & Language
- **Framework:** Flutter (Latest Stable Version)
- **Language:** Dart 3.0+
- **Platform:** Cross-platform (iOS, Android, Web)

### Architecture Pattern
- **Pattern:** Component-based Architecture
- **State Management:** Service-based (TaskService)
- **Navigation:** Named Routes with Navigator.pushNamed

---

## Project Structure

```
/lib
├── main.dart                    # Application entry point
├── routes/
│   └── app_routes.dart         # Centralized route definitions
├── views/                       # Screen components (10 screens)
│   ├── onboarding_view.dart    # Welcome/Onboarding screen
│   ├── home_view.dart          # Main dashboard
│   ├── add_project_view.dart   # Create new project
│   ├── add_task_view.dart      # Create new task
│   ├── today_tasks_view.dart   # Daily tasks with filters
│   ├── calendar_view.dart      # Monthly calendar view
│   ├── notifications_view.dart # Notification center
│   ├── profile_view.dart       # User profile & settings
│   ├── project_details_view.dart # Project details & tasks
│   └── task_details_view.dart  # Task details & management
├── widgets/                     # Reusable UI components
│   ├── project_card.dart       # Project display card
│   ├── task_card.dart          # Task display card
│   ├── custom_button.dart      # Custom button widget
│   └── bottom_nav_bar.dart    # Bottom navigation bar
├── models/                      # Data models
│   └── task_model.dart         # Task & Project data structures
├── services/                    # Business logic layer
│   └── task_service.dart       # Task & Project management service
└── themes/                      # UI theme configuration
    └── app_theme.dart          # Colors, fonts, and styling
```

---

## Features Implementation

### 1. Onboarding Screen
- **Purpose:** First-time user experience
- **Components:**
  - Gradient illustration container
  - Welcome message with app description
  - "Get Started" button with navigation
- **Navigation:** Routes to HomeView

### 2. Home Screen
- **Purpose:** Main dashboard showing overview
- **Components:**
  - User greeting header with avatar
  - Today's progress card with gradient background
  - In-progress tasks section
  - Project groups with progress indicators
- **Features:**
  - Real-time progress calculation
  - Quick navigation to tasks
  - Floating action button for adding projects

### 3. Add Project Screen
- **Purpose:** Create new projects
- **Form Fields:**
  - Task Group (dropdown)
  - Project Name (required)
  - Description (optional)
  - Start Date & End Date (date pickers)
  - Logo selection
- **Validation:** Form validation with error handling
- **Data Persistence:** Saves to TaskService

### 4. Add Task Screen
- **Purpose:** Create new tasks
- **Form Fields:**
  - Project selection (dropdown)
  - Task Title (required)
  - Description (optional)
  - Date & Time pickers
  - Status selection
- **Validation:** Required field validation
- **Integration:** Links tasks to projects

### 5. Today's Tasks Screen
- **Purpose:** View and filter daily tasks
- **Features:**
  - Horizontal date picker (7 days)
  - Filter buttons (All, To do, In Progress, Completed)
  - Task list with status indicators
  - Time display for each task
- **Interactions:** Tap to view task details

### 6. Calendar View
- **Purpose:** Monthly calendar with task overview
- **Features:**
  - Month navigation (previous/next)
  - Grid-based calendar layout
  - Task indicators on dates
  - Selected date task list
  - Today highlight
- **Visual Indicators:** Dots on dates with tasks

### 7. Notifications Screen
- **Purpose:** View and manage notifications
- **Features:**
  - Notification list with icons
  - Read/Unread status
  - Swipe to delete
  - Mark all as read
  - Time ago display
- **Types:** Task reminders, project updates, deadlines

### 8. Profile Screen
- **Purpose:** User profile and app settings
- **Sections:**
  - Profile header with avatar
  - Statistics (Projects, Tasks, Completed)
  - Settings menu:
    - Edit Profile
    - Notification Settings
    - Dark Mode toggle
    - Language selection
    - Help & Support
    - About
  - Logout button

### 9. Project Details Screen
- **Purpose:** View project information and tasks
- **Components:**
  - Project information card
  - Description display
  - Timeline (start/end dates)
  - Task list for the project
  - Edit and delete actions
- **Navigation:** Tap tasks to view details

### 10. Task Details Screen
- **Purpose:** View and manage individual tasks
- **Features:**
  - Task title and project name
  - Status selection (To Do, In Progress, Completed)
  - Date and time display
  - Mark as completed button
  - Delete task option
- **Status Management:** Real-time status updates

---

## Widget Architecture

### Reusable Components

#### 1. ProjectCard Widget
- **Location:** `lib/widgets/project_card.dart`
- **Purpose:** Display project information
- **Props:**
  - `Project project` - Project data model
- **Features:**
  - Project name and task count
  - Linear progress indicator
  - Progress percentage badge
  - Clickable to view details

#### 2. TaskCard Widget
- **Location:** `lib/widgets/task_card.dart`
- **Purpose:** Display task information
- **Props:**
  - `Task task` - Task data model
- **Features:**
  - Task title and project name
  - Status indicator with icon
  - Status badge
  - Left border color coding

#### 3. CustomButton Widget
- **Location:** `lib/widgets/custom_button.dart`
- **Purpose:** Customizable button component
- **Props:**
  - `String text` - Button label
  - `VoidCallback onPressed` - Action handler
  - `bool isOutlined` - Style variant
- **Variants:** Solid and outlined styles

#### 4. BottomNavBar Widget
- **Location:** `lib/widgets/bottom_nav_bar.dart`
- **Purpose:** Bottom navigation bar
- **Props:**
  - `int selectedIndex` - Active tab index
  - `Function(int) onItemTapped` - Tab selection handler
- **Tabs:** Home, Calendar, Add, Notifications, Profile

---

## Data Models

### Task Model
```dart
class Task {
  String id;
  String title;
  String projectName;
  DateTime time;
  TaskStatus status; // enum: todo, inProgress, completed
}
```

### Project Model
```dart
class Project {
  String id;
  String name;
  int totalTasks;
  int completedTasks;
  String? description;
  DateTime? startDate;
  DateTime? endDate;
  String? logo;
  
  // Computed properties
  double progress; // completedTasks / totalTasks
  int progressPercentage; // progress * 100
}
```

---

## State Management

### TaskService
- **Pattern:** Singleton Service
- **Location:** `lib/services/task_service.dart`
- **Responsibilities:**
  - Store projects and tasks in memory
  - Provide CRUD operations
  - Filter tasks by date, status, project
  - Calculate progress statistics

### Methods:
- `addProject(Project)` - Create new project
- `updateProject(Project)` - Update existing project
- `deleteProject(String)` - Remove project
- `addTask(Task)` - Create new task
- `updateTask(Task)` - Update existing task
- `deleteTask(String)` - Remove task
- `getTasksByProject(String)` - Filter by project
- `getTasksByDate(DateTime)` - Filter by date
- `getTasksByStatus(TaskStatus)` - Filter by status

---

## Navigation Flow

```
OnboardingView (/)
    ↓ Navigator.pushNamed(AppRoutes.home)
HomeView (/home)
    ├─→ AddProjectView (/add-project) [FAB]
    ├─→ TodayTasksView (/today-tasks) [Button]
    ├─→ CalendarView (/calendar) [BottomNav]
    ├─→ NotificationsView (/notifications) [BottomNav]
    ├─→ ProfileView (/profile) [BottomNav]
    └─→ ProjectDetailsView (/project-details) [Tap ProjectCard]
        └─→ TaskDetailsView (/task-details) [Tap Task]
            └─→ AddTaskView (/add-task) [FAB]
```

### Navigation Implementation
All navigation uses `Navigator.pushNamed()`:
- Routes defined in `app_routes.dart`
- Arguments passed via `ModalRoute.of(context)!.settings.arguments`
- Return navigation with `Navigator.pop()`

---

## UI Design System

### Color Palette
- **Primary Purple:** `#6C5CE7`
- **Light Purple:** `#9B8AFF`
- **Background:** `#F5F5F5`
- **Card Color:** `#FFFFFF`
- **Text Primary:** `#2D3436`
- **Text Secondary:** `#636E72`
- **Border Color:** `#E0E0E0`
- **Progress Background:** `#E0E0E0`

### Typography
- **Font Family:** Roboto (Material Design default)
- **Headings:** Bold, 18-28px
- **Body:** Regular, 14-16px
- **Captions:** Regular, 12-14px

### Component Styles
- **Border Radius:** 12-20px (rounded containers)
- **Elevation:** 0-4px (subtle shadows)
- **Spacing:** 8px, 12px, 16px, 20px, 24px grid
- **Icons:** Material Icons, 20-24px

---

## Key Features & Functionality

### ✅ CRUD Operations
- **Create:** Add projects and tasks
- **Read:** View projects, tasks, calendar
- **Update:** Edit task status, project details
- **Delete:** Remove projects and tasks

### ✅ Filtering & Search
- Filter tasks by status (All, To do, In Progress, Completed)
- Filter tasks by date
- Filter tasks by project

### ✅ Progress Tracking
- Project progress percentage
- Daily task completion rate
- Visual progress indicators (circular & linear)

### ✅ User Experience
- Smooth navigation transitions
- Intuitive UI/UX design
- Responsive layouts
- Error handling and validation
- Success feedback (SnackBars)

---

## Requirements Compliance

### ✅ Technical Requirements
- [x] Flutter (latest stable version)
- [x] Minimum 3 pages (10+ implemented)
- [x] Navigator.pushNamed used throughout
- [x] Reusable widgets in separate files
- [x] Proper folder structure (views, widgets, models, routes, services, themes)
- [x] Same colors as Figma design
- [x] Rounded containers and modern styling

### ✅ Visual Requirements
- [x] Primary purple color scheme maintained
- [x] Roboto font family
- [x] Rounded container boxes
- [x] Consistent button styles
- [x] Task cards with status indicators
- [x] Modern gradient effects

### ✅ Academic Requirements
- [x] Flutter source code (complete project)
- [x] Widget Architecture documentation (this file)
- [x] Navigation flow documented
- [x] Component structure explained

---

## Installation & Setup

### Prerequisites
- Flutter SDK (3.0+)
- Dart SDK (3.0+)
- Android Studio / VS Code
- Android/iOS emulator or physical device

### Steps
1. Clone the repository
2. Navigate to project directory
3. Install dependencies:
   ```bash
   flutter pub get
   ```
4. Run the app:
   ```bash
   flutter run
   ```

---

## Code Quality

### Best Practices Followed
- ✅ Separation of concerns (views, widgets, services)
- ✅ Reusable component architecture
- ✅ Consistent naming conventions
- ✅ Proper error handling
- ✅ Form validation
- ✅ Code comments where needed
- ✅ Clean code structure

### Performance Optimizations
- Efficient list rendering
- Minimal rebuilds
- Optimized widget tree
- Memory-efficient state management

---

## Future Enhancements

Potential improvements for future versions:
- [ ] Local database persistence (SQLite/Hive)
- [ ] Cloud sync functionality
- [ ] Task reminders and notifications
- [ ] Team collaboration features
- [ ] Dark mode implementation
- [ ] Task categories and tags
- [ ] Export/Import functionality
- [ ] Analytics and reporting

---

## Conclusion

This Task Management application demonstrates a complete Flutter implementation with:
- **10+ fully functional screens**
- **Comprehensive CRUD operations**
- **Modern UI/UX design**
- **Clean architecture**
- **Reusable components**
- **Proper state management**

The application is production-ready and follows Flutter best practices while maintaining the design requirements from the Figma prototype.

---

**Developed by:** Mostafa Ali Mostafa  
**Student ID:** 2305616  
**Date:** 2025

