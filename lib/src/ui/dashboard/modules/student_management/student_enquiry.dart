
import 'package:flutter/material.dart';

class StudentEnquiry extends StatelessWidget {
  const StudentEnquiry({super.key});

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
            Text("Student Enquiry", style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.add),
              label: const Text("Add New Enquiry"),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: DataTable(
                columns: const [
                  DataColumn(label: Text('Name')),
                  DataColumn(label: Text('Contact')),
                  DataColumn(label: Text('Grade')),
                  DataColumn(label: Text('Enquiry Date')),
                  DataColumn(label: Text('Status')),
                ],
                rows: const [
                  DataRow(cells: [
                    DataCell(Text('Alex Ray')),
                    DataCell(Text('111-222-3333')),
                    DataCell(Text('5')),
                    DataCell(Text('2024-07-28')),
                    DataCell(Text('Pending')),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('Beth Ray')),
                    DataCell(Text('444-555-6666')),
                    DataCell(Text('8')),
                    DataCell(Text('2024-07-27')),
                    DataCell(Text('Converted')),
                  ]),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

