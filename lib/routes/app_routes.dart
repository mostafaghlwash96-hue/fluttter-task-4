import 'package:flutter/material.dart';
import '../views/onboarding_view.dart';
import '../views/home_view.dart';
import '../views/add_project_view.dart';
import '../views/today_tasks_view.dart';
import '../views/calendar_view.dart';
import '../views/notifications_view.dart';
import '../views/profile_view.dart';
import '../views/add_task_view.dart';
import '../views/project_details_view.dart';
import '../views/task_details_view.dart';
import '../models/task_model.dart';

class AppRoutes {
  static const String onboarding = '/';
  static const String home = '/home';
  static const String addProject = '/add-project';
  static const String todayTasks = '/today-tasks';
  static const String calendar = '/calendar';
  static const String notifications = '/notifications';
  static const String profile = '/profile';
  static const String addTask = '/add-task';
  static const String projectDetails = '/project-details';
  static const String taskDetails = '/task-details';

  static Map<String, WidgetBuilder> routes = {
    onboarding: (context) => const OnboardingView(),
    home: (context) => const HomeView(),
    addProject: (context) => const AddProjectView(),
    todayTasks: (context) => const TodayTasksView(),
    calendar: (context) => const CalendarView(),
    notifications: (context) => const NotificationsView(),
    profile: (context) => const ProfileView(),
    addTask: (context) {
      final args = ModalRoute.of(context)!.settings.arguments;
      return AddTaskView(projectName: args as String?);
    },
    projectDetails: (context) {
      final args = ModalRoute.of(context)!.settings.arguments as Project;
      return ProjectDetailsView(project: args);
    },
    taskDetails: (context) {
      final args = ModalRoute.of(context)!.settings.arguments as Task;
      return TaskDetailsView(task: args);
    },
  };
}

