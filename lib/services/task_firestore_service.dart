import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:taskapp/models/task_model.dart';

class TaskFirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String get _userId => _auth.currentUser?.uid ?? "";

  CollectionReference get _taskCollection => _firestore.collection('tasks');

  Future<List<Task>> getTasks() async {
    if (_userId.isEmpty) return [];
    
    final querySnapshot = await _taskCollection
        .where('userId', isEqualTo: _userId)
        .orderBy('timestamp', descending: true)
        .get();

    return querySnapshot.docs
        .map((doc) => Task.fromFirestore(doc.data() as Map<String, dynamic>, doc.id))
        .toList();
  }

  Future<void> addTask(Task task) async {
    if (_userId.isEmpty) return;
    
    final taskData = task.toJson();
    taskData['userId'] = _userId;
    taskData.remove('id'); // Firestore will generate the ID
    
    await _taskCollection.add(taskData);
  }

  Future<void> updateTask(Task task) async {
    if (_userId.isEmpty || task.id == null) return;
    
    final taskData = task.toJson();
    taskData['userId'] = _userId; // Ensure userId remains correct on update
    
    await _taskCollection.doc(task.id).update(taskData);
  }

  Future<void> deleteTask(String taskId) async {
    await _taskCollection.doc(taskId).delete();
  }
}
