import 'package:flutter/material.dart';
import 'package:myapp/src/ui/dashboard/modules/academic_management/assignments_homework.dart';
import 'package:myapp/src/ui/dashboard/modules/academic_management/exam_management.dart';
import 'package:myapp/src/ui/dashboard/modules/academic_management/reports_analytics.dart';
import 'package:myapp/src/ui/dashboard/modules/academic_management/subjects_curriculum.dart';
import 'package:myapp/src/ui/dashboard/modules/academic_management/timetable_schedules.dart';
import 'package:myapp/src/ui/dashboard/modules/admin_control/audit_logs.dart';
import 'package:myapp/src/ui/dashboard/modules/admin_control/backup_restore.dart';
import 'package:myapp/src/ui/dashboard/modules/admin_control/database_maintenance.dart';
import 'package:myapp/src/ui/dashboard/modules/admin_control/login_auth_settings.dart';
import 'package:myapp/src/ui/dashboard/modules/admin_control/notification_settings.dart';
import 'package:myapp/src/ui/dashboard/modules/admin_control/role_permission_control.dart';
import 'package:myapp/src/ui/dashboard/modules/admin_control/system_configuration.dart';
import 'package:myapp/src/ui/dashboard/modules/admin_control/theme_settings.dart';
import 'package:myapp/src/ui/dashboard/modules/admin_control/user_management.dart';
import 'package:myapp/src/ui/dashboard/modules/communication/chat_system.dart';
import 'package:myapp/src/ui/dashboard/modules/communication/email_sms.dart';
import 'package:myapp/src/ui/dashboard/modules/communication/emergency_alerts.dart';
import 'package:myapp/src/ui/dashboard/modules/communication/notice_board.dart';
import 'package:myapp/src/ui/dashboard/modules/communication/parent_teacher_discussion.dart';
import 'package:myapp/src/ui/dashboard/modules/dashboard_home.dart';
import 'package:myapp/src/ui/dashboard/modules/finance_management/expense_accounting.dart';
import 'package:myapp/src/ui/dashboard/modules/finance_management/fees_management.dart';
import 'package:myapp/src/ui/dashboard/modules/finance_management/financial_reports.dart';
import 'package:myapp/src/ui/dashboard/modules/finance_management/receipts_payments.dart';
import 'package:myapp/src/ui/dashboard/modules/finance_management/salary_payroll.dart';
import 'package:myapp/src/ui/dashboard/modules/resource_management/inventory_management/disposal_writeoff.dart';
import 'package:myapp/src/ui/dashboard/modules/resource_management/inventory_management/inventory_reports.dart';
import 'package:myapp/src/ui/dashboard/modules/resource_management/inventory_management/issue_to_department.dart';
import 'package:myapp/src/ui/dashboard/modules/resource_management/inventory_management/item_database.dart';
import 'package:myapp/src/ui/dashboard/modules/resource_management/inventory_management/purchase_stock.dart';
import 'package:myapp/src/ui/dashboard/modules/resource_management/library_management/book_database.dart';
import 'package:myapp/src/ui/dashboard/modules/resource_management/library_management/book_issue_return.dart';
import 'package:myapp/src/ui/dashboard/modules/resource_management/library_management/library_reports.dart';
import 'package:myapp/src/ui/dashboard/modules/resource_management/library_management/overdue_fines.dart';
import 'package:myapp/src/ui/dashboard/modules/staff_management/attendance_leave.dart';
import 'package:myapp/src/ui/dashboard/modules/staff_management/class_subject_assignments.dart';
import 'package:myapp/src/ui/dashboard/modules/staff_management/performance_reports.dart';
import 'package:myapp/src/ui/dashboard/modules/staff_management/payroll_salary.dart';
import 'package:myapp/src/ui/dashboard/modules/staff_management/role_permissions.dart';
import 'package:myapp/src/ui/dashboard/modules/staff_management/staff_database.dart';
import 'package:myapp/src/ui/dashboard/modules/student_management/student_admission.dart';
import 'package:myapp/src/ui/dashboard/modules/student_management/student_attendance.dart';
import 'package:myapp/src/ui/dashboard/modules/student_management/student_database.dart';
import 'package:myapp/src/ui/dashboard/modules/student_management/student_enquiry.dart';
import 'package:myapp/src/ui/dashboard/modules/student_management/student_marks.dart';
import 'package:myapp/src/ui/dashboard/modules/hostel_management/hostel_database.dart';
import 'package:myapp/src/ui/dashboard/modules/hostel_management/room_allocation.dart';
import 'package:myapp/src/ui/dashboard/modules/hostel_management/attendance_tracking.dart';
import 'package:myapp/src/ui/dashboard/modules/hostel_management/maintenance_complaints.dart';
import 'package:myapp/src/ui/dashboard/modules/hostel_management/hostel_fees_management.dart';
import 'package:myapp/src/ui/dashboard/modules/hostel_management/hostel_reports.dart';
import 'package:myapp/src/ui/dashboard/modules/transport_management/driver_staff_details.dart';
import 'package:myapp/src/ui/dashboard/modules/transport_management/gps_tracking_dashboard.dart';
import 'package:myapp/src/ui/dashboard/modules/transport_management/maintenance_fuel_logs.dart';
import 'package:myapp/src/ui/dashboard/modules/transport_management/route_stop_management.dart';
import 'package:myapp/src/ui/dashboard/modules/transport_management/student_allocation.dart';
import 'package:myapp/src/ui/dashboard/modules/transport_management/vehicle_database.dart';
import 'package:myapp/src/ui/dashboard/modules/iot_management/smart_attendance.dart';
import 'package:myapp/src/ui/dashboard/modules/iot_management/smart_bell_system.dart';
import 'package:myapp/src/ui/dashboard/modules/iot_management/energy_monitoring.dart';
import 'package:myapp/src/ui/dashboard/modules/iot_management/air_quality_temperature.dart';
import 'package:myapp/src/ui/dashboard/modules/iot_management/smart_lighting_fan_control.dart';
import 'package:myapp/src/ui/dashboard/modules/iot_management/security_cctv.dart';
import 'package:myapp/src/ui/dashboard/modules/iot_management/water_level_tracking.dart';
import 'package:myapp/src/ui/dashboard/modules/iot_management/device_maintenance_alerts.dart';
import 'package:myapp/src/ui/dashboard/modules/iot_management/iot_analytics_dashboard.dart';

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
  final ScrollController _scrollController = ScrollController();

  final Map<String, Widget> _screens = {
    'Dashboard': const DashboardHome(),
    'Student Database': const StudentDatabase(),
    'Student Enquiry': const StudentEnquiry(),
    'Student Admission': const StudentAdmission(),
    'Student Attendance': const StudentAttendance(),
    'Student Marks & Results': const StudentMarksScreen(),
    'Subjects & Curriculum': const SubjectsCurriculumScreen(),
    'Timetable & Schedules': const TimetableSchedulesScreen(),
    'Exam Management': const ExamManagementScreen(),
    'Assignments & Homework': const AssignmentsHomeworkScreen(),
    'Reports & Analytics': const ReportsAnalyticsScreen(),
    'Fees Management': const FeesManagementScreen(),
    'Receipts & Payments': const ReceiptsPaymentsScreen(),
    'Expense & Accounting': const ExpenseAccountingScreen(),
    'Salary & Payroll': const SalaryPayrollScreen(),
    'Financial Reports': const FinancialReportsScreen(),
    'Chat System': const ChatSystemScreen(),
    'Notice Board': const NoticeBoardScreen(),
    'Email & SMS': const EmailSmsScreen(),
    'Emergency Alerts': const EmergencyAlertsScreen(),
    'Parent-Teacher Discussion': const ParentTeacherDiscussionScreen(),
    'Staff Database': const StaffDatabaseScreen(),
    'Attendance & Leave': const AttendanceLeaveScreen(),
    'Payroll & Salary': const PayrollSalaryScreen(),
    'Role & Permissions': const RolePermissionsScreen(),
    'Performance Reports': const PerformanceReportsScreen(),
    'Class & Subject Assignments': const ClassSubjectAssignmentsScreen(),
    'Vehicle Database': const VehicleDatabase(),
    'Driver & Staff Details': const DriverStaffDetails(),
    'Route & Stop Management': const RouteStopManagement(),
    'Student Allocation': const StudentAllocation(),
    'Maintenance & Fuel Logs': const MaintenanceFuelLogs(),
    'GPS Tracking Dashboard': const GpsTrackingDashboard(),
    'Hostel Database': const HostelDatabase(),
    'Room Allocation': const RoomAllocation(),
    'Attendance Tracking': const AttendanceTracking(),
    'Maintenance & Complaints': const MaintenanceComplaints(),
    'Hostel Fees Management': const HostelFeesManagement(),
    'Hostel Reports': const HostelReports(),
    'Book Database': const BookDatabase(),
    'Book Issue/Return': const BookIssueReturn(),
    'Overdue & Fines': const OverdueFines(),
    'Library Reports': const LibraryReports(),
    'Item Database': const ItemDatabase(),
    'Purchase & Stock': const PurchaseStock(),
    'Issue to Department': const IssueToDepartment(),
    'Disposal/Write-off': const DisposalWriteoff(),
    'Inventory Reports': const InventoryReports(),
    'User Management': const UserManagement(),
    'Role & Permission Control': const RolePermissionControl(),
    'Login & Authentication Settings': const LoginAuthSettings(),
    'System Configuration': const SystemConfiguration(),
    'Backup & Restore': const BackupRestore(),
    'Audit Logs': const AuditLogs(),
    'Theme & Appearance Settings': const ThemeSettings(),
    'Notification Settings': const NotificationSettings(),
    'Database Maintenance': const DatabaseMaintenance(),
    'Smart Attendance (RFID / Face ID)': const SmartAttendance(),
    'Smart Bell System': const SmartBellSystem(),
    'Energy Monitoring': const EnergyMonitoring(),
    'Air Quality & Temperature': const AirQualityTemperature(),
    'Smart Lighting & Fan Control': const SmartLightingFanControl(),
    'Security & CCTV Monitoring': const SecurityCCTV(),
    'Water Level & Usage Tracking': const WaterLevelTracking(),
    'Device Maintenance & Alerts': const DeviceMaintenanceAlerts(),
    'IoT Analytics Dashboard': const IotAnalyticsDashboard(),
  };

  void _scrollToTop() {
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  void _scrollToBottom() {
    _scrollController.animateTo(
      _scrollController.position.maxScrollExtent,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 250,
      color: const Color(0xFF1E1E2C),
      child: Column(
        children: [
          Expanded(
            child: ScrollbarTheme(
              data: ScrollbarThemeData(
                thumbVisibility: WidgetStateProperty.all(true),
                trackVisibility: WidgetStateProperty.all(true),
                thickness: WidgetStateProperty.all(8),
                thumbColor: WidgetStateProperty.all(Colors.blue.withAlpha(180)),
                trackColor: WidgetStateProperty.all(Colors.black12),
                radius: const Radius.circular(4),
              ),
              child: Scrollbar(
                controller: _scrollController,
                interactive: true,
                child: ListView(
                  controller: _scrollController,
                  children: [
                    const SizedBox(height: 20),
                    const Text(
                      'School ERP',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    _buildSidebarItem(
                      Icons.dashboard,
                      'Dashboard',
                      'Dashboard',
                    ),
                    _buildExpandableSidebarItem(
                      icon: Icons.people,
                      title: 'Student Management',
                      subItems: {
                        'Student Database': Icons.person,
                        'Student Enquiry': Icons.question_answer,
                        'Student Admission': Icons.person_add,
                        'Student Attendance': Icons.check_circle,
                        'Student Marks & Results': Icons.assessment,
                      },
                    ),
                    _buildExpandableSidebarItem(
                      icon: Icons.book,
                      title: 'Academic Management',
                      subItems: {
                        'Subjects & Curriculum': Icons.subject,
                        'Timetable & Schedules': Icons.schedule,
                        'Exam Management': Icons.assignment,
                        'Assignments & Homework': Icons.home_work,
                        'Reports & Analytics': Icons.bar_chart,
                      },
                    ),
                    _buildExpandableSidebarItem(
                      icon: Icons.attach_money,
                      title: 'Finance Management',
                      subItems: {
                        'Fees Management': Icons.payment,
                        'Receipts & Payments': Icons.receipt,
                        'Expense & Accounting': Icons.account_balance_wallet,
                        'Salary & Payroll': Icons.monetization_on,
                        'Financial Reports': Icons.insert_drive_file,
                      },
                    ),
                    _buildExpandableSidebarItem(
                      icon: Icons.chat,
                      title: 'Communication',
                      subItems: {
                        'Chat System': Icons.chat_bubble,
                        'Notice Board': Icons.announcement,
                        'Email & SMS': Icons.email,
                        'Emergency Alerts': Icons.warning,
                        'Parent-Teacher Discussion': Icons.group,
                      },
                    ),
                    _buildExpandableSidebarItem(
                      icon: Icons.person_outline,
                      title: 'Staff Management',
                      subItems: {
                        'Staff Database': Icons.people_alt,
                        'Attendance & Leave': Icons.event_available,
                        'Payroll & Salary': Icons.local_atm,
                        'Role & Permissions': Icons.lock_open,
                        'Performance Reports': Icons.show_chart,
                        'Class & Subject Assignments': Icons.assignment_ind,
                      },
                    ),
                    _buildExpandableSidebarItem(
                      icon: Icons.directions_bus,
                      title: 'Transport Management',
                      subItems: {
                        'Vehicle Database': Icons.directions_car,
                        'Driver & Staff Details': Icons.person_pin,
                        'Route & Stop Management': Icons.map,
                        'Student Allocation': Icons.person_add_alt_1,
                        'Maintenance & Fuel Logs': Icons.build,
                        'GPS Tracking Dashboard': Icons.gps_fixed,
                      },
                    ),
                    _buildExpandableSidebarItem(
                      icon: Icons.hotel,
                      title: 'Hostel Management',
                      subItems: {
                        'Hostel Database': Icons.domain,
                        'Room Allocation': Icons.room,
                        'Attendance Tracking': Icons.check_box,
                        'Maintenance & Complaints': Icons.build_circle,
                        'Hostel Fees Management': Icons.attach_money,
                        'Hostel Reports': Icons.summarize,
                      },
                    ),
                    _buildExpandableSidebarItem(
                      icon: Icons.inventory,
                      title: 'Resource Management',
                      subItems: {
                        'Book Database': Icons.book_online,
                        'Book Issue/Return': Icons.dynamic_feed,
                        'Overdue & Fines': Icons.money_off,
                        'Library Reports': Icons.assessment,
                        'Item Database': Icons.inventory_2,
                        'Purchase & Stock': Icons.shopping_cart,
                        'Issue to Department': Icons.outbox,
                        'Disposal/Write-off': Icons.delete_sweep,
                        'Inventory Reports': Icons.summarize_outlined,
                      },
                    ),
                    _buildExpandableSidebarItem(
                      icon: Icons.admin_panel_settings,
                      title: 'Admin Control',
                      subItems: {
                        'User Management': Icons.group,
                        'Role & Permission Control': Icons.admin_panel_settings,
                        'Login & Authentication Settings': Icons.lock_person,
                        'System Configuration': Icons.settings_suggest,
                        'Backup & Restore': Icons.backup,
                        'Audit Logs': Icons.history,
                        'Theme & Appearance Settings': Icons.color_lens,
                        'Notification Settings': Icons.notifications_active,
                        'Database Maintenance': Icons.storage_rounded,
                      },
                    ),
                    _buildExpandableSidebarItem(
                      icon: Icons.memory,
                      title: 'IoT Management',
                      subItems: {
                        'Smart Attendance (RFID / Face ID)':
                            Icons.sensor_door_rounded,
                        'Smart Bell System': Icons.alarm_rounded,
                        'Energy Monitoring': Icons.bolt_rounded,
                        'Air Quality & Temperature': Icons.thermostat_rounded,
                        'Smart Lighting & Fan Control':
                            Icons.light_mode_rounded,
                        'Security & CCTV Monitoring': Icons.videocam_rounded,
                        'Water Level & Usage Tracking':
                            Icons.water_drop_rounded,
                        'Device Maintenance & Alerts':
                            Icons.warning_amber_rounded,
                        'IoT Analytics Dashboard': Icons.bar_chart_rounded,
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            color: const Color(0xFF1E1E2C),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(
                  onPressed: _scrollToTop,
                  icon: const Icon(Icons.arrow_upward, color: Colors.white70),
                  tooltip: 'Scroll to Top',
                ),
                IconButton(
                  onPressed: _scrollToBottom,
                  icon: const Icon(Icons.arrow_downward, color: Colors.white70),
                  tooltip: 'Scroll to Bottom',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSidebarItem(IconData icon, String title, String itemName) {
    bool isSelected =
        _selectedMainItem == itemName && _expandedItem != _selectedMainItem;
    return Material(
      color: isSelected ? const Color(0xFF3B3B54) : Colors.transparent,
      child: InkWell(
        onTap: () {
          setState(() {
            _selectedMainItem = itemName;
            _expandedItem = null;
            _selectedSubItem = null;
          });
          widget.onItemSelected(_screens[itemName]!);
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
                style: const TextStyle(color: Colors.white70, fontSize: 16),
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
    required Map<String, IconData> subItems,
  }) {
    final bool isExpanded = _expandedItem == title;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Material(
          color: _selectedMainItem == title
              ? const Color(0xFF2F2F44)
              : Colors.transparent,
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
              children: subItems.entries.map((entry) {
                final subItem = entry.key;
                final subIcon = entry.value;
                final bool isSelected = _selectedSubItem == subItem;
                return Material(
                  color: isSelected
                      ? const Color(0xFF3B3B54)
                      : Colors.transparent,
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        _selectedSubItem = subItem;
                        _selectedMainItem = title;
                      });
                      widget.onItemSelected(_screens[subItem]!);
                    },
                    hoverColor: const Color(0xFF454567),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(40, 12, 20, 12),
                      child: Row(
                        children: [
                          Icon(subIcon, size: 16, color: Colors.white54),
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
          crossFadeState: isExpanded
              ? CrossFadeState.showSecond
              : CrossFadeState.showFirst,
          duration: const Duration(milliseconds: 300),
        ),
      ],
    );
  }
}
