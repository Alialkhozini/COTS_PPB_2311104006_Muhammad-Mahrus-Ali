import '../models/task_model.dart';
import '../services/task_service.dart';

class TaskController {
  final TaskService _service = TaskService();

  // GET TASKS
  Future<List<Task>> fetchTasks({String? status}) async {
    return await _service.getTasks(status: status);
  }

  // ADD TASK
  Future<void> add(Task task) async {
    await _service.addTask(task);
  }

  // UPDATE TASK
  Future<void> updateTask({
    required int id,
    bool? isDone,
    String? status,
    String? note,
  }) async {
    await _service.updateTask(
      id: id,
      isDone: isDone,
      status: status,
      note: note,
    );
  }
}
