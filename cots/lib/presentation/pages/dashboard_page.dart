import 'package:flutter/material.dart';
import '../../controllers/task_controller.dart';
import '../../models/task_model.dart';
import '../widgets/task_card.dart';
import 'task_add_page.dart';
import 'task_detail_page.dart';
import 'task_list_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final controller = TaskController();
  List<Task> tasks = [];
  int total = 0;
  int selesai = 0;

  @override
  void initState() {
    super.initState();
    load();
  }

  void load() async {
    tasks = await controller.fetchTasks();
    setState(() {
      total = tasks.length;
      selesai = tasks.where((e) => e.status == "SELESAI").length;
    });
  }

  Widget statCard(String title, int value) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Text(title),
              const SizedBox(height: 6),
              Text(value.toString(),
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tugas Besar")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                statCard("Total Tugas", total),
                const SizedBox(width: 12),
                statCard("Selesai", selesai),
              ],
            ),
            const SizedBox(height: 20),
            const Text("Tugas Terdekat",
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            ...tasks.take(3).map((t) => TaskCard(
                  task: t,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => TaskDetailPage(task: t),
                    ),
                  ),
                )),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const TaskAddPage()),
                ),
                child: const Text("Tambah Tugas"),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const TaskListPage()),
              ),
              child: const Text("Lihat Semua"),
            )
          ],
        ),
      ),
    );
  }
}
