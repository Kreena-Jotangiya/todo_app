import '../../domain/entities/todo_list_entity.dart';

abstract class TodoListRepository {

  Future<void> createList(
      TodoListEntity todoList,
      );

  Future<List<TodoListEntity>> getLists();

  Future<void> deleteList(String id);

  Future<void> renameList(
      TodoListEntity todoList,
      );

}