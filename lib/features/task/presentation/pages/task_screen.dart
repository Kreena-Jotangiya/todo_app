import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../list/domain/entities/todo_list_entity.dart';

import '../../domain/entities/task_entity.dart';

import '../bloc/task_bloc.dart';
import '../bloc/task_event.dart';
import '../bloc/task_state.dart';

class TaskScreen extends StatefulWidget {

  final TodoListEntity todoList;

  const TaskScreen({
    super.key,
    required this.todoList,
  });

  @override
  State<TaskScreen> createState() => _TaskScreenState();

}

class _TaskScreenState
    extends State<TaskScreen> {

  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  @override
  void initState() {

    super.initState();
    context.read<TaskBloc>().add(

      GetTasksEvent(
        widget.todoList.id,
      ),
    );
  }

  void showAddTaskDialog() {
    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text(
            "Add Task",
          ),

          content: SingleChildScrollView(
            child: Column(
              mainAxisSize:
              MainAxisSize.min,
              children: [

                TextField(

                  controller: titleController,
                  decoration: const InputDecoration(
                    hintText: "Task Title",
                  ),

                ),

                const SizedBox(
                  height: 15,
                ),

                TextField(
                  controller: descriptionController,
                  decoration: const InputDecoration(
                    hintText: "Task Description",
                  ),
                ),
              ],
            ),
          ),

          actions: [

            TextButton(

              onPressed: () {
                Navigator.pop(
                  context,
                );

              },

              child: const Text(
                "Cancel",
              ),
            ),

            ElevatedButton(
              onPressed: () {
                if (titleController
                    .text
                    .trim()
                    .isEmpty) {
                  ScaffoldMessenger.of(
                      context)
                      .showSnackBar(
                    const SnackBar(
                      content: Text(
                        "Task title required",
                      ),
                    ),
                  );

                  return;
                }
                final task = TaskEntity(

                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  title: titleController.text.trim(),
                  description: descriptionController.text.trim(),

                  isCompleted: false,

                  createdAt: DateTime.now(),
                  listId: widget.todoList.id,
                  userId: FirebaseAuth.instance.currentUser!.uid,
                );

                context
                    .read<TaskBloc>()
                    .add(

                  AddTaskEvent(
                    task,
                  ),

                );

                titleController.clear();

                descriptionController
                    .clear();

                Navigator.pop(
                  context,
                );

              },

              child: const Text(
                "Add",
              ),

            ),

          ],
        );

      },

    );

  }

  void showEditTaskDialog(
      TaskEntity task,
      ) {

    titleController.text = task.title;
    descriptionController.text = task.description;

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text(
            "Edit Task",
          ),

          content: SingleChildScrollView(
            child: Column(

              mainAxisSize: MainAxisSize.min,

              children: [

                TextField(

                  controller: titleController,
                  decoration: const InputDecoration(
                    hintText:
                    "Task Title",
                  ),

                ),

                const SizedBox(
                  height: 15,
                ),

                TextField(
                  controller: descriptionController,
                  decoration: const InputDecoration(
                    hintText:
                    "Task Description",
                  ),
                ),
              ],
            ),
          ),

          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(
                  context,
                );
              },

              child: const Text(
                "Cancel",
              ),
            ),
            ElevatedButton(
              onPressed: () {

                if (titleController
                    .text
                    .trim()
                    .isEmpty) {

                  ScaffoldMessenger.of(
                      context)
                      .showSnackBar(

                    const SnackBar(
                      content: Text(
                        "Task title required",
                      ),
                    ),

                  );

                  return;

                }

                final updatedTask =
                TaskEntity(

                  id: task.id,

                  title:
                  titleController
                      .text
                      .trim(),

                  description:
                  descriptionController
                      .text
                      .trim(),

                  isCompleted:
                  task.isCompleted,

                  createdAt:
                  task.createdAt,

                  listId:
                  task.listId,

                  userId:
                  task.userId,

                );

                context
                    .read<TaskBloc>()
                    .add(

                  UpdateTaskEvent(
                    updatedTask,
                  ),

                );

                titleController.clear();

                descriptionController
                    .clear();

                Navigator.pop(
                  context,
                );

              },

              child: const Text(
                "Save",
              ),

            ),

          ],
        );

      },

    );

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: Text(
          widget.todoList.title,
        ),

      ),

      floatingActionButton:
      FloatingActionButton(

        onPressed:
        showAddTaskDialog,

        child: const Icon(
          Icons.add,
        ),

      ),

      body: Padding(

        padding:
        const EdgeInsets.all(
          16,
        ),

        child: BlocBuilder<
            TaskBloc,
            TaskState>(

          builder: (
              context,
              state,
              ) {

            if (state
            is TaskLoading) {

              return const Center(

                child:
                CircularProgressIndicator(),

              );

            }

            if (state
            is TaskLoaded) {

              if (state.tasks
                  .isEmpty) {

                return const Center(

                  child: Text(

                    "No Tasks Found",

                    style: TextStyle(

                      fontSize: 22,

                      fontWeight:
                      FontWeight
                          .bold,

                    ),

                  ),

                );

              }

              return ListView.builder(

                itemCount:
                state.tasks.length,

                itemBuilder:
                    (
                    context,
                    index,
                    ) {

                  final task =
                  state.tasks[
                  index];

                  return Dismissible(

                    key:
                    ValueKey(
                      task.id,
                    ),

                    background:
                    Container(

                      alignment:
                      Alignment
                          .centerRight,

                      padding:
                      const EdgeInsets
                          .only(
                        right: 20,
                      ),

                      color:
                      Colors.red,

                      child:
                      const Icon(

                        Icons.delete,

                        color:
                        Colors
                            .white,

                      ),

                    ),

                    onDismissed:
                        (_) {

                      context
                          .read<
                          TaskBloc>()
                          .add(

                        DeleteTaskEvent(

                          taskId:
                          task.id,

                          listId:
                          task.listId,

                        ),

                      );

                    },

                    child: Card(

                      margin:
                      const EdgeInsets
                          .only(
                        bottom: 15,
                      ),

                      child:
                      ListTile(

                        onTap: () {

                          showEditTaskDialog(
                            task,
                          );

                        },

                        leading:
                        Checkbox(

                          value:
                          task
                              .isCompleted,

                          onChanged:
                              (
                              value,
                              ) {

                            final updatedTask =
                            TaskEntity(

                              id:
                              task.id,

                              title:
                              task.title,

                              description:
                              task.description,

                              isCompleted:
                              value ??
                                  false,

                              createdAt:
                              task.createdAt,

                              listId:
                              task.listId,

                              userId:
                              task.userId,
                            );

                            context
                                .read<
                                TaskBloc>()
                                .add(

                              UpdateTaskEvent(
                                updatedTask,
                              ),
                            );
                          },
                        ),
                        title:
                        Text(
                          task.title,
                        ),

                        subtitle:
                        Text(
                          task.description,
                        ),
                      ),
                    ),
                  );
                },
              );
            }

            if (state
            is TaskError) {
              return Center(

                child: Text(
                  state.message,
                ),
              );
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}