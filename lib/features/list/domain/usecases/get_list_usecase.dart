import '../../data/repositories/todo_list_repository.dart';
import '../entities/todo_list_entity.dart';

class GetListsUseCase {

  final TodoListRepository repository;

  GetListsUseCase(this.repository);

  Future<List<TodoListEntity>> call() async {

    return await repository.getLists();

  }

}