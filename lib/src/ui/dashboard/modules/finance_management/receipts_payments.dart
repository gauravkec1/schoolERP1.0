import 'package:flutter/material.dart';

class ReceiptsPaymentsScreen extends StatelessWidget {
  const ReceiptsPaymentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Receipts & Payments'),
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Receipts & Payments',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Text(
              'Generate and print receipts or payment slips.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
