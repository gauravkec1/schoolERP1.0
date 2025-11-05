
import 'package:flutter/material.dart';

class StudentDatabase extends StatefulWidget {
  const StudentDatabase({super.key});

  @override
  State<StudentDatabase> createState() => _StudentDatabaseState();
}

class _Student {
  _Student(
      this.admissionNo,
      this.studentName,
      this.rollNo,
      this.classSection,
      this.gender,
      this.dob,
      this.contactNumber,
      this.parentName,
      this.address,
      this.status);
  final String admissionNo;
  final String studentName;
  final String rollNo;
  final String classSection;
  final String gender;
  final String dob;
  final String contactNumber;
  final String parentName;
  final String address;
  final String status;
}

class _StudentDataSource extends DataTableSource {
  final List<_Student> _students;
  _StudentDataSource(this._students);

  @override
  DataRow? getRow(int index) {
    if (index >= _students.length) {
      return null;
    }
    final student = _students[index];
    return DataRow.byIndex(
      index: index,
      cells: [
        DataCell(Text(student.admissionNo)),
        DataCell(Text(student.studentName)),
        DataCell(Text(student.rollNo)),
        DataCell(Text(student.classSection)),
        DataCell(Text(student.gender)),
        DataCell(Text(student.dob)),
        DataCell(Text(student.contactNumber)),
        DataCell(Text(student.parentName)),
        DataCell(Text(student.address)),
        DataCell(
          Chip(
            label: Text(student.status),
            backgroundColor:
                student.status == 'Active' ? Colors.green.shade100 : Colors.red.shade100,
            labelStyle: TextStyle(
                color: student.status == 'Active'
                    ? Colors.green.shade800
                    : Colors.red.shade800),
          ),
        ),
        DataCell(
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.visibility),
                onPressed: () {},
                tooltip: 'View',
              ),
              IconButton(
                icon: const Icon(Icons.edit),
                onPressed: () {},
                tooltip: 'Edit',
              ),
              IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () {},
                tooltip: 'Delete',
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  bool get isRowCountApproximate => false;

  @override
  int get rowCount => _students.length;

  @override
  int get selectedRowCount => 0;
}

class _StudentDatabaseState extends State<StudentDatabase> {
  final List<_Student> _students = [
    _Student('001', 'John Doe', '1', '10 A', 'Male', '01/01/2010', '123-456-7890',
        'Richard Doe', '123 Main St, Anytown, USA', 'Active'),
    _Student('002', 'Jane Smith', '2', '10 B', 'Female', '05/10/2010', '098-765-4321',
        'Robert Smith', '456 Oak Ave, Anytown, USA', 'Active'),
    _Student('003', 'Peter Jones', '3', '11 A', 'Male', '12/03/2009', '111-222-3333',
        'David Jones', '789 Pine Rd, Anytown, USA', 'Inactive'),
  ];

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.all(16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '📋 Student Database',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search by name or admission number...',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                _buildFilterDropdown('Class'),
                const SizedBox(width: 16),
                _buildFilterDropdown('Section'),
                const SizedBox(width: 16),
                _buildFilterDropdown('Status'),
                const Spacer(),
                ElevatedButton.icon(
                  onPressed: () => _showAddStudentDialog(),
                  icon: const Icon(Icons.add),
                  label: const Text('Add New Student'),
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 16),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Expanded(
              child: PaginatedDataTable(
                header: const Text('Registered Students'),
                rowsPerPage: 10,
                columns: const [
                  DataColumn(label: Text('Admission No')),
                  DataColumn(label: Text('Student Name')),
                  DataColumn(label: Text('Roll No')),
                  DataColumn(label: Text('Class & Section')),
                  DataColumn(label: Text('Gender')),
                  DataColumn(label: Text('Date of Birth')),
                  DataColumn(label: Text('Contact Number')),
                  DataColumn(label: Text('Parent Name')),
                  DataColumn(label: Text('Address')),
                  DataColumn(label: Text('Status')),
                  DataColumn(label: Text('Actions')),
                ],
                source: _StudentDataSource(_students),
                showCheckboxColumn: false,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterDropdown(String hint) {
    return SizedBox(
      width: 150,
      child: DropdownButtonFormField<String>(
        decoration: InputDecoration(
          labelText: 'Filter by $hint',
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 12),
        ),
        items: ['All', 'Option 1', 'Option 2'].map((String value) {
          return DropdownMenuItem<String>(
            value: value,
            child: Text(value),
          );
        }).toList(),
        onChanged: (String? newValue) {},
        initialValue: 'All',
      ),
    );
  }

  void _showAddStudentDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Add New Student'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildTextField('Full Name'),
                _buildTextField('Admission No'),
                _buildTextField('Roll No'),
                _buildTextField('Class & Section'),
                _buildTextField('Gender'),
                _buildTextField('Date of Birth'),
                _buildTextField('Parent Name'),
                _buildTextField('Contact Number'),
                _buildTextField('Address'),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.upload_file),
                  label: const Text('Upload Student Photo'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                // Add student logic here
                Navigator.of(context).pop();
              },
              child: const Text('Add Student'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildTextField(String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
    );
  }
}
