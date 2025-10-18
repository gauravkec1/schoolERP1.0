import 'package:flutter/material.dart';

class AttendanceLeaveScreen extends StatelessWidget {
  const AttendanceLeaveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Attendance & Leave'),
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Attendance & Leave',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Text(
              'Record and track daily attendance and leave requests.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
