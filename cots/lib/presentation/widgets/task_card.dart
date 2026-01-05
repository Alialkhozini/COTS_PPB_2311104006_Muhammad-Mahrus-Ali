import 'package:flutter/material.dart';
import '../../models/task_model.dart';
import 'status_chip.dart';

class TaskCard extends StatelessWidget {
  final Task task;
  final VoidCallback onTap;

  const TaskCard({super.key, required this.task, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(task.title,
                        style: const TextStyle(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 4),
                    Text(task.course, style: const TextStyle(fontSize: 12)),
                    const SizedBox(height: 6),
                    Text("Deadline: ${task.deadline}",
                        style: const TextStyle(fontSize: 11)),
                  ],
                ),
              ),
              StatusChip(status: task.status),
            ],
          ),
        ),
      ),
    );
  }
}
