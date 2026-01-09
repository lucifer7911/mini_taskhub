import 'package:flutter/material.dart';
import 'package:mini_taskhub/dashboard/task_model.dart';
import 'package:provider/provider.dart';

import '../app/theme.dart';
import '../app/theme_provider.dart';
import 'task_provider.dart';
import 'add_task_bottom_sheet.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<TaskProvider>().loadTasks());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,

      /// 🟦 APP BAR
      appBar: AppBar(
        backgroundColor: AppTheme.background,
        elevation: 0,
        title: const Text('Dashboard'),
        actions: [
          /// 🌗 THEME TOGGLE
          IconButton(
            icon: const Icon(Icons.brightness_6),
            onPressed: () {
              context.read<ThemeProvider>().toggleTheme();
            },
          ),
        ],
      ),

      /// ➕ ADD TASK
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppTheme.primary,
        child: const Icon(Icons.add, color: Colors.black),
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (_) => const AddTaskBottomSheet(),
          );
        },
      ),

      /// 📋 BODY
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Consumer<TaskProvider>(
          builder: (context, provider, _) {
            if (provider.loading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (provider.tasks.isEmpty) {
              return const Center(
                child: Text(
                  'No tasks yet',
                  style: TextStyle(color: Colors.white),
                ),
              );
            }

            final ongoing = provider.tasks
                .where((t) => !t.isCompleted)
                .toList();
            final completed = provider.tasks
                .where((t) => t.isCompleted)
                .toList();

            return ListView(
              children: [
                /// 👋 WELCOME
                const Text(
                  'Welcome Back 👋',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 16),

                /// 🔍 SEARCH (UI ONLY)
                Container(
                  height: 52,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: AppTheme.card,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.search, color: AppTheme.textMuted),
                      SizedBox(width: 10),
                      Text(
                        'Search tasks',
                        style: TextStyle(color: AppTheme.textMuted),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 28),

                /// 🟡 ONGOING TASKS
                _sectionTitle('Ongoing Tasks'),
                const SizedBox(height: 12),
                ...ongoing.map((task) => _taskCard(context, task)),

                /// ✅ COMPLETED TASKS
                if (completed.isNotEmpty) ...[
                  const SizedBox(height: 28),
                  _sectionTitle('Completed Tasks'),
                  const SizedBox(height: 12),
                  ...completed.map((task) => _taskCard(context, task)),
                ],
              ],
            );
          },
        ),
      ),
    );
  }

  /// 🏷 SECTION TITLE
  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  /// 📦 TASK CARD (EDIT + DELETE + TOGGLE)
  Widget _taskCard(BuildContext context, Task task) {
    return Dismissible(
      key: Key(task.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) {
        context.read<TaskProvider>().deleteTask(task.id);
      },
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        color: Colors.red,
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      child: GestureDetector(
        onTap: () {
          /// ✏️ EDIT TASK
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (_) => AddTaskBottomSheet(task: task),
          );
        },
        child: Container(
          margin: const EdgeInsets.only(bottom: 14),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppTheme.card,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  task.title,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    decoration: task.isCompleted
                        ? TextDecoration.lineThrough
                        : null,
                  ),
                ),
              ),
              Checkbox(
                value: task.isCompleted,
                onChanged: (_) => context.read<TaskProvider>().toggleTask(task),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
