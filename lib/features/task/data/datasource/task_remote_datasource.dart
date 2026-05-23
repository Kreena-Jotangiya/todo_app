import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/task_model.dart';

class TaskRemoteDataSource {
  final FirebaseFirestore firestore;

  TaskRemoteDataSource({
    required this.firestore,
  });

  Future<void> addTask(TaskModel task) async {

    await firestore
        .collection('tasks')
        .doc(task.id)
        .set(task.toJson());

    final listRef = firestore
        .collection('lists')
        .doc(task.listId);

    final listDoc =
    await listRef.get();

    if (listDoc.exists) {

      int currentTotal =
          listDoc.data()?['totalTasks']
              ?? 0;

      await listRef.update({

        'totalTasks':
        currentTotal + 1,
      });
    }
  }

  Future<List<TaskModel>> getTasks(String listId,) async {
    final snapshot = await firestore
        .collection('tasks')
        .where('listId',
      isEqualTo: listId,
    )
        .get();

    return snapshot.docs
        .map(
          (doc) =>
          TaskModel.fromJson(
            doc.data(),
          ),
    )
        .toList();
  }

  Future<void> updateTask(
      TaskModel task,
      ) async {

    final taskRef = firestore
        .collection('tasks')
        .doc(task.id);

    final oldTask = await taskRef.get();

    bool oldStatus = false;

    if (oldTask.exists) {
      oldStatus = oldTask.data()?['isCompleted']
              ?? false;
    }

    await taskRef.set(
      task.toJson(),
    );

    if (oldStatus != task.isCompleted) {

      final listRef = firestore
          .collection('lists')
          .doc(task.listId);

      final listDoc = await listRef.get();

      if (listDoc.exists) {
        int currentCompleted = listDoc.data()?['completedTasks']
                ?? 0;

        if (task.isCompleted) {
          currentCompleted++;
        } else {
          currentCompleted--;
        }

        await listRef.update({
          'completedTasks': currentCompleted,
        });
      }
    }
  }

  Future<void> deleteTask(String taskId) async {
    final taskDoc = await firestore
        .collection('tasks')
        .doc(taskId)
        .get();

    if (taskDoc.exists) {
      final taskData = taskDoc.data();

      await firestore
          .collection('tasks')
          .doc(taskId)
          .delete();

      if (taskData != null) {
        final listRef = firestore
            .collection('lists')
            .doc(taskData['listId']);

        final listDoc = await listRef.get();

        if (listDoc.exists) {
          int currentTotal = listDoc.data()?['totalTasks']
                  ?? 0;
          int currentCompleted = listDoc.data()?['completedTasks']
                  ?? 0;
          if (taskData['isCompleted'] == true) {
            currentCompleted--;
          }

          await listRef.update({
            'totalTasks': currentTotal - 1,
            'completedTasks': currentCompleted,
          });
        }
      }
    }
  }
}
