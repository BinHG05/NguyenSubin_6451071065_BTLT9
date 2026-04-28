import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/student.dart';

class StudentService {
  StudentService({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _students =>
      _firestore.collection('students');

  Stream<List<Student>> watchStudents() {
    return _students.snapshots().map(
          (snapshot) =>
              snapshot.docs.map(Student.fromSnapshot).toList(growable: false),
        );
  }

  Future<void> addStudent({
    required String name,
    required int age,
    required String major,
  }) {
    return _students.add({
      'name': name.trim(),
      'age': age,
      'major': major.trim(),
    });
  }

  Future<void> deleteStudent(String id) {
    return _students.doc(id).delete();
  }
}
