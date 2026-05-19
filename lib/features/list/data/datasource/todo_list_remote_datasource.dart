import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/todo_list_model.dart';

class TodoListRemoteDatasource {

  final FirebaseFirestore firestore;

  TodoListRemoteDatasource({
    required this.firestore,
  });

  Future<void> createList(
      TodoListModel todoList,
      ) async {

    await firestore
        .collection('lists')
        .doc(todoList.id)
        .set(todoList.toJson());

  }

  Future<List<TodoListModel>> getLists() async {

    final currentUserId =
        FirebaseAuth
            .instance
            .currentUser!
            .uid;

    final snapshot =
    await firestore

        .collection('lists')

        .where(
      'userId',
      isEqualTo:
      currentUserId,
    )

        .get();

    return snapshot.docs.map((doc) {

      return TodoListModel.fromJson(
        doc.data(),
      );

    }).toList();

  }

  Future<void> deleteList(
      String id,
      ) async {

    await firestore
        .collection('lists')
        .doc(id)
        .delete();

  }

  Future<void> renameList(
      TodoListModel todoList,
      ) async {

    await firestore
        .collection('lists')
        .doc(todoList.id)
        .update(todoList.toJson());

  }

}