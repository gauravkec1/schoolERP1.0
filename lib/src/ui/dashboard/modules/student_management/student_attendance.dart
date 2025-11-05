import 'package:flutter/material.dart';

class StudentAttendance extends StatelessWidget {
  const StudentAttendance({super.key});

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
              "Student Attendance",
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                SizedBox(
                  width: 200,
                  child: DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: 'Select Class',
                      border: OutlineInputBorder(),
                    ),
                    items: ['10 A', '10 B', '11 A'].map((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                    onChanged: (String? newValue) {},
                    initialValue: '10 A',
                  ),
                ),
                const SizedBox(width: 16),
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.calendar_today),
                  label: const Text("Select Date"),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: DataTable(
                columns: const [
                  DataColumn(label: Text('Student Name')),
                  DataColumn(label: Text('Attendance')),
                ],
                rows: const [
                  DataRow(
                    cells: [
                      DataCell(Text('John Doe')),
                      DataCell(Text('Present')),
                    ],
                  ),
                  DataRow(
                    cells: [
                      DataCell(Text('Jane Smith')),
                      DataCell(Text('Absent')),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const Text("Summary: 1 / 2 Present"),
          ],
        ),
      ),
    );
  }
}
