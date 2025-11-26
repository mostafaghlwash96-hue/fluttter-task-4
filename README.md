# Task Management & To-Do List App

A beautiful Flutter application for managing tasks and projects with a modern UI design.

## Student Information

**Student Name:** Mohamed Osama  
**Student ID:** 2305180  
**Course:** Mobile App UI Implementation

## Features

- ✅ Onboarding/Splash Screen
- 🏠 Home Screen with project overview and progress tracking
- ➕ Add Project Screen with form validation
- ➕ Add Task Screen with date/time picker
- 📅 Today's Tasks Screen with date picker and filters
- 📆 Calendar View with monthly view and task indicators
- 🔔 Notifications Screen with swipe to delete
- 👤 Profile Screen with settings and statistics
- 📋 Project Details Screen with all project tasks
- 📝 Task Details Screen with status management
- 🗑️ Delete/Edit functionality for projects and tasks
- 💾 State Management with TaskService
- 🎨 Modern purple-themed UI matching Figma design
- 📱 Responsive design with reusable widgets

## Project Structure

```
/lib
├── main.dart                    # App entry point
├── routes/
│   └── app_routes.dart         # Navigation routes configuration
├── views/                       # Screen/Page views
│   ├── onboarding_view.dart    # Onboarding/Splash screen
│   ├── home_view.dart          # Main home screen
│   ├── add_project_view.dart   # Add new project screen
│   ├── add_task_view.dart      # Add new task screen
│   ├── today_tasks_view.dart   # Today's tasks with filters
│   ├── calendar_view.dart      # Calendar view with monthly grid
│   ├── notifications_view.dart # Notifications screen
│   ├── profile_view.dart        # User profile and settings
│   ├── project_details_view.dart # Project details with tasks
│   └── task_details_view.dart  # Task details with status management
├── widgets/                     # Reusable UI components
│   ├── project_card.dart       # Project card widget
│   ├── task_card.dart          # Task card widget
│   ├── custom_button.dart      # Custom button widget
│   └── bottom_nav_bar.dart     # Bottom navigation bar
├── models/                      # Data models
│   └── task_model.dart         # Task and Project models
├── services/                    # Business logic services
│   └── task_service.dart       # Task and Project management service
└── themes/                      # Theme configuration
    └── app_theme.dart          # Colors, fonts, and theme settings
```

## Widget Architecture

### Navigation Flow
```
OnboardingView (/) 
    ↓ Navigator.pushNamed
HomeView (/home)
    ├─→ AddProjectView (/add-project) via FAB
    └─→ TodayTasksView (/today-tasks) via "View Task" button
```

### Widget Hierarchy

**OnboardingView**
- CustomButton (Let's Start)

**HomeView**
- ProjectCard (x3) - displays project progress
- TaskCard (x2) - displays in-progress tasks
- BottomNavBar - navigation bar
- FloatingActionButton - add project

**AddProjectView**
- TextFormField (Project Name, Description)
- DropdownButton (Task Group)
- DatePicker (Start/End Date)
- CustomButton (Add Project)

**TodayTasksView**
- Horizontal DatePicker
- Filter Chips (All, To do, In Progress, Completed)
- TaskCard List
- BottomNavBar

### Reusable Widgets

1. **ProjectCard** - Displays project name, task count, and circular progress
2. **TaskCard** - Displays task title, project name, and status badge
3. **CustomButton** - Customizable button with outlined/solid variants
4. **BottomNavBar** - Bottom navigation with 5 items (Home, Calendar, Add, Notifications, Profile)

## Getting Started

1. Install Flutter dependencies:
```bash
flutter pub get
```

2. Run the app:
```bash
flutter run
```

## Color Scheme

- Primary Purple: `#6C5CE7`
- Light Purple: `#9B8AFF`
- Background: `#F5F5F5`
- Card Color: `#FFFFFF`
- Text Primary: `#2D3436`
- Text Secondary: `#636E72`

## Navigation

The app uses `Navigator.pushNamed` for navigation between screens:
- Routes are defined in `app_routes.dart`
- All routes are registered in `main.dart`
- Navigation is triggered from buttons and FAB

## Requirements Met

✅ **10+ Pages Implemented:**
   - Onboarding, Home, Add Project, Add Task, Today's Tasks, Calendar, Notifications, Profile, Project Details, Task Details

✅ Navigator.pushNamed used for navigation
✅ Widgets separated into reusable components
✅ Proper folder structure (views, widgets, models, routes, services, themes)
✅ Colors match Figma design
✅ Rounded containers and modern UI style
✅ Form validation in Add Project and Add Task screens
✅ Full CRUD operations (Create, Read, Update, Delete) for projects and tasks
✅ State Management with TaskService
✅ Bottom Navigation Bar with full navigation
✅ Calendar view with task indicators
✅ Notifications with swipe to delete
✅ Profile screen with settings

