import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:myapp/src/ui/dashboard/modules/student_management/student_admission.dart';
import 'package:myapp/src/ui/dashboard/modules/student_management/student_data.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';

class StudentDatabase extends StatefulWidget {
  const StudentDatabase({super.key});

  @override
  State<StudentDatabase> createState() => _StudentDatabaseState();
}

class _StudentDatabaseState extends State<StudentDatabase> {
  String _selectedClass = 'All';

  void _navigateAndDisplaySnackBar({Student? student, bool isEditMode = false}) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => StudentAdmissionForm(student: student, isEditMode: isEditMode),
      ),
    );

    if (result == true) {
      setState(() {}); // Refresh the list
      if (mounted) {
        ScaffoldMessenger.of(context)
          ..removeCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(student == null ? 'Student Saved Successfully!' : 'Student Updated Successfully!')));
      }
    }
  }

  void _deleteStudent(Student student) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Confirm Delete'),
          content: const Text('Are you sure you want to delete this student?'),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: const Text('Delete'),
              onPressed: () {
                setState(() {
                  studentList.remove(student);
                });
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context)
                  ..removeCurrentSnackBar()
                  ..showSnackBar(const SnackBar(content: Text('Student Deleted Successfully!')));
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> _downloadStudentData(Student student) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text('Student Details', style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold)),
              pw.SizedBox(height: 20),
              pw.Text('Name: ${student.fullName ?? ''}'),
              pw.Text('Admission Number: ${student.admissionNo ?? ''}'),
              pw.Text('Class: ${student.studentClass ?? ''}'),
              pw.Text('Section: ${student.section ?? ''}'),
              pw.Text('Gender: ${student.gender ?? ''}'),
              pw.Text('Contact: ${student.contactNo ?? ''}'),
            ],
          );
        },
      ),
    );

    await Printing.layoutPdf(onLayout: (PdfPageFormat format) async => pdf.save());
  }

  void _shareStudentData(Student student) {
    final studentData = '''
      Student Details:
      Name: ${student.fullName ?? ''}
      Admission Number: ${student.admissionNo ?? ''}
      Class: ${student.studentClass ?? ''}
      Section: ${student.section ?? ''}
      Gender: ${student.gender ?? ''}
      Contact: ${student.contactNo ?? ''}
    ''';
    Share.share(studentData);
  }

  @override
  Widget build(BuildContext context) {
    final filteredStudents = _selectedClass == 'All'
        ? studentList
        : studentList.where((s) => '${s.studentClass} ${s.section}' == _selectedClass).toList();

    final classes = ['All', ...studentList.map((s) => '${s.studentClass} ${s.section}').toSet().toList()..sort()];

    return Card(
      elevation: 4,
      margin: const EdgeInsets.all(16),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Student Database", style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            // Use a Wrap widget for responsive header controls
            Wrap(
              spacing: 16.0, // Horizontal space between children
              runSpacing: 8.0, // Vertical space between runs
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: () => _navigateAndDisplaySnackBar(),
                  icon: const Icon(Icons.add),
                  label: const Text("Add New Student"),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  ),
                ),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 250, minWidth: 180),
                  child: DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: 'Filter by Class',
                      border: OutlineInputBorder(),
                    ),
                    value: _selectedClass,
                    items: classes.map((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                    onChanged: (String? newValue) {
                      if (newValue != null) {
                        setState(() {
                          _selectedClass = newValue;
                        });
                      }
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // The Expanded and SingleChildScrollView make the table scrollable horizontally.
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  columns: const [
                    DataColumn(label: Text('S.L NO')),
                    DataColumn(label: Text('Name')),
                    DataColumn(label: Text('Father Name')),
                    DataColumn(label: Text('Admission Number')),
                    DataColumn(label: Text('Admission Date')),
                    DataColumn(label: Text('Class')),
                    DataColumn(label: Text('Section')),
                    DataColumn(label: Text('Gender')),
                    DataColumn(label: Text('Contact')),
                    DataColumn(label: Text('Actions')),
                  ],
                  rows: filteredStudents.asMap().entries.map((entry) {
                    final index = entry.key;
                    final student = entry.value;
                    return DataRow(cells: [
                      DataCell(Text('${index + 1}')),
                      DataCell(Text(student.fullName ?? '')),
                      DataCell(Text(student.fatherName ?? '')),
                      DataCell(Text(student.admissionNo ?? '')),
                      DataCell(Text(student.admissionDate != null ? DateFormat('yyyy-MM-dd').format(student.admissionDate!) : '')),
                      DataCell(Text(student.studentClass ?? '')),
                      DataCell(Text(student.section ?? '')),
                      DataCell(Text(student.gender ?? '')),
                      DataCell(Text(student.contactNo ?? '')),
                      DataCell(Row(children: [
                        IconButton(icon: const Icon(Icons.edit), onPressed: () => _navigateAndDisplaySnackBar(student: student, isEditMode: true)),
                        IconButton(icon: const Icon(Icons.delete), onPressed: () => _deleteStudent(student)),
                        IconButton(icon: const Icon(Icons.remove_red_eye), onPressed: () => _navigateAndDisplaySnackBar(student: student)),
                        IconButton(icon: const Icon(Icons.download), onPressed: () => _downloadStudentData(student)),
                        IconButton(icon: const Icon(Icons.share), onPressed: () => _shareStudentData(student)),
                      ])),
                    ]);
                  }).toList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
