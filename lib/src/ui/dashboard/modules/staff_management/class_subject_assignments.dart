import 'package:flutter/material.dart';

class ClassSubjectAssignmentsScreen extends StatelessWidget {
  const ClassSubjectAssignmentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Class & Subject Assignments'),
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Class & Subject Assignments',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Text(
              'Assign subjects and classes to teaching staff.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
