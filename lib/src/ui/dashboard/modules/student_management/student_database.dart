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
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                isDense: true,
              ),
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
              const SizedBox(width: 16),
              _buildFilterDropdown(
                'Section',
                _selectedSectionFilter,
                ['All', 'A', 'B', 'C'],
                (newValue) {
                  setState(() {
                    _selectedSectionFilter = newValue!;
                    _filterStudents();
                  });
                },
              ),
              const SizedBox(width: 16),
              _buildFilterDropdown(
                'Status',
                _selectedStatusFilter,
                ['All', 'Active', 'Inactive'],
                (newValue) {
                  setState(() {
                    _selectedStatusFilter = newValue!;
                    _filterStudents();
                  });
                },
              ),
            ],
          ),
          ElevatedButton.icon(
            onPressed: () {
              _clearForm();
              _scaffoldKey.currentState?.openEndDrawer();
            },
            icon: const Icon(Icons.add, size: 18),
            label: Text('Add New Student', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFD4A017),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterDropdown(String hint, String value, List<String> items, ValueChanged<String?> onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(hint, style: GoogleFonts.inter(fontSize: 12, color: Colors.grey.shade600)),
        const SizedBox(height: 4),
        Container(
          height: 40,
          width: 120,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              onChanged: onChanged,
              items: items.map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(value: value, child: Text(value, style: GoogleFonts.inter(fontSize: 14)));
              }).toList(),
              style: GoogleFonts.inter(color: const Color(0xFF333333)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDataTable() {
    return Expanded(
      child: Material(
        elevation: 2,
        borderRadius: BorderRadius.circular(12),
        shadowColor: Colors.black.withAlpha(26),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: Colors.white,
          ),
          child: _displayedStudents.isEmpty
              ? Center(
                  child: Text(
                    'No student data available.',
                    style: GoogleFonts.inter(fontSize: 16, color: Colors.grey),
                  ),
                )
              : LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    scrollDirection: Axis.horizontal, // Makes table scrollable on small screens
                    child: ConstrainedBox(
                       constraints: BoxConstraints(minWidth: constraints.maxWidth),
                      child: DataTable(
                          dataRowMinHeight: 52,
                          dataRowMaxHeight: 52,
                          headingRowHeight: 56,
                          columnSpacing: 24,
                          headingTextStyle: GoogleFonts.inter(fontWeight: FontWeight.w600, color: const Color(0xFF333333), fontSize: 14),
                          dataTextStyle: GoogleFonts.inter(color: const Color(0xFF333333), fontSize: 14),
                          columns: const [
                            DataColumn(label: Text('Admission No')),
                            DataColumn(label: Text('Student Name')),
                            DataColumn(label: Text('Roll No')),
                            DataColumn(label: Text('Class & Section')),
                            DataColumn(label: Text('Gender')),
                            DataColumn(label: Text('DOB')),
                            DataColumn(label: Text('Contact')),
                            DataColumn(label: Text('Status')),
                            DataColumn(label: Text('Actions')),
                          ],
                        rows: List<DataRow>.generate(
                          _displayedStudents.length,
                          (index) {
                            final student = _displayedStudents[index];
                            return DataRow(
                              cells: [
                                DataCell(Text(student.admissionNo)),
                                DataCell(Text(student.fullName)),
                                DataCell(Text(student.rollNo)),
                                DataCell(
                                  Text(
                                    '${student.className}${student.section != null ? " - ${student.section}" : ""}',
                                  ),
                                ),
                                DataCell(Text(student.gender)),
                                DataCell(Text(student.dob)),
                                DataCell(Text(student.contact)),
                                DataCell(_buildStatusDropdown(student)),
                                DataCell(
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      IconButton(
                                        icon: const Icon(Icons.edit, size: 20, color: Colors.blue),
                                        onPressed: () => _editStudent(index),
                                        tooltip: 'Edit',
                                        splashRadius: 20,
                                        hoverColor: Colors.blue.withAlpha(26),
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.delete, size: 20, color: Colors.red),
                                        onPressed: () => _deleteStudent(index),
                                        tooltip: 'Delete',
                                        splashRadius: 20,
                                        hoverColor: Colors.red.withAlpha(26),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                    ),
                  );
                }
              ),
        ),
      ),
    );
  }

  Widget _buildStatusDropdown(Student student) {
     return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: student.status == 'Active' ? Colors.green.shade50 : Colors.red.shade50,
        borderRadius: BorderRadius.circular(8),
      ),
       child: DropdownButtonHideUnderline(
         child: DropdownButton<String>(
          value: student.status,
          isDense: true,
          items: ['Active', 'Inactive'].map((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(
                value,
                style: TextStyle(
                  color: value == 'Active' ? Colors.green.shade800 : Colors.red.shade800,
                  fontWeight: FontWeight.w600,
                ),
              ),
            );
          }).toList(),
          onChanged: (newValue) {
            if(newValue != null) {
              _updateStudentStatus(student, newValue);
            }
          },
             ),
       ),
    );
  }


  Widget _buildAddStudentDrawer() {
    return Drawer(
      child: LayoutBuilder( // Makes drawer responsive
        builder: (context, constraints) {
          return ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500), // Sensible max width
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _isEdit ? 'Edit Student' : 'Add New Student',
                       style: GoogleFonts.inter(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF333333),
                          ),
                    ),
                    const SizedBox(height: 24),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Wrap(
                          spacing: 16,
                          runSpacing: 16,
                          children: [
                            _buildTextField(
                              'Full Name',
                              _fullNameController,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter a full name';
                                }
                                return null;
                              },
                            ),
                            _buildTextField(
                              'Admission No',
                              _admissionNoController,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter an admission number';
                                }
                                return null;
                              },
                            ),
                            _buildTextField(
                              'Roll No',
                              _rollNoController,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter a roll number';
                                }
                                return null;
                              },
                            ),
                            _buildClassDropdown(),
                            _buildSectionDropdown(),
                            _buildGenderDropdown(),
                            _buildDateField('Date of Birth', _dobController),
                            _buildTextField(
                              'Parent Name',
                              _parentNameController,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter a parent name';
                                }
                                return null;
                              },
                            ),
                            _buildTextField(
                              'Contact Number',
                              _contactController,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter a contact number';
                                }
                                if (!RegExp(
                                  r'^[1-9][0-9]{9}$',
                                ).hasMatch(value)) {
                                  return 'Enter a valid 10-digit number';
                                }
                                return null;
                              },
                            ),
                            _buildTextField(
                              'Address',
                              _addressController,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter an address';
                                }
                                return null;
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () {
                            _clearForm();
                            Navigator.of(context).pop();
                          },
                          child: Text('Cancel', style: GoogleFonts.inter(color: Colors.grey.shade700)),
                        ),
                        const SizedBox(width: 12),
                        ElevatedButton(
                          onPressed: _submitForm,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF2C3E50),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 16,
                            ),
                          ),
                          child: Text(_isEdit ? 'Save Changes' : 'Add Student', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildResponsiveWrapper({required Widget child}) {
      return LayoutBuilder(
        builder: (context, constraints) {
          double width = double.infinity;
          if (constraints.maxWidth > 500) {
            width = (constraints.maxWidth / 2) - 24;
          }
          return SizedBox(width: width, child: child);
        },
      );
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller, {
    required FormFieldValidator<String> validator,
  }) {
    return _buildResponsiveWrapper(
      child: TextFormField(
        controller: controller,
        decoration: _inputDecoration(label),
        validator: validator,
        style: GoogleFonts.inter(fontSize: 14),
      ),
    );
  }

  Widget _buildDateField(String label, TextEditingController controller) {
    return _buildResponsiveWrapper(
       child: TextFormField(
         controller: controller,
         decoration: _inputDecoration(label).copyWith(
            suffixIcon: IconButton(
              icon: const Icon(Icons.calendar_today, size: 20),
              onPressed: () => _selectDate(context),
              tooltip: 'Select Date',
            ),
         ),
         validator: (value) {
           if (value == null || value.isEmpty) {
             return 'Please enter a date';
           }
           try {
             DateFormat('dd/MM/yyyy').parseStrict(value);
           } catch (e) {
             return 'Invalid format (dd/mm/yyyy)';
           }
           return null;
         },
         style: GoogleFonts.inter(fontSize: 14),
       ),
    );
  }

  Widget _buildGenderDropdown() {
    return _buildResponsiveWrapper(
      child: DropdownButtonFormField<String>(
        value: _selectedGender,
        hint: const Text('Select'),
        decoration: _inputDecoration('Gender'),
        items: ['Male', 'Female', 'Transgender']
            .map(
              (gender) => DropdownMenuItem(value: gender, child: Text(gender, style: GoogleFonts.inter(fontSize: 14))),
            )
            .toList(),
        onChanged: (value) {
          setState(() {
            _selectedGender = value;
          });
        },
        validator: (value) => value == null ? 'Required' : null,
        style: GoogleFonts.inter(fontSize: 14),
      ),
    );
  }

  Widget _buildClassDropdown() {
    return _buildResponsiveWrapper(
      child: DropdownButtonFormField<String>(
        value: _selectedClass,
        hint: const Text('Select'),
        decoration: _inputDecoration('Class'),
        items:
            [
                  'Nursery',
                  'LKG',
                  'UKG',
                  '1',
                  '2',
                  '3',
                  '4',
                  '5',
                  '6',
                  '7',
                  '8',
                  '9','10',
                ]
                .map(
                  (className) => DropdownMenuItem(
                    value: className,
                    child: Text(className, style: GoogleFonts.inter(fontSize: 14)),
                  ),
                )
                .toList(),
        onChanged: (value) {
          setState(() {
            _selectedClass = value;
          });
        },
        validator: (value) => value == null ? 'Required' : null,
        style: GoogleFonts.inter(fontSize: 14),
      ),
    );
  }

  Widget _buildSectionDropdown() {
    return _buildResponsiveWrapper(
      child: Tooltip(
        message: 'Select section or choose None if not applicable',
        child: DropdownButtonFormField<String>(
          value: _selectedSection,
          hint: const Text('Select'),
          decoration: _inputDecoration('Section'),
          items: ['A', 'B', 'C', 'None']
              .map(
                (section) =>
                    DropdownMenuItem(value: section, child: Text(section, style: GoogleFonts.inter(fontSize: 14))),
              )
              .toList(),
          onChanged: (value) {
            setState(() {
              _selectedSection = value;
            });
          },
          validator: (value) => value == null ? 'Required' : null,
          style: GoogleFonts.inter(fontSize: 14),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      errorStyle: const TextStyle(
        overflow: TextOverflow.visible,
      )
    );
  }
}
