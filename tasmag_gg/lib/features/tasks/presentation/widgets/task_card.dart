import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

enum TaskStatus { todo, inProgress, done }

class TaskCard extends StatelessWidget {
  final String project;
  final String title;
  final String time;
  final TaskStatus status;
  final IconData icon;
  final Color iconBgColor;
  final Color iconColor;

  final VoidCallback? onTap;

  const TaskCard({
    super.key,
    required this.project,
    required this.title,
    required this.time,
    required this.status,
    required this.icon,
    required this.iconBgColor,
    required this.iconColor,
    this.onTap,
  });

  Color get _statusColor {
    switch (status) {
      case TaskStatus.done:
        return AppTheme.primaryColor;
      case TaskStatus.inProgress:
        return AppTheme.progressOrange;
      case TaskStatus.todo:
        return AppTheme.progressBlue;
    }
  }

  Color get _statusBgColor {
    switch (status) {
      case TaskStatus.done:
        return AppTheme.cardLightPurple;
      case TaskStatus.inProgress:
        return AppTheme.cardLightOrange;
      case TaskStatus.todo:
        return AppTheme.cardLightBlue;
    }
  }

  String get _statusText {
    switch (status) {
      case TaskStatus.done:
        return 'Done';
      case TaskStatus.inProgress:
        return 'In Progress';
      case TaskStatus.todo:
        return 'To-do';
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16, left: 24, right: 24),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: 0.05),
              spreadRadius: 2,
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  project,
                  style: TextStyle(color: Colors.grey[500], fontSize: 12),
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: iconBgColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, size: 16, color: iconColor),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppTheme.titleColor,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.access_time_filled,
                      size: 16,
                      color: AppTheme.primaryColor.withValues(alpha: 0.5),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      time,
                      style: TextStyle(
                        color: AppTheme.primaryColor.withValues(alpha: 0.5),
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: _statusBgColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    _statusText,
                    style: TextStyle(
                      color: _statusColor,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
