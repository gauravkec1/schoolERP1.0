
import 'package:flutter/material.dart';

class FinanceManagementScreen extends StatelessWidget {
  final String selectedSubModule;

  const FinanceManagementScreen({super.key, required this.selectedSubModule});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text('Finance Management: \$selectedSubModule'),
    );
  }
}
