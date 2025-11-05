import 'package:flutter/material.dart';

class AssignmentsHomeworkScreen extends StatelessWidget {
  const AssignmentsHomeworkScreen({super.key});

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
              "Assignments & Homework",
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.add),
                  label: const Text("Add Assignment"),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ListView(
              shrinkWrap: true,
              children: [
                _buildAssignmentItem(
                  context,
                  'Mathematics',
                  'Chapter 5 exercises',
                  '2024-10-20',
                  'Mr. Smith',
                ),
                _buildAssignmentItem(
                  context,
                  'Science',
                  'Lab Report 3',
                  '2024-10-22',
                  'Ms. Jones',
                ),
                _buildAssignmentItem(
                  context,
                  'History',
                  'Essay on World War II',
                  '2024-10-25',
                  'Mr. Davis',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAssignmentItem(
    BuildContext context,
    String subject,
    String title,
    String dueDate,
    String assignedBy,
  ) {
    return ListTile(
      leading: const Icon(Icons.assignment),
      title: Text(title),
      subtitle: Text(
        "Subject: $subject | Due: $dueDate | Assigned by: $assignedBy",
      ),
      trailing: IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
    );
  }
}
