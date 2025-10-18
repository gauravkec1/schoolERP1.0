import 'package:flutter/material.dart';

class PayrollSalaryScreen extends StatelessWidget {
  const PayrollSalaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Payroll & Salary'),
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Payroll & Salary',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Text(
              'Handle monthly salary generation and deductions.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
