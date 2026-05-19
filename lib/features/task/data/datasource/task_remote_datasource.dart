import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/task_model.dart';

class TaskRemoteDataSource {

  final FirebaseFirestore firestore;

  TaskRemoteDataSource({
    required this.firestore,
  });

  Future<void> addTask(
      TaskModel task,
      ) async {

    await firestore
        .collection('tasks')
        .doc(task.id)
        .set(task.toJson());

  }

  Future<List<TaskModel>> getTasks(
      String listId,
      ) async {

    final currentUserId =
        FirebaseAuth
            .instance
            .currentUser!
            .uid;

    final snapshot =
    await firestore

        .collection('tasks')

        .where(
      'listId',
      isEqualTo: listId,
    )

        .where(
      'userId',
      isEqualTo:
      currentUserId,
    )

        .get();
    return snapshot.docs.map((doc) {
      return TaskModel.fromJson(
        doc.data(),
      );

    }).toList();

  }

  Future<void> updateTask(
      TaskModel task,
      ) async {

    await firestore
        .collection('tasks')
        .doc(task.id)
        .update(task.toJson());

  }

  Future<void> deleteTask(
      String taskId,
      ) async {

    await firestore
        .collection('tasks')
        .doc(taskId)
        .delete();

  }

}