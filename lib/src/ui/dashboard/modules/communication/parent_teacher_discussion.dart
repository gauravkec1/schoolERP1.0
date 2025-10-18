import 'package:flutter/material.dart';

class ParentTeacherDiscussionScreen extends StatelessWidget {
  const ParentTeacherDiscussionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Parent-Teacher Discussion'),
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Parent-Teacher Discussion',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Text(
              'Enable structured communication threads between parents and teachers.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
