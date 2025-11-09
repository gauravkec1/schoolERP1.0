import 'package:flutter/material.dart';

class ExamManagementScreen extends StatelessWidget {
  const ExamManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Exam Management",
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.add),
                  label: const Text("Add New Exam"),
                ),
              ],
            ),
            const SizedBox(height: 16),
            DataTable(
              columns: const [
                DataColumn(label: Text('Exam Name')),
                DataColumn(label: Text('Class')),
                DataColumn(label: Text('Date')),
                DataColumn(label: Text('Status')),
              ],
              rows: [
                _buildExamRow(
                  context,
                  'Mid-Term Exam',
                  '10th Grade',
                  '2024-10-15',
                  'Upcoming',
                  Colors.blue,
                ),
                _buildExamRow(
                  context,
                  'Final Exam',
                  '10th Grade',
                  '2024-12-20',
                  'Upcoming',
                  Colors.blue,
                ),
                _buildExamRow(
                  context,
                  'Unit Test 1',
                  '10th Grade',
                  '2024-09-01',
                  'Completed',
                  Colors.green,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  DataRow _buildExamRow(
    BuildContext context,
    String name,
    String className,
    String date,
    String status,
    Color statusColor,
  ) {
    return DataRow(
      cells: [
        DataCell(Text(name)),
        DataCell(Text(className)),
        DataCell(Text(date)),
        DataCell(
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            color: statusColor,
            child: Text(status, style: const TextStyle(color: Colors.white)),
          ),
        ),
      ],
    );
  }
}
