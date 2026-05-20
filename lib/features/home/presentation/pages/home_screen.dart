import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart'
as backgroundColor;

import '../../../../core/widgets/common_widgets.dart';
import '../../../list/domain/entities/todo_list_entity.dart';
import '../../../list/presentation/bloc/todo_list_bloc.dart';
import '../../../list/presentation/bloc/todo_list_event.dart';
import '../../../list/presentation/bloc/todo_list_state.dart';
import '../../../profile/presentation/pages/profile_screen.dart';
import '../../../task/presentation/pages/task_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final listController = TextEditingController();

  final FocusNode listFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();

    context.read<TodoListBloc>().add(GetListsEvent(),
    );
  }

  @override
  void dispose() {
    listController.dispose();
    listFocusNode.dispose();
    super.dispose();
  }

  void showAddListDialog() {
    listController.clear();

    showDialog(
      context: context,
      builder: (_) {
        Future.delayed(
          const Duration(milliseconds: 200),
              () {
            listFocusNode.requestFocus();
          },
        );

        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),

          title: const Text(
            "Create New List",
          ),

          content: CustomTextField(
            controller: listController,
            focusNode: listFocusNode,
            hintText: "Enter list name",
            textInputAction: TextInputAction.done,
            onSubmitted: () {
              createList();
            },
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text(
                "Cancel",
              ),
            ),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor:
                backgroundColor.AppColors.primaryButton,
              ),

              onPressed: createList,
              child: const Text(
                "Create",
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void createList() {
    if (listController.text.trim().isEmpty) {
      CustomSnackbar.show(
        context,
        "List name required",
      );

      return;
    }

    final todoList = TodoListEntity(
      id: DateTime.now()
          .millisecondsSinceEpoch
          .toString(),

      title: listController.text.trim(),
      createdAt: DateTime.now(),
      userId: FirebaseAuth.instance.currentUser!.uid,
    );

    context.read<TodoListBloc>().add(
      CreateListEvent(todoList),
    );

    listController.clear();
    Navigator.pop(context);
  }

  void showRenameDialog(
      TodoListEntity todoList,
      ) {
    listController.text = todoList.title;
    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),

          title: const Text(
            "Rename List",
          ),
          content: CustomTextField(
            controller: listController,
            hintText: "Enter new name",
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },

              child: const Text(
                "Cancel",
              ),
            ),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor:
                backgroundColor.AppColors.primaryButton,
              ),

              onPressed: () {
                if (listController.text
                    .trim()
                    .isEmpty) {
                  CustomSnackbar.show(
                    context,
                    "List name required",
                  );
                  return;
                }

                final updatedList = TodoListEntity(
                  id: todoList.id,
                  title: listController.text.trim(),
                  createdAt:
                  todoList.createdAt,
                  userId: todoList.userId,
                );

                context
                    .read<TodoListBloc>()
                    .add(
                  RenameListEvent(
                    updatedList,
                  ),
                );

                listController.clear();
                Navigator.pop(context);
              },

              child: const Text("Save",
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(
      BuildContext context,
      ) {
    return Scaffold(
      backgroundColor:
      backgroundColor.AppColors.background,

      appBar: AppBar(
        centerTitle: true,
        backgroundColor: backgroundColor.AppColors.background,
        elevation: 0,
        title: const Text(
          "My Todo",
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),

        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                    const ProfileScreen(),
                  ),
                );
              },

              child: Container(
                padding: const EdgeInsets.all(2),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [
                      backgroundColor.AppColors.primary,
                      backgroundColor.AppColors.secondaryButton,
                    ],
                  ),
                ),

                child: const CircleAvatar(
                  radius: 22,
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.person,
                    color: backgroundColor.AppColors.primaryButton,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: backgroundColor.AppColors.primaryButton,
        onPressed: showAddListDialog,
        icon: const Icon(
          Icons.add,
          color: Colors.white,
        ),

        label: const Text(
          "New List",
          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: BlocBuilder<
            TodoListBloc,
            TodoListState>(
          builder: (context, state) {
            if (state
            is TodoListLoading) {
              return const CustomLoader();
            }

            if (state
            is TodoListLoaded) {
              if (state.lists.isEmpty) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    Icon(
                      Icons.note_alt_outlined,
                      size: 100,
                      color:
                      Colors.grey.shade400,
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      "No Todo Lists Yet",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      "Create your first todo list",
                      style: TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                  ],
                );
              }

              return RefreshIndicator(
                onRefresh: () async {
                  context
                      .read<TodoListBloc>()
                      .add(
                    GetListsEvent(),
                  );
                },

                child: ListView.builder(
                  itemCount:
                  state.lists.length,

                  itemBuilder:
                      (context, index) {
                    final todoList =
                    state.lists[index];

                    return Container(
                      margin:
                      const EdgeInsets.only(
                        bottom: 18,
                      ),

                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        gradient: LinearGradient(
                          colors: [
                            Colors.pink.shade50,
                            Colors.pink.shade50,
                          ],
                        ),
                      ),

                      child: ListTile(
                        contentPadding:
                        const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),

                        leading: Container(
                          padding:
                          const EdgeInsets.all(12),

                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                backgroundColor
                                    .AppColors
                                    .primary,

                                backgroundColor
                                    .AppColors
                                    .primaryButton,
                              ],
                            ),

                            borderRadius: BorderRadius.circular(16),
                          ),

                          child: const Icon(
                            Icons.list_alt,
                            color: Colors.white,
                          ),
                        ),

                        title: Text(
                          todoList.title,
                          style:
                          const TextStyle(
                            fontSize: 18,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),

                        subtitle:
                        const Padding(
                          padding:
                          EdgeInsets.only(
                            top: 5,
                          ),

                          child: Text(
                            "Manage your tasks",
                            style: TextStyle(
                              color: Colors.grey,
                            ),
                          ),
                        ),

                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  TaskScreen(
                                    todoList:
                                    todoList,
                                  ),
                            ),
                          );
                        },

                        trailing:
                        PopupMenuButton(
                          shape:
                          RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(
                              16,
                            ),
                          ),

                          itemBuilder: (_) => [
                            const PopupMenuItem(
                              value: 'rename',
                              child: Text(
                                "Rename",
                              ),
                            ),

                            const PopupMenuItem(
                              value: 'delete',
                              child: Text(
                                "Delete",
                              ),
                            ),
                          ],

                          onSelected: (value) {
                            if (value ==
                                'rename') {
                              showRenameDialog(
                                todoList,
                              );
                            }

                            if (value == 'delete') {
                              context
                                  .read<
                                  TodoListBloc>()
                                  .add(
                                DeleteListEvent(
                                  todoList.id,
                                ),
                              );
                            }
                          },
                        ),
                      ),
                    );
                  },
                ),
              );
            }

            if (state
            is TodoListError) {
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