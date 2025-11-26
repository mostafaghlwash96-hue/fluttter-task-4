import '../models/task_model.dart';

class TaskService {
  static final TaskService _instance = TaskService._internal();
  factory TaskService() => _instance;
  TaskService._internal();

  List<Project> _projects = [
    Project(
      id: '1',
      name: 'Office Project',
      totalTasks: 25,
      completedTasks: 18,
      description: 'Office related tasks and projects',
      startDate: DateTime(2024, 1, 1),
      endDate: DateTime(2024, 12, 31),
    ),
    Project(
      id: '2',
      name: 'Personal Project',
      totalTasks: 30,
      completedTasks: 16,
      description: 'Personal tasks and projects',
      startDate: DateTime(2024, 1, 1),
      endDate: DateTime(2024, 12, 31),
    ),
    Project(
      id: '3',
      name: 'Daily Study',
      totalTasks: 30,
      completedTasks: 26,
      description: 'Daily study tasks',
      startDate: DateTime(2024, 1, 1),
      endDate: DateTime(2024, 12, 31),
    ),
  ];

  List<Task> _tasks = [
    Task(
      id: '1',
      title: 'Grocery shopping app design',
      projectName: 'Office Project',
      time: DateTime.now(),
      status: TaskStatus.inProgress,
    ),
    Task(
      id: '2',
      title: 'Uber Eats redesign challenge',
      projectName: 'Personal Project',
      time: DateTime.now(),
      status: TaskStatus.inProgress,
    ),
    Task(
      id: '3',
      title: 'Market Research',
      projectName: 'Grocery shopping app design',
      time: DateTime(2024, 5, 25, 10, 0),
      status: TaskStatus.completed,
    ),
    Task(
      id: '4',
      title: 'Competitive Analysis',
      projectName: 'Grocery shopping app design',
      time: DateTime(2024, 5, 25, 12, 0),
      status: TaskStatus.inProgress,
    ),
    Task(
      id: '5',
      title: 'Create Low-fidelity Wireframe',
      projectName: 'Uber Eats redesign challenge',
      time: DateTime(2024, 5, 25, 19, 0),
      status: TaskStatus.todo,
    ),
    Task(
      id: '6',
      title: 'How to pitch a Design Sprint',
      projectName: 'About design sprint',
      time: DateTime(2024, 5, 25, 21, 0),
      status: TaskStatus.todo,
    ),
  ];

  List<Project> get projects => _projects;
  List<Task> get tasks => _tasks;

  void addProject(Project project) {
    _projects.add(project);
  }

  void updateProject(Project project) {
    final index = _projects.indexWhere((p) => p.id == project.id);
    if (index != -1) {
      _projects[index] = project;
    }
  }

  void deleteProject(String projectId) {
    _projects.removeWhere((p) => p.id == projectId);
    _tasks.removeWhere((t) => t.projectName == _projects
        .firstWhere((p) => p.id == projectId, orElse: () => Project(id: '', name: '', totalTasks: 0, completedTasks: 0))
        .name);
  }

  void addTask(Task task) {
    _tasks.add(task);
    // Update project task count
    final project = _projects.firstWhere(
      (p) => p.name == task.projectName,
      orElse: () => Project(id: '', name: task.projectName, totalTasks: 0, completedTasks: 0),
    );
    if (project.id.isNotEmpty) {
      final updatedProject = Project(
        id: project.id,
        name: project.name,
        totalTasks: project.totalTasks + 1,
        completedTasks: project.completedTasks,
        description: project.description,
        startDate: project.startDate,
        endDate: project.endDate,
        logo: project.logo,
      );
      updateProject(updatedProject);
    }
  }

  void updateTask(Task task) {
    final index = _tasks.indexWhere((t) => t.id == task.id);
    if (index != -1) {
      _tasks[index] = task;
    }
  }

  void deleteTask(String taskId) {
    _tasks.removeWhere((t) => t.id == taskId);
  }

  List<Task> getTasksByProject(String projectName) {
    return _tasks.where((t) => t.projectName == projectName).toList();
  }

  List<Task> getTasksByDate(DateTime date) {
    return _tasks.where((t) =>
        t.time.year == date.year &&
        t.time.month == date.month &&
        t.time.day == date.day).toList();
  }

  List<Task> getTasksByStatus(TaskStatus status) {
    return _tasks.where((t) => t.status == status).toList();
  }
}

