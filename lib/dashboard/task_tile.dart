import 'package:flutter/material.dart';
import '../app/theme.dart';
import 'task_details_screen.dart';

class TaskTile extends StatelessWidget {
  final String title;
  final String dueDate;
  final double progress;

  const TaskTile({
    super.key,
    required this.title,
    required this.dueDate,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => TaskDetailsScreen(title: title)),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.card,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Team members',
                    style: TextStyle(color: AppTheme.textMuted, fontSize: 12),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: List.generate(
                      3,
                      (i) => const Padding(
                        padding: EdgeInsets.only(right: 4),
                        child: CircleAvatar(
                          radius: 10,
                          backgroundImage: AssetImage('assets/avatar.png'),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Due on : $dueDate',
                    style: const TextStyle(color: AppTheme.textMuted),
                  ),
                ],
              ),
            ),
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  height: 60,
                  width: 60,
                  child: CircularProgressIndicator(
                    value: progress,
                    strokeWidth: 6,
                    backgroundColor: Colors.black26,
                    valueColor: const AlwaysStoppedAnimation(AppTheme.primary),
                  ),
                ),
                Text(
                  '${(progress * 100).toInt()}%',
                  style: const TextStyle(color: Colors.white),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// ================= COMPLETED CARD =================
class CompletedTaskCard extends StatelessWidget {
  final String title;
  final double progress;
  final bool highlighted;

  const CompletedTaskCard({
    super.key,
    required this.title,
    required this.progress,
    this.highlighted = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => TaskDetailsScreen(title: title)),
        );
      },
      child: Container(
        width: 220,
        margin: const EdgeInsets.only(right: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: highlighted ? AppTheme.primary : AppTheme.card,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                color: highlighted ? Colors.black : Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Spacer(),
            const Text('Team members'),
            const SizedBox(height: 8),
            Row(
              children: List.generate(
                4,
                (i) => const Padding(
                  padding: EdgeInsets.only(right: 4),
                  child: CircleAvatar(
                    radius: 12,
                    backgroundImage: AssetImage('assets/avatar.png'),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            LinearProgressIndicator(
              value: progress,
              minHeight: 6,
              backgroundColor: Colors.black26,
              valueColor: AlwaysStoppedAnimation(
                highlighted ? Colors.black : AppTheme.primary,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Completed ${(progress * 100).toInt()}%',
              style: TextStyle(
                color: highlighted ? Colors.black : Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
