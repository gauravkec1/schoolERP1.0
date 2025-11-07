import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:toastification/toastification.dart';

class Student {
  String fullName;
  String admissionNo;
  String rollNo;
  String className;
  String? section;
  String gender;
  String dob;
  String parentName;
  String contact;
  String address;
  String status;

  Student({
    required this.fullName,
    required this.admissionNo,
    required this.rollNo,
    required this.className,
    this.section,
    required this.gender,
    required this.dob,
    required this.parentName,
    required this.contact,
    required this.address,
    this.status = 'Active',
  });
}

class StudentDatabase extends StatefulWidget {
  const StudentDatabase({super.key});

  @override
  State<StudentDatabase> createState() => _StudentDatabaseState();
}

class _StudentDatabaseState extends State<StudentDatabase> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final List<Student> _allStudents = [];
  List<Student> _displayedStudents = [];
  final _formKey = GlobalKey<FormState>();
  bool _isEdit = false;
  int? _editIndex;
  String? _selectedGender;
  String? _selectedClass;
  String? _selectedSection;
  Timer? _debounce;

  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _admissionNoController = TextEditingController();
  final TextEditingController _rollNoController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();
  final TextEditingController _parentNameController = TextEditingController();
  final TextEditingController _contactController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _displayedStudents = _allStudents;
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  _onSearchChanged() {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      _filterStudents();
    });
  }

  void _filterStudents() {
    final query = _searchController.text.toLowerCase();
    if (query.isEmpty) {
      setState(() {
        _displayedStudents = _allStudents;
      });
      return;
    }

    setState(() {
      _displayedStudents = _allStudents.where((student) {
        return student.fullName.toLowerCase().contains(query) ||
            student.rollNo.toLowerCase().contains(query) ||
            student.admissionNo.toLowerCase().contains(query);
      }).toList();

      _displayedStudents.sort((a, b) {
        final aName = a.fullName.toLowerCase();
        final bName = b.fullName.toLowerCase();
        final aRollNo = a.rollNo.toLowerCase();
        final bRollNo = b.rollNo.toLowerCase();
        final aAdmissionNo = a.admissionNo.toLowerCase();
        final bAdmissionNo = b.admissionNo.toLowerCase();

        int aRank = 3;
        if (aName == query || aRollNo == query || aAdmissionNo == query) {
          aRank = 1;
        } else if (aName.startsWith(query) ||
            aRollNo.startsWith(query) ||
            aAdmissionNo.startsWith(query)) {
          aRank = 2;
        }

        int bRank = 3;
        if (bName == query || bRollNo == query || bAdmissionNo == query) {
          bRank = 1;
        } else if (bName.startsWith(query) ||
            bRollNo.startsWith(query) ||
            bAdmissionNo.startsWith(query)) {
          bRank = 2;
        }

        return aRank.compareTo(bRank);
      });
    });
  }

  String toCamelCase(String text) {
    if (text.isEmpty) {
      return '';
    }
    return text
        .split(' ')
        .map(
          (word) => word.isNotEmpty
              ? '${word[0].toUpperCase()}${word.substring(1).toLowerCase()}'
              : '',
        )
        .join(' ');
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      final newStudent = Student(
        fullName: toCamelCase(_fullNameController.text),
        admissionNo: _admissionNoController.text,
        rollNo: _rollNoController.text,
        className: _selectedClass!,
        section: _selectedSection == 'None' ? null : _selectedSection,
        gender: _selectedGender!,
        dob: _dobController.text,
        parentName: toCamelCase(_parentNameController.text),
        contact: _contactController.text,
        address: _addressController.text,
      );

      setState(() {
        if (_isEdit) {
          final index = _allStudents.indexWhere(
            (element) =>
                element.admissionNo == _allStudents[_editIndex!].admissionNo,
          );
          _allStudents[index] = newStudent;
        } else {
          _allStudents.add(newStudent);
        }
        _filterStudents();
      });

      _clearForm();
      Navigator.of(context).pop();
    }
  }

  void _clearForm() {
    _formKey.currentState?.reset();
    _fullNameController.clear();
    _admissionNoController.clear();
    _rollNoController.clear();
    _dobController.clear();
    _parentNameController.clear();
    _contactController.clear();
    _addressController.clear();
    setState(() {
      _isEdit = false;
      _editIndex = null;
      _selectedGender = null;
      _selectedClass = null;
      _selectedSection = null;
    });
  }

  void _editStudent(int index) {
    final student = _displayedStudents[index];
    _fullNameController.text = student.fullName;
    _admissionNoController.text = student.admissionNo;
    _rollNoController.text = student.rollNo;
    _selectedClass = student.className;
    _selectedSection = student.section;
    _selectedGender = student.gender;
    _dobController.text = student.dob;
    _parentNameController.text = student.parentName;
    _contactController.text = student.contact;
    _addressController.text = student.address;

    setState(() {
      _isEdit = true;
      _editIndex = _allStudents.indexWhere(
        (element) => element.admissionNo == student.admissionNo,
      );
    });

    _scaffoldKey.currentState?.openEndDrawer();
  }

  void _deleteStudent(int index) {
    setState(() {
      final student = _displayedStudents[index];
      _allStudents.removeWhere(
        (element) => element.admissionNo == student.admissionNo,
      );
      _filterStudents();
    });
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _dobController.text = DateFormat('dd/MM/yyyy').format(picked);
      });
    }
  }

  void _updateStudentStatus(int index, String newStatus) {
    setState(() {
      _displayedStudents[index].status = newStatus;
    });

    toastification.show(
      context: context,
      title: 'Status updated successfully.',
      autoCloseDuration: const Duration(seconds: 3),
      alignment: Alignment.bottomRight,
      backgroundColor: Colors.green,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: const Color(0xFFF7F8FC),
      endDrawer: _buildAddStudentDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: 20),
            _buildControlPanel(),
            const SizedBox(height: 20),
            _buildDataTable(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.only(left: 8.0),
      child: Text(
        'Student Database',
        style: GoogleFonts.inter(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: const Color(0xFF333333),
        ),
      ),
    );
  }

  Widget _buildControlPanel() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: SizedBox(
              height: 48,
              child: TextField(
                controller: _searchController,
                style: GoogleFonts.inter(fontSize: 14),
                decoration: InputDecoration(
                  hintText: 'Search by name, roll no, admission no...',
                  hintStyle: GoogleFonts.inter(color: Colors.grey),
                  prefixIcon: const Icon(Icons.search, size: 20, color: Colors.grey),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          _buildFilterDropdown('All', ['All', 'Nursery', 'LKG', 'UKG', '1', '2', '3', '4', '5', '6', '7', '8', '9', '10']),
          const SizedBox(width: 16),
          _buildFilterDropdown('All', ['All', 'A', 'B', 'C']),
          const SizedBox(width: 16),
          _buildFilterDropdown('All', ['All', 'Active', 'Inactive']),
          const SizedBox(width: 24),
          ElevatedButton.icon(
            onPressed: () {
              _clearForm();
              _scaffoldKey.currentState?.openEndDrawer();
            },
            icon: const Icon(Icons.add, size: 18),
            label: Text('Add New Student', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
            style: ButtonStyle(
              backgroundColor: WidgetStateProperty.resolveWith<Color>(
                (Set<WidgetState> states) {
                  if (states.contains(WidgetState.hovered)) {
                    return const Color(0xFFC09010);
                  }
                  return const Color(0xFFD4A017);
                },
              ),
              foregroundColor: WidgetStateProperty.all<Color>(Colors.white),
              shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              padding: WidgetStateProperty.all<EdgeInsets>(
                const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
              ),
              elevation: WidgetStateProperty.all<double>(3),
              shadowColor: WidgetStateProperty.all<Color>(Colors.black.withAlpha(51)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterDropdown(String hint, List<String> items) {
    return Container(
      height: 48,
      width: 120,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(13),
            spreadRadius: 1,
            blurRadius: 3,
            offset: const Offset(0, 1),
          )
        ]
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: items.first,
          isExpanded: true,
          onChanged: (String? newValue) {},
          items: items.map<DropdownMenuItem<String>>((String value) {
            return DropdownMenuItem<String>(value: value, child: Text(value, style: GoogleFonts.inter(fontSize: 14)));
          }).toList(),
          style: GoogleFonts.inter(color: const Color(0xFF333333)),
        ),
      ),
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
                    scrollDirection: Axis.horizontal,
                    child: ConstrainedBox(
                       constraints: BoxConstraints(minWidth: constraints.maxWidth),
                      child: DataTable(
                          dataRowMinHeight: 52,
                          dataRowMaxHeight: 52,
                          headingRowHeight: 56,
                          columnSpacing: 38,
                          headingTextStyle: GoogleFonts.inter(fontWeight: FontWeight.w600, color: const Color(0xFF333333), fontSize: 14),
                          dataTextStyle: GoogleFonts.inter(color: const Color(0xFF333333), fontSize: 14),
                          headingRowColor: WidgetStateProperty.all(Colors.grey.shade50),
                          dataRowColor: WidgetStateProperty.resolveWith<Color?>((Set<WidgetState> states) {
                              if (states.contains(WidgetState.hovered)) {
                                return Colors.grey.withAlpha(26);
                              }
                              return null; // Use default value for other states and odd rows.
                            }),
                        rows: List<DataRow>.generate(
                          _displayedStudents.length,
                          (index) {
                            final student = _displayedStudents[index];
                            return DataRow(
                              color: WidgetStateProperty.resolveWith<Color?>(
                                (Set<WidgetState> states) {
                                  if (states.contains(WidgetState.hovered)) {
                                    return Colors.grey.withAlpha(26);
                                  }
                                  return index.isEven ? Colors.white : Colors.grey.shade50;
                                },
                              ),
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
                                DataCell(_buildStatusDropdown(index, student.status)),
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
                                        ),
                    ),
                  );
                }
              ),
        ),
      ),
    );
  }

  Widget _buildStatusDropdown(int index, String currentStatus) {
    return DropdownButton<String>(
      value: currentStatus,
      onChanged: (String? newValue) {
        if (newValue != null) {
          _updateStudentStatus(index, newValue);
        }
      },
      items: <String>['Active', 'Inactive']
          .map<DropdownMenuItem<String>>((String value) {
        return DropdownMenuItem<String>(
          value: value,
          child: Text(value),
        );
      }).toList(),
    );
  }

  Widget _buildAddStudentDrawer() {
    return Drawer(
      width: MediaQuery.of(context).size.width * 0.35,
      child: Material(
        elevation: 4,
        shadowColor: Colors.black.withAlpha(51),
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
                           width: 0.47,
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
                           width: 0.47,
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
                           width: 0.47,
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
                          width: 1.0,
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
                          width: 1.0,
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
                          width: 1.0,
                          isDense: true,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter an address';
                            }
                            return null;
                          },
                        ),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: () {},
                            icon: const Icon(Icons.upload_file, size: 16),
                            label: Text('Upload Photo', style: GoogleFonts.inter()),
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                vertical: 12,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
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
      ),
    );
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller, {
    bool isDense = false,
    required double width,
    required FormFieldValidator<String> validator,
  }) {
    return SizedBox(
      width: (MediaQuery.of(context).size.width * 0.35 - 48) * width - 16,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           Text(label, style: GoogleFonts.inter(fontSize: 12, color: Colors.grey.shade600, fontWeight: FontWeight.w500)),
           const SizedBox(height: 6),
          TextFormField(
            controller: controller,
            decoration: InputDecoration(
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 14,
              ),
              isDense: isDense,
            ),
            validator: validator,
            style: GoogleFonts.inter(fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildDateField(String label, TextEditingController controller) {
    return SizedBox(
       width: (MediaQuery.of(context).size.width * 0.35 - 48) * 1.0 - 16,
       child: Column(
         crossAxisAlignment: CrossAxisAlignment.start,
         children: [
            Text(label, style: GoogleFonts.inter(fontSize: 12, color: Colors.grey.shade600, fontWeight: FontWeight.w500)),
            const SizedBox(height: 6),
           TextFormField(
             controller: controller,
             decoration: InputDecoration(
               border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
               contentPadding: const EdgeInsets.symmetric(
                 horizontal: 12,
                 vertical: 14,
               ),
               suffixIcon: IconButton(
                 icon: const Icon(Icons.calendar_today, size: 20),
                 onPressed: () => _selectDate(context),
               ),
               isDense: true,
             ),
             validator: (value) {
               if (value == null || value.isEmpty) {
                 return 'Please enter a date';
               }
               try {
                 final date = DateFormat('dd/MM/yyyy').parseStrict(value);
                 if (date.isAfter(DateTime.now())) {
                   return 'Date cannot be in the future';
                 }
               } catch (e) {
                 return 'Invalid date format (dd/mm/yyyy)';
               }
               return null;
             },
             style: GoogleFonts.inter(fontSize: 14),
           ),
         ],
       ),
    );
  }

  Widget _buildGenderDropdown() {
    return SizedBox(
      width: (MediaQuery.of(context).size.width * 0.35 - 48) * 0.47 - 16,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Gender", style: GoogleFonts.inter(fontSize: 12, color: Colors.grey.shade600, fontWeight: FontWeight.w500)),
           const SizedBox(height: 6),
          DropdownButtonFormField<String>(
            initialValue: _selectedGender,
            hint: const Text('Select'),
            decoration: InputDecoration(
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 10,
              ),
              isDense: true,
            ),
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
            validator: (value) {
              if (value == null) {
                return 'Required';
              }
              return null;
            },
            style: GoogleFonts.inter(fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildClassDropdown() {
    return SizedBox(
      width: (MediaQuery.of(context).size.width * 0.35 - 48) * 0.47 - 16,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           Text("Class", style: GoogleFonts.inter(fontSize: 12, color: Colors.grey.shade600, fontWeight: FontWeight.w500)),
           const SizedBox(height: 6),
          DropdownButtonFormField<String>(
            initialValue: _selectedClass,
            hint: const Text('Select'),
            decoration: InputDecoration(
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 10,
              ),
              isDense: true,
            ),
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
                      '9',
                      '10',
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
            validator: (value) {
              if (value == null) {
                return 'Required';
              }
              return null;
            },
            style: GoogleFonts.inter(fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionDropdown() {
    return SizedBox(
       width: (MediaQuery.of(context).size.width * 0.35 - 48) * 0.47 - 16,
      child: Column(
         crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           Text("Section", style: GoogleFonts.inter(fontSize: 12, color: Colors.grey.shade600, fontWeight: FontWeight.w500)),
           const SizedBox(height: 6),
          Tooltip(
            message: 'Select section or choose None if not applicable',
            child: DropdownButtonFormField<String>(
              initialValue: _selectedSection,
              hint: const Text('Select'),
              decoration: InputDecoration(
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                isDense: true,
              ),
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
              validator: (value) {
                if (value == null) {
                  return 'Required';
                }
                return null;
              },
              style: GoogleFonts.inter(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}
