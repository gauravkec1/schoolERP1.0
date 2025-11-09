import 'package:flutter/material.dart';

class TimetableSchedulesScreen extends StatelessWidget {
  const TimetableSchedulesScreen({super.key});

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
              "Timetable & Schedules",
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.edit),
                  label: const Text("Edit Timetable"),
                ),
              ],
            ),
            const SizedBox(height: 16),
            DataTable(
              columns: const [
                DataColumn(label: Text('Period')),
                DataColumn(label: Text('Subject')),
                DataColumn(label: Text('Teacher')),
                DataColumn(label: Text('Time')),
              ],
              rows: const [
                DataRow(
                  cells: [
                    DataCell(Text('1')),
                    DataCell(Text('Mathematics')),
                    DataCell(Text('Mr. Smith')),
                    DataCell(Text('9:00 - 10:00')),
                  ],
                ),
                DataRow(
                  cells: [
                    DataCell(Text('2')),
                    DataCell(Text('Science')),
                    DataCell(Text('Ms. Jones')),
                    DataCell(Text('10:00 - 11:00')),
                  ],
                ),
                DataRow(
                  cells: [
                    DataCell(Text('3')),
                    DataCell(Text('History')),
                    DataCell(Text('Mr. Davis')),
                    DataCell(Text('11:00 - 12:00')),
                  ],
                ),
                DataRow(
                  cells: [
                    DataCell(Text('4')),
                    DataCell(Text('English')),
                    DataCell(Text('Ms. White')),
                    DataCell(Text('12:00 - 1:00')),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
