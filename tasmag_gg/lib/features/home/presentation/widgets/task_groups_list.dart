import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class TaskGroupsList extends StatelessWidget {
  const TaskGroupsList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Row(
            children: [
              Text(
                'Task Groups',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  '4',
                  style: TextStyle(
                    color: AppTheme.primaryColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        const _TaskGroupTile(
          icon: Icons.work_outline,
          iconBgColor: AppTheme.cardLightPink,
          iconColor: Colors.pink,
          title: 'Office Project',
          tasksCount: 23,
          progress: 0.7,
          progressColor: AppTheme.progressPink,
        ),
        const _TaskGroupTile(
          icon: Icons.person_outline,
          iconBgColor: AppTheme.cardLightPurple,
          iconColor: AppTheme.primaryColor,
          title: 'Personal Project',
          tasksCount: 30,
          progress: 0.52,
          progressColor: AppTheme.primaryColor,
        ),
        const _TaskGroupTile(
          icon: Icons.book_outlined,
          iconBgColor: AppTheme.cardLightOrange,
          iconColor: Colors.orange,
          title: 'Daily Study',
          tasksCount: 30,
          progress: 0.87,
          progressColor: Colors.orange,
        ),
        // Add padding at bottom for FAB
        const SizedBox(height: 80),
      ],
    );
  }
}

class _TaskGroupTile extends StatelessWidget {
  final IconData icon;
  final Color iconBgColor;
  final Color iconColor;
  final String title;
  final int tasksCount;
  final double progress;
  final Color progressColor;

  const _TaskGroupTile({
    required this.icon,
    required this.iconBgColor,
    required this.iconColor,
    required this.title,
    required this.tasksCount,
    required this.progress,
    required this.progressColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16, left: 24, right: 24),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.05),
            spreadRadius: 2,
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: iconBgColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconColor),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.titleColor,
                  ),
                ),
                Text(
                  '$tasksCount Tasks',
                  style: TextStyle(fontSize: 14, color: Colors.grey[500]),
                ),
              ],
            ),
          ),
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 50,
                height: 50,
                child: CircularProgressIndicator(
                  value: progress,
                  backgroundColor: Colors.grey[100],
                  valueColor: AlwaysStoppedAnimation<Color>(progressColor),
                  strokeWidth: 4,
                ),
              ),
              Text(
                '${(progress * 100).toInt()}%',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
