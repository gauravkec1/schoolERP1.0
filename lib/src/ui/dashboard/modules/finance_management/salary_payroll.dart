import 'package:flutter/material.dart';

class SalaryPayrollScreen extends StatelessWidget {
  const SalaryPayrollScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Salary & Payroll'),
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Salary & Payroll',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Text(
              'Manage staff payroll, deductions, and salary slips.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
