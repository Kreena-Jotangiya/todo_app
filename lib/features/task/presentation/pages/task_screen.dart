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
  final descriptionController = TextEditingController();
  final FocusNode titleFocusNode = FocusNode();
  String selectedPriority = "Low";
  double progressValue = 0;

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
    descriptionController.dispose();
    titleFocusNode.dispose();
    super.dispose();
  }

  void showAddTaskDialog() {
    titleController.clear();
    descriptionController.clear();
    selectedPriority = "Low";
    progressValue = 0;

    showDialog(
      context: context,
      builder: (_) {
        Future.delayed(
          const Duration(
              milliseconds: 100),
              () {
            titleFocusNode.requestFocus();
          },
        );

        return StatefulBuilder(
          builder: (
              context,
              setState,
              ) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),

              title: const Text(
                "Add New Task",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),

              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CustomTextField(
                      controller: titleController,
                      focusNode: titleFocusNode,
                      hintText: "Task Title",
                      prefixIcon: Icons.task_alt,
                    ),

                    const SizedBox(height: 16),

                    CustomTextField(
                      controller: descriptionController,
                      hintText: "Task Description",
                      prefixIcon: Icons.notes, maxLines: 4),

                    const SizedBox(height: 20),

                    DropdownButtonFormField<
                        String>(
                      value:
                      selectedPriority,
                      decoration: InputDecoration(
                        labelText: "Priority",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      items: ["Low", "Medium", "High"]
                          .map(
                            (priority) =>
                            DropdownMenuItem(
                              value: priority,
                              child: Text(priority),
                            ),
                      )
                          .toList(),
                      onChanged:
                          (value) {
                        setState(() {
                          selectedPriority = value!;
                        });
                      },
                    ),

                    const SizedBox(height: 20),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Progress : ${progressValue.toInt()}%",
                        ),

                        Slider(
                          value: progressValue,
                          min: 0,
                          max: 100,
                          divisions: 10,
                          activeColor: backgroundColor.AppColors.primaryButton,
                          label: "${progressValue.toInt()}%",
                          onChanged:
                              (value) {
                            setState(() {
                              progressValue = value;
                            });
                          },
                        ),
                      ],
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
                  child: const Text("Cancel",
                  ),
                ),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: backgroundColor.AppColors
                        .primaryButton,
                  ),
                  onPressed: () {
                    if (titleController
                        .text
                        .trim()
                        .isEmpty) {
                      CustomSnackbar.show(
                        context,
                        "Task title required",
                      );
                      return;
                    }

                    final task = TaskEntity(
                      id: DateTime.now()
                          .millisecondsSinceEpoch
                          .toString(),
                      title: titleController
                          .text
                          .trim(),
                      description: descriptionController.text.trim(),
                      isCompleted: false,
                      createdAt: DateTime.now(),
                      listId: widget.todoList.id,
                      userId: FirebaseAuth.instance.currentUser!.uid,
                      priority: selectedPriority,
                      progress: progressValue,
                    );

                    context
                        .read<TaskBloc>()
                        .add(
                      AddTaskEvent(
                        task,
                      ),
                    );

                    Navigator.pop(
                      context,
                    );
                  },
                  child: const Text(
                    "Add",
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void showEditTaskDialog(
      TaskEntity task) {
    titleController.text =
        task.title;

    descriptionController.text =
        task.description;

    selectedPriority =
        task.priority;

    progressValue =
        task.progress.toDouble();

    showDialog(
      context: context,
      builder: (_) {
        return StatefulBuilder(
          builder: (
              context,
              setState,
              ) {
            return AlertDialog(
              shape:
              RoundedRectangleBorder(
                borderRadius:
                BorderRadius.circular(
                  24,
                ),
              ),

              title: const Text(
                "Edit Task",
                style: TextStyle(
                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              content:
              SingleChildScrollView(
                child: Column(
                  mainAxisSize:
                  MainAxisSize.min,
                  children: [
                    CustomTextField(
                      controller:
                      titleController,
                      hintText:
                      "Task Title",
                    ),

                    const SizedBox(
                      height: 16,
                    ),

                    CustomTextField(
                      controller:
                      descriptionController,
                      hintText:
                      "Task Description",
                      maxLines: 4,
                    ),

                    const SizedBox(
                      height: 20,
                    ),

                    DropdownButtonFormField<
                        String>(
                      value:
                      selectedPriority,
                      decoration:
                      InputDecoration(
                        labelText:
                        "Priority",
                        border:
                        OutlineInputBorder(
                          borderRadius:
                          BorderRadius
                              .circular(
                            16,
                          ),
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
                          (value) {
                        setState(() {
                          selectedPriority =
                          value!;
                        });
                      },
                    ),

                    const SizedBox(
                      height: 20,
                    ),

                    Column(
                      crossAxisAlignment:
                      CrossAxisAlignment
                          .start,
                      children: [
                        Text(
                          "Progress : ${progressValue.toInt()}%",
                        ),

                        Slider(
                          value:
                          progressValue,
                          min: 0,
                          max: 100,
                          divisions: 10,
                          activeColor:
                          backgroundColor
                              .AppColors
                              .primaryButton,
                          label:
                          "${progressValue.toInt()}%",
                          onChanged:
                              (value) {
                            setState(() {
                              progressValue =
                                  value;
                            });
                          },
                        ),
                      ],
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
                  style:
                  ElevatedButton
                      .styleFrom(
                    backgroundColor:
                    backgroundColor
                        .AppColors
                        .primaryButton,
                  ),
                  onPressed: () {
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
                      task
                          .isCompleted,
                      createdAt:
                      task.createdAt,
                      listId: task.listId,
                      userId: task.userId,
                      priority: selectedPriority,
                      progress: progressValue,
                    );

                    context
                        .read<TaskBloc>()
                        .add(
                      UpdateTaskEvent(
                        updatedTask,
                      ),
                    );

                    Navigator.pop(
                      context,
                    );
                  },
                  child: const Text(
                    "Save",
                    style: TextStyle(
                      color:
                      Colors.white,
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(
      BuildContext context) {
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
      FloatingActionButton
          .extended(
        backgroundColor:
        backgroundColor
            .AppColors
            .primaryButton,
        onPressed:
        showAddTaskDialog,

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

        child: BlocBuilder<
            TaskBloc,
            TaskState>(
          builder:
              (context, state) {
            if (state
            is TaskLoading) {
              return const CustomLoader();
            }

            if (state
            is TaskLoaded) {
              if (state
                  .tasks
                  .isEmpty) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.task_outlined,
                      size: 100,
                      color: Colors
                          .grey
                          .shade400,
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      "No Tasks Yet",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text("Create your first task",
                      style: TextStyle(
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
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

                  return Container(
                    margin:
                    const EdgeInsets
                        .only(
                      bottom: 18,
                    ),

                    decoration:
                    BoxDecoration(
                      color:
                      Colors.pink.shade50,

                      borderRadius: BorderRadius.circular(24),

                      boxShadow: [
                        BoxShadow(
                          color: Colors
                              .black
                              .withOpacity(
                            0.05,
                          ),
                          blurRadius:
                          10,
                          offset:
                          const Offset(
                            0,
                            4,
                          ),
                        ),
                      ],
                    ),

                    child: ListTile(
                      contentPadding:
                      const EdgeInsets
                          .symmetric(
                        horizontal:
                        20,
                        vertical:
                        12,
                      ),

                      onTap: () {
                        showEditTaskDialog(
                          task,
                        );
                      },

                      leading: Checkbox(

                        activeColor:
                        backgroundColor
                            .AppColors
                            .primaryButton,

                        value:
                        task.isCompleted,

                        onChanged: (
                            value,
                            ) {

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

                        style:
                        const TextStyle(
                          fontSize:
                          18,
                          fontWeight:
                          FontWeight
                              .bold,
                        ),
                      ),

                      subtitle:
                      Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,

                        children: [
                          const SizedBox(
                            height: 6,
                          ),

                          Text(
                            task.description
                                .isEmpty
                                ? "No Description"
                                : task
                                .description,

                            maxLines:
                            4,

                            overflow:
                            TextOverflow
                                .ellipsis,

                            style:
                            TextStyle(
                              color: Colors
                                  .grey
                                  .shade700,
                            ),
                          ),
                          const SizedBox(height: 10),

                          Text(
                            "Priority : ${task.priority}",
                          ),
                          const SizedBox(height: 6),

                          LinearProgressIndicator(
                            value: task
                                .progress /
                                100,
                            minHeight: 8,
                            borderRadius: BorderRadius.circular(20),

                            backgroundColor: Colors.grey
                                .shade300,

                            color: backgroundColor
                                .AppColors
                                .primaryButton,
                          ),

                          const SizedBox(height: 5),

                          Text(
                            "${task.progress}% Completed",
                          ),
                        ],
                      ),

                      trailing:
                      PopupMenuButton(
                        itemBuilder:
                            (_) => [
                          const PopupMenuItem(
                            value: 'delete',
                            child: Text("Delete"),
                          ),
                        ],

                        onSelected:
                            (value) {
                          if (value == 'delete') {
                            context.read<TaskBloc>().add(
                              DeleteTaskEvent(
                                taskId: task.id,
                                listId: task.listId,
                              ),
                            );
                          }
                        },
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