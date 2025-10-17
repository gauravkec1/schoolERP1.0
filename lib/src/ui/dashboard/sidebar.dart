
import 'package:flutter/material.dart';
import 'package:myapp/src/ui/dashboard/modules/academic_management/assignments_homework.dart';
import 'package:myapp/src/ui/dashboard/modules/academic_management/exam_management.dart';
import 'package:myapp/src/ui/dashboard/modules/academic_management/reports_analytics.dart';
import 'package:myapp/src/ui/dashboard/modules/academic_management/subjects_curriculum.dart';
import 'package:myapp/src/ui/dashboard/modules/academic_management/timetable_schedules.dart';
import 'package:myapp/src/ui/dashboard/modules/dashboard_home.dart';
import 'package:myapp/src/ui/dashboard/modules/student_management/student_admission.dart';
import 'package:myapp/src/ui/dashboard/modules/student_management/student_attendance.dart';
import 'package:myapp/src/ui/dashboard/modules/student_management/student_database.dart';
import 'package:myapp/src/ui/dashboard/modules/student_management/student_enquiry.dart';
import 'package:myapp/src/ui/dashboard/modules/student_management/student_marks.dart';
import 'package:myapp/src/ui/dashboard/modules/communication.dart';
import 'package:myapp/src/ui/dashboard/modules/finance/fees.dart';
import 'package:myapp/src/ui/dashboard/modules/finance/receipts.dart';
import 'package:myapp/src/ui/dashboard/modules/finance/expenses.dart';
import 'package:myapp/src/ui/dashboard/modules/finance/analytics.dart';
import 'package:myapp/src/ui/dashboard/modules/hostel.dart';
import 'package:myapp/src/ui/dashboard/modules/staff.dart';

class Sidebar extends StatefulWidget {
  final Function(Widget) onItemSelected;

  const Sidebar({super.key, required this.onItemSelected});

  @override
  SidebarState createState() => SidebarState();
}

class SidebarState extends State<Sidebar> {
  String? _expandedItem;
  String? _selectedSubItem;
  String _selectedMainItem = 'Dashboard';

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 250,
      color: const Color(0xFF1E1E2C),
      child: Column(
        children: [
          const SizedBox(height: 20),
          const Text(
            'School ERP',
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          _buildSidebarItem(Icons.dashboard, 'Dashboard', 'Dashboard'),
          _buildExpandableSidebarItem(
            icon: Icons.people,
            title: 'Student Management',
            subItems: [
              'Student Database',
              'Student Enquiry',
              'Student Admission',
              'Student Attendance',
              'Student Marks & Results',
            ],
          ),
          _buildExpandableSidebarItem(
            icon: Icons.book,
            title: 'Academic Management',
            subItems: [
              'Subjects & Curriculum',
              'Timetable & Schedules',
              'Exam Management',
              'Assignments & Homework',
              'Reports & Analytics',
            ],
          ),
          _buildExpandableSidebarItem(
            icon: Icons.attach_money,
            title: 'Finance',
            subItems: [
              'Fees',
              'Receipts',
              'Expenses',
              'Analytics',
            ],
          ),
          _buildSidebarItem(Icons.chat, 'Communication', 'Communication'),
          _buildSidebarItem(Icons.person_pin_rounded, 'Staff', 'Staff'),
          _buildSidebarItem(Icons.hotel, 'Hostel', 'Hostel'),
        ],
      ),
    );
  }

  Widget _buildSidebarItem(IconData icon, String title, String itemName) {
    bool isSelected = _selectedMainItem == itemName && _expandedItem != _selectedMainItem;
    return Material(
      color: isSelected ? const Color(0xFF3B3B54) : Colors.transparent,
      child: InkWell(
        onTap: () {
          setState(() {
            _selectedMainItem = itemName;
            _expandedItem = null;
            _selectedSubItem = null;
          });
          widget.onItemSelected(_getWidgetForScreen(itemName));
        },
        hoverColor: const Color(0xFF454567),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          child: Row(
            children: [
              Icon(icon, color: Colors.white70),
              const SizedBox(width: 10),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildExpandableSidebarItem({
    required IconData icon,
    required String title,
    required List<String> subItems,
  }) {
    final bool isExpanded = _expandedItem == title;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Material(
          color: _selectedMainItem == title ? const Color(0xFF2F2F44) : Colors.transparent,
          child: InkWell(
            onTap: () {
              setState(() {
                if (isExpanded) {
                  _expandedItem = null;
                } else {
                  _expandedItem = title;
                  _selectedMainItem = title;
                }
              });
            },
            hoverColor: const Color(0xFF454567),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              child: Row(
                children: [
                  Icon(icon, color: Colors.white70),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  Icon(
                    isExpanded ? Icons.arrow_drop_down : Icons.arrow_right,
                    color: Colors.white70,
                  ),
                ],
              ),
            ),
          ),
        ),
        AnimatedCrossFade(
          firstChild: Container(),
          secondChild: Container(
            color: const Color(0xFF2F2F44),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: subItems.map((subItem) {
                final bool isSelected = _selectedSubItem == subItem;
                return Material(
                  color: isSelected ? const Color(0xFF3B3B54) : Colors.transparent,
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        _selectedSubItem = subItem;
                        _selectedMainItem = title;
                      });
                      widget.onItemSelected(_getWidgetForScreen(subItem));
                    },
                    hoverColor: const Color(0xFF454567),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(40, 12, 20, 12),
                      child: Row(
                        children: [
                          const Icon(Icons.circle, size: 8, color: Colors.white54),
                          const SizedBox(width: 15),
                          Expanded(
                            child: Text(
                              subItem,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          crossFadeState: isExpanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
          duration: const Duration(milliseconds: 300),
        )
      ],
    );
  }

  Widget _getWidgetForScreen(String screenName) {
    switch (screenName) {
      case 'Dashboard':
        return const DashboardHome();
      case 'Student Database':
        return const StudentDatabase();
      case 'Student Enquiry':
        return const StudentEnquiry();
      case 'Student Admission':
        return const StudentAdmission();
      case 'Student Attendance':
        return const StudentAttendance();
      case 'Student Marks & Results':
        return const StudentMarksScreen();
      case 'Subjects & Curriculum':
        return const SubjectsCurriculumScreen();
      case 'Timetable & Schedules':
        return const TimetableSchedulesScreen();
      case 'Exam Management':
        return const ExamManagementScreen();
      case 'Assignments & Homework':
        return const AssignmentsHomeworkScreen();
      case 'Reports & Analytics':
        return const ReportsAnalyticsScreen();
      case 'Fees':
        return const FeesScreen();
      case 'Receipts':
        return const ReceiptsScreen();
      case 'Expenses':
        return const ExpensesScreen();
      case 'Analytics':
        return const FinanceAnalyticsScreen();
      case 'Communication':
        return const Communication();
      case 'Hostel':
        return const Hostel();
      case 'Staff':
        return const Staff();
      default:
        return const DashboardHome();
    }
  }
}
