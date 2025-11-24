import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/providers/task_provider.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../home/presentation/widgets/custom_bottom_navigation_bar.dart';
import '../../../projects/presentation/pages/add_project_page.dart';
import '../../../documents/presentation/pages/documents_page.dart';
import '../../../profile/presentation/pages/profile_page.dart';
import '../../../home/presentation/pages/home_page.dart';
import '../widgets/date_selector.dart';
import '../widgets/filter_tabs.dart';
import '../widgets/task_card.dart';

class TodaysTasksPage extends StatefulWidget {
  const TodaysTasksPage({super.key});

  @override
  State<TodaysTasksPage> createState() => _TodaysTasksPageState();
}

class _TodaysTasksPageState extends State<TodaysTasksPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<TaskProvider>(context, listen: false).fetchTasks();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Today's Task",
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Wednesday, 11 May', // Dynamic date can be added later
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.add, color: AppTheme.primaryColor, size: 20),
                        SizedBox(width: 4),
                        Text(
                          'New Task',
                          style: TextStyle(
                            color: AppTheme.primaryColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // Date Selector
            const DateSelector(),
            const SizedBox(height: 24),
            // Filter Tabs
            const FilterTabs(),
            const SizedBox(height: 24),
            // Task List
            Expanded(
              child: Consumer<TaskProvider>(
                builder: (context, taskProvider, child) {
                  final tasks = taskProvider.tasks;
                  if (tasks.isEmpty) {
                    return Center(
                      child: Text(
                        'No tasks for today',
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    );
                  }
                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    itemCount: tasks.length,
                    itemBuilder: (context, index) {
                      final task = tasks[index];
                      return TaskCard(
                        title: task['title'],
                        time: task['date'],
                        project: 'Work', // Placeholder
                        status: (task['is_completed'] == 1)
                            ? TaskStatus.done
                            : TaskStatus.todo,
                        icon: Icons.work_outline, // Placeholder
                        iconBgColor: AppTheme.cardLightBlue, // Placeholder
                        iconColor: AppTheme.primaryColor, // Placeholder
                        onTap: () {
                          taskProvider.toggleTaskCompletion(
                            task['id'],
                            !(task['is_completed'] == 1),
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddProjectPage()),
          );
        },
        backgroundColor: Colors.black,
        elevation: 4,
        shape: const CircleBorder(),
        child: const Icon(Icons.add, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: CustomBottomNavigationBar(
        onHomeTap: () {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => const HomePage()),
            (route) => false,
          );
        },
        onDocumentTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const DocumentsPage()),
          );
        },
        onProfileTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ProfilePage()),
          );
        },
      ),
    );
  }
}
