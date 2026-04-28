import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/task_item.dart';

class TaskService {
  TaskService({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _tasks =>
      _firestore.collection('tasks');

  Stream<List<TaskItem>> watchTasks() {
    return _tasks.orderBy('createdAt', descending: true).snapshots().map(
          (snapshot) =>
              snapshot.docs.map(TaskItem.fromSnapshot).toList(growable: false),
        );
  }

  Future<void> addTask(String title) {
    return _tasks.add({
      'title': title.trim(),
      'isDone': false,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> updateTaskStatus({
    required String id,
    required bool isDone,
  }) {
    return _tasks.doc(id).update({'isDone': isDone});
  }

  Future<void> deleteTask(String id) {
    return _tasks.doc(id).delete();
  }
}
