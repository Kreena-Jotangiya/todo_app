import '../../data/repositories/todo_list_repository.dart';
import '../entities/todo_list_entity.dart';

class RenameListUseCase {

  final TodoListRepository repository;

  RenameListUseCase(this.repository);

  Future<void> call(
      TodoListEntity todoList,
      ) async {

    await repository.renameList(todoList);

  }

}