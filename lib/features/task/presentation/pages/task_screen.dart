import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart'
as backgroundColor;

import '../../../../core/widgets/common_widgets.dart';
import '../../../list/domain/entities/todo_list_entity.dart';
import '../../domain/entities/task_entity.dart';
import '../bloc/task_bloc.dart';
import '../bloc/task_event.dart';
import '../bloc/task_state.dart';
import 'task_detail_screen.dart';

class TaskScreen extends StatefulWidget {

  final TodoListEntity todoList;

  const TaskScreen({
    super.key,
    required this.todoList,
  });

  @override
  State<TaskScreen> createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {

  final titleController = TextEditingController();
  final FocusNode titleFocusNode = FocusNode();
  final ValueNotifier<String>selectedPriority = ValueNotifier("Low");

  @override
  void initState() {
    super.initState();
    context.read<TaskBloc>().add(
      GetTasksEvent(
        widget.todoList.id,
      ),
    );
  }

  @override
  void dispose() {
    titleController.dispose();
    titleFocusNode.dispose();
    selectedPriority.dispose();
    super.dispose();
  }

  void showTaskBottomSheet({
    TaskEntity? task,
  }) {

    final isEdit =
        task != null;

    titleController.text = task?.title ?? "";
    selectedPriority.value = task?.priority ?? "Low";
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context)
                .viewInsets
                .bottom,
          ),

          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(30),
              ),
            ),

            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 50,
                    height: 5,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),

                  const SizedBox(height: 25),
                  Text(
                    isEdit
                        ? "Edit Task"
                        : "Add New Task",
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 25),
                  CustomTextField(
                    controller: titleController,
                    focusNode: titleFocusNode,
                    hintText: "Task Title",
                    prefixIcon: Icons.task_alt,
                  ),
                  const SizedBox(height: 20),

                  ValueListenableBuilder(
                    valueListenable: selectedPriority,
                    builder:
                        (
                        context,
                        value,
                        child,
                        ) {
                      return DropdownButtonFormField<String>(
                        value: value,
                        decoration: InputDecoration(
                          labelText: "Priority",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),

                        items: [
                          "Low",
                          "Medium",
                          "High",
                        ]
                            .map(
                              (priority) =>
                              DropdownMenuItem(

                                value:
                                priority,

                                child:
                                Text(
                                  priority,
                                ),
                              ),
                        )
                            .toList(),

                        onChanged:
                            (newValue) {

                          selectedPriority
                              .value =
                          newValue!;
                        },
                      );
                    },
                  ),

                  const SizedBox(
                    height: 20,
                  ),

                  SizedBox(
                    width: double.infinity,

                    child: ElevatedButton(

                      style:
                      ElevatedButton.styleFrom(
                        backgroundColor:
                        backgroundColor
                            .AppColors
                            .primaryButton,

                        padding:
                        const EdgeInsets.symmetric(
                          vertical: 16,
                        ),

                        shape:
                        RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(
                            18,
                          ),
                        ),
                      ),

                      onPressed: () {

                        if (titleController.text
                            .trim()
                            .isEmpty) {

                          CustomSnackbar.show(
                            context,
                            "Task title required",
                          );

                          return;
                        }

                        final taskEntity =
                        TaskEntity(

                          id:
                          task?.id ??
                              DateTime.now()
                                  .millisecondsSinceEpoch
                                  .toString(),

                          title:
                          titleController.text
                              .trim(),

                          description: task?.description ?? "",
                          isCompleted: task?.isCompleted ??
                              false,

                          createdAt: task?.createdAt ??
                              DateTime.now(),

                          listId:
                          widget.todoList.id,
                          userId: FirebaseAuth.instance
                              .currentUser!
                              .uid,

                          priority:
                          selectedPriority.value,

                          progress:
                          task?.progress ?? 0,
                        );

                        if (isEdit) {

                          context
                              .read<TaskBloc>()
                              .add(
                            UpdateTaskEvent(
                              taskEntity,
                            ),
                          );
                        }

                        else {

                          context
                              .read<TaskBloc>()
                              .add(
                            AddTaskEvent(
                              taskEntity,
                            ),
                          );
                        }

                        Navigator.pop(
                          context,
                        );
                      },

                      child: Text(
                        isEdit
                            ? "Save Task"
                            : "Add Task",

                        style:
                        const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
      backgroundColor
          .AppColors
          .background,

      appBar: AppBar(

        centerTitle: true,

        backgroundColor:
        backgroundColor
            .AppColors
            .background,

        elevation: 0,

        title: Text(

          widget.todoList.title,

          style: const TextStyle(
            fontSize: 26,
            fontWeight:
            FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ),

      floatingActionButton:
      FloatingActionButton.extended(

        backgroundColor:
        backgroundColor
            .AppColors
            .primaryButton,

        onPressed: () {
          showTaskBottomSheet();
        },

        icon: const Icon(
          Icons.add,
          color: Colors.white,
        ),

        label: const Text(
          "New Task",
          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ),

      body: Padding(

        padding:
        const EdgeInsets.all(20),

        child:
        BlocBuilder<TaskBloc, TaskState>(

          builder:
              (context, state) {

            if (state is TaskLoading) {
              return const CustomLoader();
            }
            if (state is TaskLoaded) {
              if (state.tasks.isEmpty) {
                return const Center(
                  child: Text(
                    "No Tasks Yet",
                  ),
                );
              }

              return ListView.builder(

                itemCount: state.tasks.length,
                itemBuilder: (context, index,)
                {
                  final task = state.tasks[index];
                  return Container(
                    margin: const EdgeInsets.only(
                      bottom: 18,
                    ),

                    decoration: BoxDecoration(
                      color: Colors.pink.shade50,
                      borderRadius: BorderRadius.circular(
                        24,
                      ),
                    ),

                    child: ListTile(
                      trailing: IconButton(

                        onPressed: () {

                          context
                              .read<TaskBloc>()
                              .add(
                            DeleteTaskEvent(
                              taskId: task.id,
                              listId: task.listId,
                            ),
                          );
                        },

                        icon: const Icon(
                          Icons.delete,
                          color: Colors.grey,
                        ),
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                TaskDetailScreen(
                                  task: task,
                                ),
                          ),
                        );
                      },

                      leading: Checkbox(
                        value: task.isCompleted,
                        activeColor: backgroundColor
                            .AppColors
                            .primaryButton,
                        onChanged: (value) {
                          final updatedTask = TaskEntity(
                            id: task.id,
                            title: task.title,
                            description: task.description,
                            isCompleted: value ?? false,
                            createdAt: task.createdAt,
                            listId: task.listId,
                            userId: task.userId,
                            priority: task.priority,
                            progress: (value ?? false)
                                ? 100
                                : 0,
                          );

                          context
                              .read<TaskBloc>()
                              .add(
                            UpdateTaskEvent(
                              updatedTask,
                            ),
                          );
                        },
                      ),
                      title: Text(
                        task.title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      subtitle: Padding(
                        padding: const EdgeInsets.only(
                          top: 6,
                        ),
                        child: Text(
                          "Priority : ${task.priority}",
                        ),
                      ),
                      // trailing: const Icon(
                      //   Icons.arrow_forward_ios,
                      //   size: 18,
                      // ),
                    ),
                  );
                },
              );
            }
            if (state is TaskError) {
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