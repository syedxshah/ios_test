import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:sms/apps/theme/%20app_colors.dart';

import 'package:sms/core/widgets/Clisttile.dart';
import 'package:sms/features/auth/presentation/login/login_screen.dart';

// ignore: must_be_immutable
class StudentDashboard extends StatelessWidget {
  // 1. FIXED: Corrected constructor name and added const
  const StudentDashboard({super.key});

  final String c = "student";

  // 2. FIXED: Turned variables to final for StatelessWidget safety
  final String name = "Student_name";
  final String rollNo = "StudentRollNo.";

  // 3. FIXED: Converted all list icons to camelCase
  final List<Map<String, dynamic>> gridItems = const [
    {'name': 'Courses', 'icon': LucideIcons.graduation_cap, 'role': 'school'},
    {'name': 'Live Class', 'icon': LucideIcons.video, 'role': 'school'},
    {'name': 'Books', 'icon': LucideIcons.book_open, 'role': 'other'},
    {'name': 'Exams', 'icon': LucideIcons.file_text, 'role': 'other'},
    {'name': 'Results', 'icon': LucideIcons.award, 'role': 'other'},
    {
      'name': 'Attendance',
      'icon': LucideIcons.calendar_check,
      'role': 'student',
    },
    {'name': 'Fees', 'icon': LucideIcons.credit_card, 'role': 'student'},
    {'name': 'Profile', 'icon': LucideIcons.user, 'role': 'student'},
    {'name': 'Settings', 'icon': LucideIcons.settings, 'role': 'other'},
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Student Portal'),
          backgroundColor: AppColors.backgroundLight,
          foregroundColor: AppColors.primary,
          centerTitle: true,
          titleTextStyle: TextStyle(
            color: AppColors.roleAccent(c),
            fontSize: 24,
            fontWeight: FontWeight.w900,
          ),
        ),

        drawer: Drawer(
          elevation: 5,
          child: ListView(
            children: [
              InkWell(
                onTap: () {},
                child: Padding(
                  // 4. FIXED: Changed EdgeInsetsGeometry to EdgeInsets
                  padding: const EdgeInsets.only(top: 40, bottom: 20),
                  child: Column(
                    spacing: 15,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // 5. FIXED: Changed icon name to camelCase
                      const CircleAvatar(child: Icon(LucideIcons.user_round)),
                      Text(
                        name,
                        style: TextStyle(color: AppColors.roleAccent(c)),
                      ),
                      Text(
                        rollNo,
                        style: TextStyle(color: AppColors.roleAccent(c)),
                      ),
                    ],
                  ),
                ),
              ),
              const Divider(),
              // 6. FIXED: Ensured all Drawer icons use proper camelCase names
              CListTile("Home", LucideIcons.house, role: c),
              CListTile("Course", LucideIcons.book, role: c),
              CListTile("Fee Schedule", LucideIcons.receipt, role: c),
              CListTile("Summer Vacation", LucideIcons.tree_palm, role: c),
              CListTile("Result", LucideIcons.award, role: c),
              CListTile("TimeTable", LucideIcons.timer, role: c),
              CListTile("History", LucideIcons.undo, role: c),
              CListTile("Leave", LucideIcons.door_open, role: c),
              CListTile("DateSheet", LucideIcons.calendar_days, role: c),
              const Divider(),
              CListTile(
                "LogOut",
                LucideIcons.log_out,
                role: "error",
                fn: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => LoginScreen()),
                  );
                },
              ),
            ],
          ),
        ),
        // 7. FIXED: Removed 'const' from Center widget structure
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(
              12.0,
            ), // Adds safety padding around the grid edge
            child: GridView.count(
              crossAxisCount: 3,
              crossAxisSpacing: 12.0,
              mainAxisSpacing: 12.0,
              shrinkWrap: true,
              childAspectRatio: 1.1,
              physics: const NeverScrollableScrollPhysics(),
              children: gridItems.map((item) {
                final Color themeColor = AppColors.roleAccent(item['role']);

                return InkWell(
                  onTap: () => print('${item['name']} tapped!'),
                  borderRadius: BorderRadius.circular(12.0),
                  child: Container(
                    padding: const EdgeInsets.all(8.0),
                    decoration: BoxDecoration(
                      color: themeColor.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(12.0),
                      border: Border.all(
                        color: themeColor.withOpacity(0.3),
                        width: 1,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          item['icon'] as IconData,
                          color: themeColor,
                          size: 28,
                        ),
                        const SizedBox(height: 8.0),
                        Flexible(
                          child: Text(
                            item['name'] as String,
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: themeColor,
                              fontSize: 12.0,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ),
    );
  }
}
