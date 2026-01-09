import 'package:supabase_flutter/supabase_flutter.dart';
import '../dashboard/task_model.dart';

class SupabaseService {
  final SupabaseClient _client = Supabase.instance.client;

  Future<List<Task>> fetchTasks() async {
    try {
      final userId = _client.auth.currentUser?.id;
      if (userId == null) {
        print('Error: No authenticated user');
        return [];
      }

      print('Fetching tasks for user: $userId');

      final response = await _client
          .from('tasks')
          .select()
          .eq('user_id', userId)
          .order('created_at');

      print('Tasks response: $response');

      return (response).map((e) => Task.fromMap(e)).toList();
    } catch (e, stackTrace) {
      print('Error fetching tasks: $e');
      print('Stack trace: $stackTrace');
      rethrow;
    }
  }

  Future<void> addTask(String title) async {
    await _client.from('tasks').insert({
      'title': title,
      'user_id': _client.auth.currentUser!.id,
      'is_completed': false,
    });
  }

  Future<void> toggleTask(String taskId, bool isCompleted) async {
    await _client
        .from('tasks')
        .update({'is_completed': isCompleted})
        .eq('id', taskId);
  }

  Future<void> deleteTask(String taskId) async {
    await _client.from('tasks').delete().eq('id', taskId);
  }

  Future<void> updateTask(String taskId, String title) async {
    await _client.from('tasks').update({'title': title}).eq('id', taskId);
  }
}
