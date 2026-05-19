import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/datasource/todo_list_remote_datasource.dart';
import '../../data/repositories/todo_list_repository_impl.dart';

import '../../domain/usecases/create_list_usecase.dart';
import '../../domain/usecases/delete_list_usecase.dart';
import '../../domain/usecases/get_list_usecase.dart';
import '../../domain/usecases/rename_list_usecase.dart';

import 'todo_list_event.dart';
import 'todo_list_state.dart';

class TodoListBloc
    extends Bloc<TodoListEvent, TodoListState> {

  late CreateListUseCase createListUseCase;
  late GetListsUseCase getListsUseCase;
  late DeleteListUseCase deleteListUseCase;
  late RenameListUseCase renameListUseCase;

  TodoListBloc() : super(TodoListInitial()) {

    final repository = TodoListRepositoryImpl(

      remoteDatasource: TodoListRemoteDatasource(
        firestore: FirebaseFirestore.instance,
      ),

    );

    createListUseCase =
        CreateListUseCase(repository);

    getListsUseCase =
        GetListsUseCase(repository);

    deleteListUseCase =
        DeleteListUseCase(repository);

    renameListUseCase =
        RenameListUseCase(repository);

    on<CreateListEvent>(_onCreateList);
    on<GetListsEvent>(_onGetLists);
    on<DeleteListEvent>(_onDeleteList);
    on<RenameListEvent>(_onRenameList);

  }

  Future<void> _onCreateList(
      CreateListEvent event,
      Emitter<TodoListState> emit,
      ) async {

    try {

      await createListUseCase(event.todoList);

      final lists = await getListsUseCase();

      emit(TodoListLoaded(lists));

    } catch (e) {

      emit(
        TodoListError(
          e.toString(),
        ),
      );

    }

  }

  Future<void> _onGetLists(
      GetListsEvent event,
      Emitter<TodoListState> emit,
      ) async {

    emit(TodoListLoading());

    try {

      final lists = await getListsUseCase();

      emit(TodoListLoaded(lists));

    } catch (e) {

      emit(
        TodoListError(
          e.toString(),
        ),
      );

    }

  }

  Future<void> _onDeleteList(
      DeleteListEvent event,
      Emitter<TodoListState> emit,
      ) async {

    try {

      await deleteListUseCase(event.id);

      final lists = await getListsUseCase();

      emit(TodoListLoaded(lists));

    } catch (e) {

      emit(
        TodoListError(
          e.toString(),
        ),
      );

    }

  }

  Future<void> _onRenameList(
      RenameListEvent event,
      Emitter<TodoListState> emit,
      ) async {

    try {

      await renameListUseCase(event.todoList);

      final lists = await getListsUseCase();

      emit(TodoListLoaded(lists));

    } catch (e) {

      emit(
        TodoListError(
          e.toString(),
        ),
      );

    }

  }

}