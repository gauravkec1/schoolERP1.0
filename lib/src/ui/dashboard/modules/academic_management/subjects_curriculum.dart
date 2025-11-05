import 'package:flutter/material.dart';

class SubjectsCurriculumScreen extends StatelessWidget {
  const SubjectsCurriculumScreen({super.key});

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
              "Subjects & Curriculum",
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.add),
                  label: const Text("Add Subject"),
                ),
              ],
            ),
            const SizedBox(height: 16),
            DataTable(
              columns: const [
                DataColumn(label: Text('Subject Name')),
                DataColumn(label: Text('Code')),
                DataColumn(label: Text('Class')),
                DataColumn(label: Text('Teacher Assigned')),
                DataColumn(label: Text('Actions')),
              ],
              rows: [
                _buildSubjectRow(
                  context,
                  'Mathematics',
                  'MATH101',
                  '10th Grade',
                  'Mr. Smith',
                ),
                _buildSubjectRow(
                  context,
                  'Science',
                  'SCI101',
                  '10th Grade',
                  'Ms. Jones',
                ),
                _buildSubjectRow(
                  context,
                  'History',
                  'HIST101',
                  '10th Grade',
                  'Mr. Davis',
                ),
                _buildSubjectRow(
                  context,
                  'English',
                  'ENG101',
                  '10th Grade',
                  'Ms. White',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  DataRow _buildSubjectRow(
    BuildContext context,
    String name,
    String code,
    String className,
    String teacher,
  ) {
    return DataRow(
      cells: [
        DataCell(Text(name)),
        DataCell(Text(code)),
        DataCell(Text(className)),
        DataCell(Text(teacher)),
        DataCell(
          Row(
            children: [
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.edit),
                tooltip: "Edit",
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.delete),
                tooltip: "Delete",
                color: Colors.red,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
