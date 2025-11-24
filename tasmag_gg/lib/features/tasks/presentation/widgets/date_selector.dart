import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class DateSelector extends StatefulWidget {
  const DateSelector({super.key});

  @override
  State<DateSelector> createState() => _DateSelectorState();
}

class _DateSelectorState extends State<DateSelector> {
  int _selectedIndex = 2; // Default to "May 25"

  final List<Map<String, String>> _dates = [
    {'day': '23', 'weekday': 'Fri', 'month': 'May'},
    {'day': '24', 'weekday': 'Sat', 'month': 'May'},
    {'day': '25', 'weekday': 'Sun', 'month': 'May'},
    {'day': '26', 'weekday': 'Mon', 'month': 'May'},
    {'day': '27', 'weekday': 'Tue', 'month': 'May'},
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        itemCount: _dates.length,
        separatorBuilder: (context, index) => const SizedBox(width: 16),
        itemBuilder: (context, index) {
          final isSelected = index == _selectedIndex;
          final date = _dates[index];
          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedIndex = index;
              });
            },
            child: Container(
              width: 70,
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: isSelected ? AppTheme.primaryColor : Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  if (!isSelected)
                    BoxShadow(
                      color: Colors.grey.withValues(alpha: 0.05),
                      spreadRadius: 1,
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (isSelected)
                    Text(
                      date['month']!,
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    )
                  else
                    Text(
                      date['month']!,
                      style: TextStyle(color: Colors.grey[600], fontSize: 12),
                    ),
                  const SizedBox(height: 8),
                  Text(
                    date['day']!,
                    style: TextStyle(
                      color: isSelected ? Colors.white : AppTheme.titleColor,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    date['weekday']!,
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.grey[600],
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
