
import 'package:flutter/material.dart';

class StudentDatabase extends StatelessWidget {
  const StudentDatabase({super.key});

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
            Text("Student Database", style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 16),
            Row(
              children: [
                ElevatedButton.icon(onPressed: () {}, icon: const Icon(Icons.add), label: const Text("Add Student")),
                const Spacer(),
                SizedBox(
                  width: 200,
                  child: DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: 'Filter by Class',
                      border: OutlineInputBorder(),
                    ),
                    items: ['All', '10 A', '10 B', '11 A'].map((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                    onChanged: (String? newValue) {},
                    initialValue: 'All',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: DataTable(
                columns: const [
                  DataColumn(label: Text('Roll No')),
                  DataColumn(label: Text('Name')),
                  DataColumn(label: Text('Class')),
                  DataColumn(label: Text('Section')),
                  DataColumn(label: Text('Contact')),
                  DataColumn(label: Text('Actions')),
                ],
                rows: const [
                  DataRow(cells: [
                    DataCell(Text('101')),
                    DataCell(Text('John Doe')),
                    DataCell(Text('10')),
                    DataCell(Text('A')),
                    DataCell(Text('123-456-7890')),
                    DataCell(Row(children: [
                      IconButton(icon: Icon(Icons.edit), onPressed: null),
                      IconButton(icon: Icon(Icons.delete), onPressed: null),
                    ])),
                  ]),
                   DataRow(cells: [
                    DataCell(Text('102')),
                    DataCell(Text('Jane Smith')),
                    DataCell(Text('10')),
                    DataCell(Text('B')),
                    DataCell(Text('098-765-4321')),
                    DataCell(Row(children: [
                      IconButton(icon: Icon(Icons.edit), onPressed: null),
                      IconButton(icon: Icon(Icons.delete), onPressed: null),
                    ])),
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
