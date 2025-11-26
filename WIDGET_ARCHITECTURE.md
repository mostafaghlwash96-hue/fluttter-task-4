# Widget Architecture Diagram

## Project Structure

```
/lib
├── main.dart                    # App entry point & MaterialApp configuration
├── routes/
│   └── app_routes.dart         # Navigation routes & route definitions
├── views/                       # Screen/Page views (UI Screens)
│   ├── onboarding_view.dart    # Onboarding/Splash screen
│   ├── home_view.dart          # Main home screen with projects
│   ├── add_project_view.dart   # Add new project form screen
│   └── today_tasks_view.dart   # Today's tasks with filters
├── widgets/                     # Reusable UI components
│   ├── project_card.dart       # Project card with progress circle
│   ├── task_card.dart          # Task card with status badge
│   ├── custom_button.dart      # Custom button widget
│   └── bottom_nav_bar.dart     # Bottom navigation bar
├── models/                      # Data models
│   └── task_model.dart         # Task & Project data models
└── themes/                      # Theme configuration
    └── app_theme.dart          # Colors, fonts, and theme settings
```

## Navigation Flow

```
┌─────────────────────┐
│ OnboardingView (/) │
└──────────┬──────────┘
           │ Navigator.pushNamed(AppRoutes.home)
           ↓
┌─────────────────────┐
│   HomeView (/home)  │
└──────┬──────────┬───┘
       │          │
       │          └───→ Navigator.pushNamed(AppRoutes.todayTasks)
       │                 (via "View Task" button)
       │
       └───→ Navigator.pushNamed(AppRoutes.addProject)
              (via FloatingActionButton)
              
┌──────────────────────────┐
│ AddProjectView           │
│ (/add-project)           │
└──────────────────────────┘

┌──────────────────────────┐
│ TodayTasksView           │
│ (/today-tasks)           │
└──────────────────────────┘
```

## Widget Hierarchy

### OnboardingView
```
OnboardingView
├── Scaffold
│   ├── SafeArea
│   │   └── Padding
│   │       └── Column
│   │           ├── Container (Illustration placeholder)
│   │           ├── Text (Title)
│   │           ├── Text (Description)
│   │           └── ElevatedButton (Let's Start)
│   │               └── Row
│   │                   ├── Text
│   │                   └── Icon
```

### HomeView
```
HomeView
├── Scaffold
│   ├── SafeArea
│   │   └── SingleChildScrollView
│   │       └── Column
│   │           ├── Row (Header with greeting)
│   │           │   ├── CircleAvatar
│   │           │   └── Column
│   │           ├── Container (Today's progress card)
│   │           │   ├── Text
│   │           │   └── Row
│   │           │       ├── CircularProgressIndicator
│   │           │       └── ElevatedButton
│   │           ├── Text (In Progress section)
│   │           ├── TaskCard (x2) - Reusable widget
│   │           ├── Text (Task Groups section)
│   │           └── ProjectCard (x3) - Reusable widget
│   ├── FloatingActionButton
│   └── BottomNavBar - Reusable widget
```

### AddProjectView
```
AddProjectView
├── Scaffold
│   ├── AppBar
│   └── SingleChildScrollView
│       └── Form
│           └── Column
│               ├── DropdownButton (Task Group)
│               ├── TextFormField (Project Name)
│               ├── TextFormField (Description)
│               ├── InkWell (Start Date picker)
│               ├── InkWell (End Date picker)
│               ├── Container (Logo section)
│               └── CustomButton (Add Project) - Reusable widget
```

### TodayTasksView
```
TodayTasksView
├── Scaffold
│   ├── AppBar
│   └── Column
│       ├── Container (Horizontal Date Picker)
│       │   └── ListView.builder
│       │       └── GestureDetector
│       │           └── Container
│       ├── Container (Filter Buttons)
│       │   └── ListView
│       │       └── GestureDetector
│       │           └── Container
│       └── Expanded
│           └── ListView.builder
│               └── Container (Task item)
│                   └── Row
│                       ├── Container (Status indicator)
│                       ├── Column (Task info)
│                       └── Icon (if completed)
│   └── BottomNavBar - Reusable widget
```

## Reusable Widgets

### 1. ProjectCard
**Location:** `lib/widgets/project_card.dart`
**Purpose:** Displays project information with circular progress indicator
**Props:**
- `Project project` - Project data model

**Structure:**
```
ProjectCard
└── Container
    └── Row
        ├── Column
        │   ├── Text (Project name)
        │   └── Text (Task count)
        └── Stack
            ├── CircularProgressIndicator
            └── Text (Progress percentage)
```

### 2. TaskCard
**Location:** `lib/widgets/task_card.dart`
**Purpose:** Displays task information with status badge
**Props:**
- `Task task` - Task data model

**Structure:**
```
TaskCard
└── Container
    └── Row
        └── Column
            ├── Text (Task title)
            └── Container (Status badge)
                └── Text (Status text)
```

### 3. CustomButton
**Location:** `lib/widgets/custom_button.dart`
**Purpose:** Customizable button with outlined/solid variants
**Props:**
- `String text` - Button text
- `VoidCallback onPressed` - Button action
- `bool isOutlined` - Button style variant

**Structure:**
```
CustomButton
└── ElevatedButton / OutlinedButton
    └── Text
```

### 4. BottomNavBar
**Location:** `lib/widgets/bottom_nav_bar.dart`
**Purpose:** Bottom navigation bar with 5 items
**Props:**
- `int selectedIndex` - Currently selected tab
- `Function(int) onItemTapped` - Tab selection callback

**Structure:**
```
BottomNavBar
└── Container
    └── BottomNavigationBar
        └── BottomNavigationBarItem (x5)
```

## Data Models

### Task Model
**Location:** `lib/models/task_model.dart`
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
**Location:** `lib/models/task_model.dart`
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
  
  // Computed properties:
  double progress; // completedTasks / totalTasks
  int progressPercentage; // progress * 100
}
```

## Theme Configuration

**Location:** `lib/themes/app_theme.dart`

**Colors:**
- Primary Purple: `#6C5CE7`
- Light Purple: `#9B8AFF`
- Background: `#F5F5F5`
- Card Color: `#FFFFFF`
- Text Primary: `#2D3436`
- Text Secondary: `#636E72`

**Font:** Roboto (Material Design default)

## Navigation Implementation

All navigation uses `Navigator.pushNamed()`:

1. **Onboarding → Home:**
   ```dart
   Navigator.pushNamed(context, AppRoutes.home);
   ```

2. **Home → Add Project:**
   ```dart
   Navigator.pushNamed(context, AppRoutes.addProject);
   ```

3. **Home → Today's Tasks:**
   ```dart
   Navigator.pushNamed(context, AppRoutes.todayTasks);
   ```

Routes are defined in `app_routes.dart` and registered in `main.dart` MaterialApp.

## Best Practices Followed

✅ **Separation of Concerns:**
- Views contain only UI logic
- Widgets are reusable and stateless where possible
- Models contain only data structures
- Routes centralized in one file

✅ **Widget Reusability:**
- ProjectCard used in HomeView
- TaskCard used in HomeView and TodayTasksView
- CustomButton used in multiple views
- BottomNavBar used in HomeView and TodayTasksView

✅ **Navigation:**
- All navigation uses Navigator.pushNamed
- Routes defined in centralized location
- No hardcoded route strings

✅ **Code Organization:**
- Clear folder structure (views, widgets, models, routes, themes)
- No large single-file pages
- Each widget in separate file

