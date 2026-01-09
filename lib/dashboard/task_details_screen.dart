import 'package:flutter/material.dart';
import '../app/theme.dart';
import 'add_task_bottom_sheet.dart';

class TaskDetailsScreen extends StatelessWidget {
  final String title;

  const TaskDetailsScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Task Details',
          style: TextStyle(color: Colors.white),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit, color: Colors.white),
            onPressed: () {
              // future edit feature
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// TITLE
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 24),

            /// DUE DATE + TEAM
            Row(
              children: [
                _infoBox(
                  icon: Icons.calendar_today,
                  label: 'Due Date',
                  value: '20 June',
                ),
                const SizedBox(width: 16),
                _infoBox(
                  icon: Icons.group,
                  label: 'Project Team',
                  value: '👤👤👤',
                ),
              ],
            ),

            const SizedBox(height: 28),

            /// PROJECT DETAILS
            const Text(
              'Project Details',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Lorem Ipsum is simply dummy text of the printing and '
              'typesetting industry. Lorem Ipsum has been the industry\'s '
              'standard dummy text ever since the 1500s.',
              style: TextStyle(color: AppTheme.textMuted, height: 1.6),
            ),

            const SizedBox(height: 28),

            /// PROGRESS
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Project Progress',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      height: 60,
                      width: 60,
                      child: CircularProgressIndicator(
                        value: 0.6,
                        strokeWidth: 6,
                        backgroundColor: Colors.black26,
                        valueColor: const AlwaysStoppedAnimation(
                          AppTheme.primary,
                        ),
                      ),
                    ),
                    const Text('60%', style: TextStyle(color: Colors.white)),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 28),

            /// ALL TASKS
            const Text(
              'All Tasks',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            _taskRow('User Interviews', true),
            _taskRow('Wireframes', true),
            _taskRow('Design System', true),
            _taskRow('Icons', false),
            _taskRow('Final Mockups', false),

            const SizedBox(height: 32),

            /// ADD TASK BUTTON (CONNECTED)
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: () async {
                  final result = await showModalBottomSheet<String>(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: AppTheme.background,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(24),
                      ),
                    ),
                    builder: (_) => const AddTaskBottomSheet(),
                  );

                  if (result != null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Task "$result" added')),
                    );
                  }
                },
                child: const Text(
                  'Add Task',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ================= INFO BOX =================
  Widget _infoBox({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppTheme.card,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: AppTheme.primary),
            const SizedBox(height: 10),
            Text(label, style: const TextStyle(color: AppTheme.textMuted)),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ================= TASK ROW =================
  Widget _taskRow(String title, bool done) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.card,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(color: Colors.white, fontSize: 16),
          ),
          Container(
            height: 36,
            width: 36,
            decoration: BoxDecoration(
              color: AppTheme.primary,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              done ? Icons.check : Icons.circle_outlined,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
