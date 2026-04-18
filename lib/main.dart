import 'dart:math';
import 'package:flutter/material.dart';
import 'to_do_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BlocProvider(create: (_) => TodoCubit(), child: TodoPage()),
    );
  }
}


class TodoPage extends StatelessWidget {
  TodoPage({super.key});

  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Todo Cubit'), centerTitle: true),
      body: Column(
        children: [
     
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: const InputDecoration(
                      hintText: 'Enter task',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () {
                    context.read<TodoCubit>().addTask(controller.text);
                    controller.clear();
                  },
                  child: const Text('Add'),
                ),
              ],
            ),
          ),

        
          ElevatedButton(
            onPressed: () {
              context.read<TodoCubit>().pickRandomTask();
            },
            child: const Text("Pick Random Task "),
          ),

       
          BlocBuilder<TodoCubit, List<String>>(
            builder: (context, tasks) {
              final cubit = context.read<TodoCubit>();

              if (cubit.selectedTask == null) {
                return const SizedBox();
              }

              return Padding(
                padding: const EdgeInsets.all(10),
                child: Text(
                  "Start with: ${cubit.selectedTask}",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              );
            },
          ),

          Expanded(
            child: BlocBuilder<TodoCubit, List<String>>(
              builder: (context, tasks) {
                if (tasks.isEmpty) {
                  return const Center(child: Text('No tasks yet'));
                }

                return ListView.builder(
                  itemCount: tasks.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      title: Text(tasks[index]),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () {
                          context.read<TodoCubit>().removeTask(index);
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
