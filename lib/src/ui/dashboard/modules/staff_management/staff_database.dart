import 'package:flutter/material.dart';

class StaffDatabaseScreen extends StatelessWidget {
  const StaffDatabaseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Staff Database'),
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Staff Database',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Text(
              'Manage all staff details with add/edit/delete options.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
