import 'package:flutter/material.dart';

class EmailSmsScreen extends StatelessWidget {
  const EmailSmsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Email & SMS'),
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Email & SMS',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Text(
              'Send and manage bulk emails or text messages for communication.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
