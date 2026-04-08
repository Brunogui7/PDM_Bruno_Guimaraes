import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../models/task_model.dart';

// Provider do estado da lista de tarefas
final taskListProvider = StateNotifierProvider<TaskNotifier, List<Task>>((ref) {
  return TaskNotifier();
});

// Provider para filtrar tarefas concluídas
final completedTasksProvider = Provider<List<Task>>((ref) {
  final tasks = ref.watch(taskListProvider);
  return tasks.where((task) => task.isCompleted).toList();
});

// Provider para filtrar tarefas pendentes
final pendingTasksProvider = Provider<List<Task>>((ref) {
  final tasks = ref.watch(taskListProvider);
  return tasks.where((task) => !task.isCompleted).toList();
});

// Provider para contar tarefas
final taskCountProvider = Provider<int>((ref) {
  final tasks = ref.watch(taskListProvider);
  return tasks.length;
});

// Provider para contar tarefas concluídas
final completedCountProvider = Provider<int>((ref) {
  final completed = ref.watch(completedTasksProvider);
  return completed.length;
});

// Notifier para gerenciar as operações nas tarefas
class TaskNotifier extends StateNotifier<List<Task>> {
  TaskNotifier() : super([]);

  // Adicionar nova tarefa
  void addTask(String title, String description) {
    const uuid = Uuid();
    final newTask = Task(
      id: uuid.v4(),
      title: title,
      description: description,
      isCompleted: false,
      createdAt: DateTime.now(),
    );
    state = [...state, newTask];
  }

  // Marcar tarefa como concluída/não concluída
  void toggleTask(String taskId) {
    state = [
      for (final task in state)
        if (task.id == taskId)
          task.copyWith(isCompleted: !task.isCompleted)
        else
          task,
    ];
  }

  // Remover tarefa
  void removeTask(String taskId) {
    state = state.where((task) => task.id != taskId).toList();
  }

  // Editar tarefa
  void editTask(String taskId, String newTitle, String newDescription) {
    state = [
      for (final task in state)
        if (task.id == taskId)
          task.copyWith(title: newTitle, description: newDescription)
        else
          task,
    ];
  }

  // Limpar todas as tarefas concluídas
  void clearCompletedTasks() {
    state = state.where((task) => !task.isCompleted).toList();
  }
}
