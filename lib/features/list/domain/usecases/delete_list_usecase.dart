import '../../data/repositories/todo_list_repository.dart';

class DeleteListUseCase {

  final TodoListRepository repository;

  DeleteListUseCase(this.repository);

  Future<void> call(String id) async {

    await repository.deleteList(id);

  }

}