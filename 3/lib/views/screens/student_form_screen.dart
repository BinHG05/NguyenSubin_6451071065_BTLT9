import 'package:flutter/material.dart';

import '../../controller/student_controller.dart';

class StudentFormScreen extends StatelessWidget {
  const StudentFormScreen({super.key, required this.controller});

  final StudentController controller;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Them sinh vien')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: controller.nameController,
              decoration: const InputDecoration(
                labelText: 'Ho ten',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: controller.ageController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Tuoi',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: controller.majorController,
              decoration: const InputDecoration(
                labelText: 'Chuyen nganh',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () async {
                  final error = await controller.addStudent();
                  if (!context.mounted) return;
                  if (error != null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(error)),
                    );
                    return;
                  }
                  Navigator.of(context).pop();
                },
                icon: const Icon(Icons.save),
                label: const Text('Luu sinh vien'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
