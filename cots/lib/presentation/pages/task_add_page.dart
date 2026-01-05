import 'package:flutter/material.dart';
import '../../controllers/task_controller.dart';
import '../../models/task_model.dart';

class TaskAddPage extends StatefulWidget {
  const TaskAddPage({super.key});

  @override
  State<TaskAddPage> createState() => _TaskAddPageState();
}

class _TaskAddPageState extends State<TaskAddPage> {
  final controller = TaskController();

  final titleC = TextEditingController();
  String? selectedCourse;
  DateTime? selectedDate;
  bool isDone = false;
  final noteC = TextEditingController();

  bool get isFormValid =>
      titleC.text.isNotEmpty &&
      selectedCourse != null &&
      selectedDate != null;

  // === Submit ===
  void submit() async {
    if (!isFormValid) return;

    await controller.add(
      Task(
        id: 0,
        title: titleC.text,
        course: selectedCourse!,
        deadline: selectedDate.toString().split(" ")[0],
        status: isDone ? "SELESAI" : "BERJALAN",
        note: noteC.text,
        isDone: isDone,
      ),
    );

    Navigator.pop(context);
  }

  // === Date Picker ===
  Future pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (date != null) {
      setState(() => selectedDate = date);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tambah Tugas"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        elevation: 0,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // ================= FORM CARD =================
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  )
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // === Judul Tugas ===
                  TextField(
                    controller: titleC,
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      labelText: "Judul Tugas",
                      hintText: "Masukkan judul tugas",
                      errorText:
                          titleC.text.isEmpty ? "Judul tugas wajib diisi" : null,
                    ),
                  ),

                  const SizedBox(height: 16),

                  // === Mata Kuliah Dropdown ===
                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: "Mata Kuliah",
                    ),
                    value: selectedCourse,
                    items: const [
                      DropdownMenuItem(value: "Matematika", child: Text("Matematika")),
                      DropdownMenuItem(value: "Pemrograman", child: Text("Pemrograman")),
                      DropdownMenuItem(value: "Basis Data", child: Text("Basis Data")),
                    ],
                    onChanged: (v) => setState(() => selectedCourse = v),
                  ),

                  const SizedBox(height: 16),

                  // === Deadline ===
                  TextField(
                    readOnly: true,
                    onTap: pickDate,
                    decoration: InputDecoration(
                      labelText: "Deadline",
                      hintText: "Pilih tanggal",
                      suffixIcon: const Icon(Icons.calendar_today),
                    ),
                    controller: TextEditingController(
                      text: selectedDate == null
                          ? ""
                          : "${selectedDate!.year}-${selectedDate!.month}-${selectedDate!.day}",
                    ),
                  ),

                  const SizedBox(height: 12),

                  // === Checkbox ===
                  Row(
                    children: [
                      Checkbox(
                        value: isDone,
                        onChanged: (v) => setState(() => isDone = v ?? false),
                      ),
                      const Text("Tugas sudah selesai"),
                    ],
                  ),

                  const SizedBox(height: 8),

                  // === Catatan ===
                  TextField(
                    controller: noteC,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: "Catatan",
                      hintText: "Catatan tambahan (opsional)",
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ================= BUTTONS =================
            Row(
              children: [
                // BATAl
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      shape: StadiumBorder(),
                      side: BorderSide(color: Colors.purple.shade300),
                    ),
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Batal"),
                  ),
                ),

                const SizedBox(width: 12),

                // SIMPAN
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          isFormValid ? Colors.purple : Colors.purple.shade100,
                      shape: const StadiumBorder(),
                    ),
                    onPressed: isFormValid ? submit : null,
                    child: const Text("Simpan"),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}