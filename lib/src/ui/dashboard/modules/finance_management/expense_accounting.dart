import 'package:flutter/material.dart';

class ExpenseAccountingScreen extends StatelessWidget {
  const ExpenseAccountingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Expense & Accounting'),
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Expense & Accounting',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Text(
              'Monitor daily expenses and maintain accounts.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
