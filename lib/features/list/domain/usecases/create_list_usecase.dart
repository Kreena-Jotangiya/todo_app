import '../../data/repositories/todo_list_repository.dart';
import '../entities/todo_list_entity.dart';

class CreateListUseCase {

  final TodoListRepository repository;

  CreateListUseCase(this.repository);

  Future<void> call(
      TodoListEntity todoList,
      ) async {

    await repository.createList(todoList);

  }

}