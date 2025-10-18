import 'package:flutter/material.dart';

class ChatSystemScreen extends StatelessWidget {
  const ChatSystemScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chat System'),
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Chat System',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Text(
              'Facilitate real-time messaging between teachers, students, and parents.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
