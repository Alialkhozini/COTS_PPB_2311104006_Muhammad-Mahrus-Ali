import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/api_config.dart';
import '../models/task_model.dart';

class TaskService {

  // GET TASKS
  Future<List<Task>> getTasks({String? status}) async {
    String url = "${ApiConfig.baseUrl}/rest/v1/tasks?select=*";

    if (status != null) {
      url += "&status=eq.$status";
    }

    final response = await http.get(
      Uri.parse(url),
      headers: ApiConfig.headers,
    );

    final List data = jsonDecode(response.body);
    return data.map((e) => Task.fromJson(e)).toList();
  }

  // ADD TASK
  Future<void> addTask(Task task) async {
    await http.post(
      Uri.parse("${ApiConfig.baseUrl}/rest/v1/tasks"),
      headers: ApiConfig.headers,
      body: jsonEncode(task.toJson()),
    );
  }

  // UPDATE TASK
  Future<void> updateTask({
    required int id,
    bool? isDone,
    String? status,
    String? note,
  }) async {
    await http.patch(
      Uri.parse("${ApiConfig.baseUrl}/rest/v1/tasks?id=eq.$id"),
      headers: ApiConfig.headers,
      body: jsonEncode({
        if (isDone != null) "is_done": isDone,
        if (status != null) "status": status,
        if (note != null) "note": note,
      }),
    );
  }
}
