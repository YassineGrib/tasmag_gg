import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class CustomBottomNavigationBar extends StatelessWidget {
  final VoidCallback? onHomeTap;
  final VoidCallback? onCalendarTap;
  final VoidCallback? onDocumentTap;
  final VoidCallback? onProfileTap;

  const CustomBottomNavigationBar({
    super.key,
    this.onHomeTap,
    this.onCalendarTap,
    this.onDocumentTap,
    this.onProfileTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
            spreadRadius: 1,
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: BottomAppBar(
        elevation: 0,
        color: Colors.white,
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,
        padding: EdgeInsets.zero, // Remove default padding
        height: 60, // Reduced height (standard is often 80 or auto)
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              icon: const Icon(Icons.home_filled, color: AppTheme.primaryColor),
              onPressed: onHomeTap,
            ),
            IconButton(
              icon: const Icon(
                Icons.calendar_today_outlined,
                color: Colors.grey,
              ),
              onPressed: onCalendarTap,
            ),
            const SizedBox(width: 48), // Space for FAB
            IconButton(
              icon: const Icon(Icons.description_outlined, color: Colors.grey),
              onPressed: onDocumentTap,
            ),
            IconButton(
              icon: const Icon(Icons.person_outline, color: Colors.grey),
              onPressed: onProfileTap,
            ),
          ],
        ),
      ),
    );
  }
}
