import 'package:flutter/material.dart';
import '../../controllers/task_controller.dart';
import '../../models/task_model.dart';
import '../widgets/status_badge.dart';

class TaskDetailPage extends StatefulWidget {
  final Task task;

  const TaskDetailPage({super.key, required this.task});

  @override
  State<TaskDetailPage> createState() => _TaskDetailPageState();
}

class _TaskDetailPageState extends State<TaskDetailPage> {
  late bool isDone;
  late TextEditingController noteController;
  final controller = TaskController();

  @override
  void initState() {
    super.initState();
    isDone = widget.task.isDone;
    noteController = TextEditingController(text: widget.task.note);
  }

  void save() async {
    await controller.updateTask(
      id: widget.task.id,
      isDone: isDone,
      status: isDone ? "SELESAI" : "BERJALAN",
      note: noteController.text,
    );

    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Tugas"),
        actions: [
          TextButton(
            onPressed: save,
            child: const Text("Edit"),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// INFO CARD
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Judul Tugas",
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    Text(
                      widget.task.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),

                    const Text(
                      "Mata Kuliah",
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    Text(widget.task.course),

                    const SizedBox(height: 12),

                    const Text(
                      "Deadline",
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    Text(widget.task.deadline),

                    const SizedBox(height: 12),

                    const Text(
                      "Status",
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    const SizedBox(height: 4),
                    StatusBadge(status: widget.task.status),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            /// PENYELESAIAN
            const Text(
              "Penyelesaian",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            CheckboxListTile(
              value: isDone,
              onChanged: (v) => setState(() => isDone = v!),
              title: const Text("Tugas sudah selesai"),
              subtitle:
                  const Text("Centang jika tugas sudah final."),
              controlAffinity: ListTileControlAffinity.leading,
            ),

            const SizedBox(height: 16),

            /// CATATAN
            const Text(
              "Catatan",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: noteController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: "Catatan tambahan...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 24),

            /// SAVE BUTTON
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: save,
                child: const Text("Simpan Perubahan"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
