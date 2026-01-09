import 'package:flutter/material.dart';
import '../services/supabase_service.dart';
import 'task_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class TaskProvider extends ChangeNotifier {
  final SupabaseService _service = SupabaseService();

  List<Task> tasks = [];
  bool loading = false;

  RealtimeChannel? _channel;

  /// 📥 LOAD TASKS
  Future<void> loadTasks() async {
    try {
      loading = true;
      notifyListeners();

      tasks = await _service.fetchTasks();
    } catch (e, stackTrace) {
      debugPrint('Error in loadTasks: $e');
      debugPrintStack(stackTrace: stackTrace);
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  /// ➕ ADD TASK
  Future<void> addTask(String title) async {
    await _service.addTask(title);
    await loadTasks();
  }

  /// ✏️ UPDATE TASK (NEW)
  Future<void> updateTask(String taskId, String newTitle) async {
    await _service.updateTask(taskId, newTitle);
    await loadTasks();
  }

  /// ✅ TOGGLE COMPLETE
  Future<void> toggleTask(Task task) async {
    await _service.toggleTask(task.id, !task.isCompleted);
    await loadTasks();
  }

  /// 🗑 DELETE TASK
  Future<void> deleteTask(String taskId) async {
    await _service.deleteTask(taskId);
    await loadTasks();
  }

  /// 🔴 SUPABASE REALTIME (OPTIONAL BUT POWERFUL)
  void startRealtime() {
    _channel = Supabase.instance.client
        .channel('public:tasks')
        .onPostgresChanges(
          event: PostgresChangeEvent.all,
          schema: 'public',
          table: 'tasks',
          callback: (_) {
            loadTasks();
          },
        )
        .subscribe();
  }

  @override
  void dispose() {
    if (_channel != null) {
      Supabase.instance.client.removeChannel(_channel!);
    }
    super.dispose();
  }
}
