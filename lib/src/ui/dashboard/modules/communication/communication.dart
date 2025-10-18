import 'package:flutter/material.dart';

class CommunicationScreen extends StatelessWidget {
  final String selectedSubModule;

  const CommunicationScreen({super.key, required this.selectedSubModule});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text('Communication: \$selectedSubModule'),
    );
  }
}
