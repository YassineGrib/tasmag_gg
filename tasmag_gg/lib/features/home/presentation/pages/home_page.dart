import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/providers/project_provider.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../projects/presentation/pages/add_project_page.dart';
import '../../../tasks/presentation/pages/todays_tasks_page.dart';
import '../../../documents/presentation/pages/documents_page.dart';
import '../../../profile/presentation/pages/profile_page.dart';
import '../widgets/custom_bottom_navigation_bar.dart';
import '../widgets/home_header.dart';
import '../widgets/in_progress_section.dart';
import '../widgets/productivity_banner.dart';
import '../widgets/task_groups_list.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    // Fetch projects when the page loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ProjectProvider>(context, listen: false).fetchProjects();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          child: Column(
            children: const [
              HomeHeader(),
              SizedBox(height: 16),
              ProductivityBanner(),
              SizedBox(height: 32),
              InProgressSection(), // This widget will need to be updated to consume the provider
              SizedBox(height: 32),
              TaskGroupsList(),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddProjectPage()),
          );
        },
        backgroundColor: AppTheme.primaryColor,
        elevation: 4,
        shape: const CircleBorder(),
        child: const Icon(Icons.add, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: CustomBottomNavigationBar(
        onCalendarTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const TodaysTasksPage()),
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
