import 'package:flutter/material.dart';

import '../services/student_service.dart';

class StudentController {
  StudentController({StudentService? service})
      : _service = service ?? StudentService();

  final StudentService _service;
  final TextEditingController nameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController majorController = TextEditingController();

  Stream watchStudents() => _service.watchStudents();

  Future<String?> addStudent() async {
    final name = nameController.text.trim();
    final ageText = ageController.text.trim();
    final major = majorController.text.trim();
    if (name.isEmpty || ageText.isEmpty || major.isEmpty) {
      return 'Vui long nhap day du thong tin.';
    }

    final age = int.tryParse(ageText);
    if (age == null || age <= 0) {
      return 'Tuoi phai la so nguyen duong.';
    }

    await _service.addStudent(name: name, age: age, major: major);
    nameController.clear();
    ageController.clear();
    majorController.clear();
    return null;
  }

  Future<void> deleteStudent(String id) {
    return _service.deleteStudent(id);
  }

  void dispose() {
    nameController.dispose();
    ageController.dispose();
    majorController.dispose();
  }
}
