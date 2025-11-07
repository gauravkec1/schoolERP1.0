
// Changelog:
// - [Fix] Replaced rigid Row in control panel with a responsive Wrap to prevent overflow.
// - [Fix] Refactored Add/Edit drawer to be responsive using LayoutBuilder and ConstrainedBox.
// - [Fix] Replaced calculated widths in drawer form with a responsive Wrap layout.
// - [Feature] Implemented improved search with weighted sorting (exact > startsWith > contains).
// - [Fix] Changed status indicator from PopupMenuButton to an inline DropdownButton for better UX.
// - [Fix] Corrected initState to call super.initState() first.
// - [Refactor] Renamed toCamelCase to toTitleCase for clarity.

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
  final List<Student> _allStudents = [
    // Dummy data for testing
    Student(fullName: 'John Doe', admissionNo: '101', rollNo: '1', className: '10', section: 'A', gender: 'Male', dob: '01/01/2008', parentName: 'Richard Doe', contact: '1234567890', address: '123 Main St'),
    Student(fullName: 'Jane Smith', admissionNo: '102', rollNo: '2', className: '10', section: 'B', gender: 'Female', dob: '15/05/2008', parentName: 'Robert Smith', contact: '2345678901', address: '456 Oak Ave'),
    Student(fullName: 'Johnny', admissionNo: '103', rollNo: '3', className: '9', gender: 'Male', dob: '20/03/2009', parentName: 'John Sr.', contact: '3456789012', address: '789 Pine Ln'),
  ];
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

  String _selectedClassFilter = 'All';
  String _selectedSectionFilter = 'All';
  String _selectedStatusFilter = 'All';

  @override
  void initState() {
    super.initState();
    _displayedStudents = List.from(_allStudents);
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
    setState(() {
      List<Student> filtered = _allStudents.where((student) {
        final bool matchesClass = _selectedClassFilter == 'All' || student.className == _selectedClassFilter;
        final bool matchesSection = _selectedSectionFilter == 'All' || student.section == _selectedSectionFilter;
        final bool matchesStatus = _selectedStatusFilter == 'All' || student.status == _selectedStatusFilter;
        return matchesClass && matchesSection && matchesStatus;
      }).toList();

      if (query.isNotEmpty) {
        filtered.sort((a, b) {
          final aName = a.fullName.toLowerCase();
          final bName = b.fullName.toLowerCase();
          int aScore = 0;
          int bScore = 0;

          if (aName == query) {
            aScore = 3;
          } else if (aName.startsWith(query)) {
            aScore = 2;
          } else if (aName.contains(query)) {
            aScore = 1;
          }

          if (bName == query) {
            bScore = 3;
          } else if (bName.startsWith(query)) {
            bScore = 2;
          } else if (bName.contains(query)) {
            bScore = 1;
          }

          return bScore.compareTo(aScore);
        });
        filtered = filtered.where((s) => s.fullName.toLowerCase().contains(query) || s.rollNo.toLowerCase().contains(query) || s.admissionNo.toLowerCase().contains(query)).toList();
      }

      _displayedStudents = filtered;
    });
  }

  String toTitleCase(String text) {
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
        fullName: toTitleCase(_fullNameController.text),
        admissionNo: _admissionNoController.text,
        rollNo: _rollNoController.text,
        className: _selectedClass!,
        section: _selectedSection == 'None' ? null : _selectedSection,
        gender: _selectedGender!,
        dob: _dobController.text,
        parentName: toTitleCase(_parentNameController.text),
        contact: _contactController.text,
        address: _addressController.text,
      );

      setState(() {
        if (_isEdit) {
          if(_editIndex != null && _editIndex! < _allStudents.length) {
             _allStudents[_editIndex!] = newStudent;
          }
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
    _selectedSection = student.section ?? 'None';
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

  void _updateStudentStatus(Student student, String newStatus) {
    setState(() {
      final allStudentsIndex = _allStudents.indexWhere((s) => s.admissionNo == student.admissionNo);
      if (allStudentsIndex != -1) {
        _allStudents[allStudentsIndex].status = newStatus;
      }
      _filterStudents();
    });

    toastification.show(
      context: context,
      title: const Text('Status updated successfully.'),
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
      child: Wrap(
        spacing: 16.0,
        runSpacing: 16.0,
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          SizedBox(
            width: 300,
            height: 48,
            child: TextField(
              controller: _searchController,
              style: GoogleFonts.inter(fontSize: 14),
              decoration: InputDecoration(
                hintText: 'Search by name, roll no, etc.',
                prefixIcon: const Icon(Icons.search, size: 20),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                isDense: true,
              ),
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildFilterDropdown(
                'Class',
                _selectedClassFilter,
                ['All', 'Nursery', 'LKG', 'UKG', '1', '2', '3', '4', '5', '6', '7', '8', '9', '10'],
                (newValue) {
                  setState(() {
                    _selectedClassFilter = newValue!;
                    _filterStudents();
                  });
                },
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
