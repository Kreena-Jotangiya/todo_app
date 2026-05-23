import 'package:todo_app/features/list/data/repositories/todo_list_repository.dart';

import '../../domain/entities/todo_list_entity.dart';

import '../datasource/todo_list_remote_datasource.dart';

import '../models/todo_list_model.dart';

class TodoListRepositoryImpl implements TodoListRepository {

  final TodoListRemoteDatasource
  remoteDatasource;

  TodoListRepositoryImpl({
    required this.remoteDatasource,
  });

  @override
  Future<void> createList(
      TodoListEntity todoList,
      ) async {

    final model = TodoListModel(

      id: todoList.id,
      title: todoList.title,
      createdAt: todoList.createdAt,
      userId: todoList.userId,
      totalTasks: todoList.totalTasks,
      completedTasks: todoList.completedTasks,
    );

    await remoteDatasource
        .createList(model);
  }

  @override
  Future<List<TodoListEntity>>
  getLists() async {

    return await remoteDatasource
        .getLists();
  }

  @override
  Future<void> deleteList(
      String id,
      ) async {

    await remoteDatasource.deleteList(id);
  }

  @override
  Future<void> renameList(
      TodoListEntity todoList,
      ) async {

    final model = TodoListModel(
      id: todoList.id,
      title: todoList.title,
      createdAt: todoList.createdAt,
      userId: todoList.userId,
      totalTasks: todoList.totalTasks,
      completedTasks: todoList.completedTasks,
    );

    await remoteDatasource
        .renameList(model);
  }
}