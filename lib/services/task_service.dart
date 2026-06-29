import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class TaskService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String get _uid => _auth.currentUser!.uid;

  CollectionReference get _tasksCollection =>
      _firestore.collection('users').doc(_uid).collection('tasks');

  // CREATE - Add new task
  Future<void> addTask(String title, String description) async {
    await _tasksCollection.add({
      'title': title.trim(),
      'description': description.trim(),
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  // READ - Get all tasks for current user (real-time stream)
  Stream<QuerySnapshot> getTasks() {
    return _tasksCollection
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  // UPDATE - Edit task title and description
  Future<void> updateTask(
      String taskId, String title, String description) async {
    await _tasksCollection.doc(taskId).update({
      'title': title.trim(),
      'description': description.trim(),
    });
  }

  // DELETE - Remove a task
  Future<void> deleteTask(String taskId) async {
    await _tasksCollection.doc(taskId).delete();
  }
}