import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../../core/widgets/common_widgets.dart';
import '../../../task/presentation/pages/task_screen.dart';
import '../../../list/domain/entities/todo_list_entity.dart';
import '../../../list/presentation/bloc/todo_list_bloc.dart';
import '../../../list/presentation/bloc/todo_list_event.dart';
import '../../../list/presentation/bloc/todo_list_state.dart';

import '../../../profile/presentation/pages/profile_screen.dart';

class HomeScreen extends StatefulWidget {

  const HomeScreen({
    super.key,
  });

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();

}

class _HomeScreenState extends State<HomeScreen> {

  final listController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<TodoListBloc>().add(
      GetListsEvent(),
    );
  }

  void showAddListDialog() {
    showDialog(context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text(
            "Create New List"),

          content: CustomTextField(
            controller: listController,
            hintText: "Enter list name"),

          actions: [TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Cancel"),
            ),

            ElevatedButton(
              onPressed: () {
                if (listController.text.trim().isEmpty) {
                  CustomSnackbar.show(
                    context, "List name required");
                  return;
                }

                final todoList = TodoListEntity(

                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  title: listController.text.trim(),
                  createdAt: DateTime.now(),
                  userId: FirebaseAuth.instance.currentUser!.uid,
                );

                context.read<TodoListBloc>().add(
                  CreateListEvent(
                    todoList),
                );
                listController.clear();
                Navigator.pop(context,);
              },
              child: const Text("Create"),
            ),
          ],
        );
      },
    );
  }

  void showRenameDialog(
      TodoListEntity todoList,
      ) {
    listController.text = todoList.title;
    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text("Rename List"),

          content: CustomTextField(
            controller: listController,
            hintText: "Enter new name"),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Cancel"),
            ),

            ElevatedButton(
              onPressed: () {
                if (listController
                    .text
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
                  createdAt: todoList.createdAt,
                  userId: todoList.userId,
                );

                context.read<TodoListBloc>().add(
                  RenameListEvent(updatedList),
                );

                listController.clear();
                Navigator.pop(context);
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
  Widget build(
      BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Todo Lists",
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                  const ProfileScreen(),
                ),
              );
            },
            icon: const Icon(Icons.person),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: showAddListDialog,
        child: const Icon(Icons.add),
      ),
      body: Padding(padding:
        const EdgeInsets.all(16),

        child: BlocBuilder<
            TodoListBloc,
            TodoListState>(

          builder:
              (context, state) {

            if (state
            is TodoListLoading) {
              return const CustomLoader();
            }

            if (state
            is TodoListLoaded) {

              if (state.lists.isEmpty) {

                return const EmptyWidget(
                  title: "No Lists Found",
                );
              }

              return ListView.builder(
                itemCount: state.lists.length,
                itemBuilder:
                    (context, index) {
                  final todoList = state.lists[index];

                  return Card(
                    margin: const EdgeInsets.only(
                      bottom: 15),
                    child: ListTile(
                      leading:
                      const Icon(Icons.list),
                      title: Text(todoList.title),
                      subtitle: const Text("Add tasks"),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => TaskScreen(todoList: todoList),
                          ),
                        );
                      },

                      trailing: PopupMenuButton(
                        itemBuilder: (_) => [
                          const PopupMenuItem(
                            value: 'rename',
                            child: Text("Rename"),
                          ),

                          const PopupMenuItem(
                            value: 'delete',
                            child: Text("Delete"),
                          ),
                        ],

                        onSelected: (value) {
                          if (value == 'rename') {
                            showRenameDialog(todoList);
                          }

                          if (value == 'delete') {
                            context.read<TodoListBloc>()
                                .add(DeleteListEvent(todoList.id),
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
            is TodoListError) {
              return Center(
                child: Text(state.message),
              );
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}