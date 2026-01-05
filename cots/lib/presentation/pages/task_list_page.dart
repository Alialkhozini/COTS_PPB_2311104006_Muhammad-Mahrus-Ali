import 'package:flutter/material.dart';
import '../../controllers/task_controller.dart';
import '../../models/task_model.dart';
import '../widgets/task_list_item.dart';
import 'task_add_page.dart';
import 'task_detail_page.dart';

class TaskListPage extends StatefulWidget {
  const TaskListPage({super.key});

  @override
  State<TaskListPage> createState() => _TaskListPageState();
}

class _TaskListPageState extends State<TaskListPage> {
  final controller = TaskController();
  List<Task> allTasks = [];
  List<Task> filteredTasks = [];
  String filter = "SEMUA";
  String searchQuery = "";

  @override
  void initState() {
    super.initState();
    load();
  }

  void load() async {
    allTasks = await controller.fetchTasks();
    setState(() {
      applyFilter();
    });
  }

  void applyFilter() {
    filteredTasks = allTasks.where((t) {
      final statusMatch = (filter == "SEMUA" || t.status == filter);

      final searchMatch =
          t.title.toLowerCase().contains(searchQuery.toLowerCase()) ||
              t.course.toLowerCase().contains(searchQuery.toLowerCase());

      return statusMatch && searchMatch;
    }).toList();

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Tugas"),
        actions: [
          TextButton.icon(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const TaskAddPage()),
            ),
            icon: const Icon(Icons.add),
            label: const Text("Tambah"),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// SEARCH BAR
            TextField(
              onChanged: (value) {
                searchQuery = value;
                applyFilter();
              },
              decoration: InputDecoration(
                hintText: "Cari tugas atau mata kuliah...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 12),

            /// FILTER CHIP — FIX OVERFLOW
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _chip("SEMUA"),
                  _chip("BERJALAN"),
                  _chip("SELESAI"),
                  _chip("TERLAMBAT"),
                ],
              ),
            ),

            const SizedBox(height: 16),

            /// LIST VIEW
            Expanded(
              child: filteredTasks.isEmpty
                  ? const Center(
                      child: Text(
                        "Tidak ada tugas ditemukan",
                        style: TextStyle(color: Colors.grey),
                      ),
                    )
                  : ListView(
                      children: filteredTasks
                          .map(
                            (t) => TaskListItem(
                              task: t,
                              onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => TaskDetailPage(task: t),
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _chip(String label) {
    final selected = filter == label;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) {
          filter = label;
          applyFilter();
        },
      ),
    );
  }
}