enum TaskStatus { todo, inProgress, completed }

class Task {
  final String id;
  final String title;
  final String projectName;
  final DateTime time;
  final TaskStatus status;

  Task({
    required this.id,
    required this.title,
    required this.projectName,
    required this.time,
    required this.status,
  });
}

class Project {
  final String id;
  final String name;
  final int totalTasks;
  final int completedTasks;
  final String? description;
  final DateTime? startDate;
  final DateTime? endDate;
  final String? logo;

  Project({
    required this.id,
    required this.name,
    required this.totalTasks,
    required this.completedTasks,
    this.description,
    this.startDate,
    this.endDate,
    this.logo,
  });

  double get progress {
    if (totalTasks == 0) return 0.0;
    return completedTasks / totalTasks;
  }

  int get progressPercentage => (progress * 100).round();
}

