import '../entities/task_entity.dart';
import '../repositories/task_repository.dart';

class GetTasksUseCase {

  final TaskRepository repository;

  GetTasksUseCase(this.repository);

  Future<List<TaskEntity>> call(
      String listId,
      ) async {

    return await repository.getTasks(
      listId,
    );

  }

}