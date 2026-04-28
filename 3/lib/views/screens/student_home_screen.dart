import 'package:flutter/material.dart';

import '../../controller/student_controller.dart';
import '../../models/student.dart';
import '../../widgets/student_banner.dart';
import '../../widgets/student_card.dart';
import 'student_form_screen.dart';

class StudentHomeScreen extends StatefulWidget {
  const StudentHomeScreen({super.key});

  @override
  State<StudentHomeScreen> createState() => _StudentHomeScreenState();
}

class _StudentHomeScreenState extends State<StudentHomeScreen> {
  final StudentController _controller = StudentController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _openStudentForm() {
    return Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => StudentFormScreen(controller: _controller),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bai 3 - Danh sach sinh vien')),
      floatingActionButton: FloatingActionButton(
        onPressed: _openStudentForm,
        child: const Icon(Icons.person_add_alt_1),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const StudentBanner(),
            const SizedBox(height: 16),
            Expanded(
              child: StreamBuilder<List<Student>>(
                stream: _controller.watchStudents().cast<List<Student>>(),
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return const Center(
                      child: Text('Khong the tai danh sach sinh vien.'),
                    );
                  }
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  final students = snapshot.data ?? const <Student>[];
                  if (students.isEmpty) {
                    return const Center(
                      child: Text('Chua co sinh vien nao trong Firestore.'),
                    );
                  }

                  return ListView.separated(
                    itemCount: students.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      final student = students[index];
                      return StudentCard(
                        student: student,
                        onDelete: () => _controller.deleteStudent(student.id),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
