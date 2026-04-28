import 'package:cloud_firestore/cloud_firestore.dart';

class Student {
  const Student({
    required this.id,
    required this.name,
    required this.age,
    required this.major,
  });

  final String id;
  final String name;
  final int age;
  final String major;

  factory Student.fromSnapshot(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? <String, dynamic>{};
    return Student(
      id: doc.id,
      name: data['name'] as String? ?? '',
      age: data['age'] as int? ?? 0,
      major: data['major'] as String? ?? '',
    );
  }
}
