import 'package:flutter/material.dart';

class StaffManagementScreen extends StatelessWidget {
  final String selectedSubModule;

  const StaffManagementScreen({super.key, required this.selectedSubModule});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text('Staff Management: \$selectedSubModule'),
    );
  }
}
