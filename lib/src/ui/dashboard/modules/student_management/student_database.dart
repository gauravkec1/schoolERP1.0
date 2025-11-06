import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class Student {
  String fullName;
  String admissionNo;
  String rollNo;
  String className;
  String section;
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
    required this.section,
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
  final List<Student> _students = [];
  final _formKey = GlobalKey<FormState>();
  bool _isEdit = false;
  int? _editIndex;
  String? _selectedGender;
  String? _selectedClass;
  String? _selectedSection;

  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _admissionNoController = TextEditingController();
  final TextEditingController _rollNoController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();
  final TextEditingController _parentNameController = TextEditingController();
  final TextEditingController _contactController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();

  String toCamelCase(String text) {
    if (text.isEmpty) return '';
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
        section: _selectedSection!,
        gender: _selectedGender!,
        dob: _dobController.text,
        parentName: toCamelCase(_parentNameController.text),
        contact: _contactController.text,
        address: _addressController.text,
      );

      setState(() {
        if (_isEdit) {
          _students[_editIndex!] = newStudent;
        } else {
          _students.add(newStudent);
        }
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
    final student = _students[index];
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
      _editIndex = index;
    });

    _scaffoldKey.currentState?.openEndDrawer();
  }

  void _deleteStudent(int index) {
    setState(() {
      _students.removeAt(index);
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Colors.grey[200],
      endDrawer: _buildAddStudentDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: 24),
            _buildControlPanel(),
            const SizedBox(height: 24),
            _buildDataTable(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Text(
      '📋 Student Database',
      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
    );
  }

  Widget _buildControlPanel() {
    return Row(
      children: [
        Expanded(
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Search by name or admission number...',
              prefixIcon: const Icon(Icons.search, size: 20),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16),
            ),
          ),
        ),
        const SizedBox(width: 16),
        _buildFilterDropdown('Class', [
          'All',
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
        ]),
        const SizedBox(width: 16),
        _buildFilterDropdown('Section', ['All', 'A', 'B', 'C']),
        const SizedBox(width: 16),
        _buildFilterDropdown('Status', ['All', 'Active', 'Inactive']),
        const SizedBox(width: 24),
        ElevatedButton.icon(
          onPressed: () {
            _clearForm();
            _scaffoldKey.currentState?.openEndDrawer();
          },
          icon: const Icon(Icons.add, size: 18),
          label: const Text('Add New Student'),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFC9942B),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          ),
        ),
      ],
    );
  }

  Widget _buildFilterDropdown(String hint, List<String> items) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButton<String>(
        value: items.first,
        onChanged: (String? newValue) {},
        items: items.map<DropdownMenuItem<String>>((String value) {
          return DropdownMenuItem<String>(value: value, child: Text(value));
        }).toList(),
        underline: const SizedBox.shrink(),
        style: Theme.of(context).textTheme.bodyMedium,
      ),
    );
  }

  Widget _buildDataTable() {
    return Expanded(
      child: Material(
        elevation: 4,
        borderRadius: BorderRadius.circular(16),
        shadowColor: Colors.black26,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: Colors.white,
          ),
          child: _students.isEmpty
              ? const Center(
                  child: Text(
                    'No student data available.',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                )
              : SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  child: DataTable(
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
                    rows: _students.asMap().entries.map((entry) {
                      final index = entry.key;
                      final student = entry.value;
                      return DataRow(
                        cells: [
                          DataCell(Text(student.admissionNo)),
                          DataCell(Text(student.fullName)),
                          DataCell(Text(student.rollNo)),
                          DataCell(
                            Text('${student.className} - ${student.section}'),
                          ),
                          DataCell(Text(student.gender)),
                          DataCell(Text(student.dob)),
                          DataCell(Text(student.contact)),
                          DataCell(
                            Chip(
                              label: Text(student.status),
                              backgroundColor: student.status == 'Active'
                                  ? Colors.green.shade100
                                  : Colors.red.shade100,
                              labelStyle: TextStyle(
                                color: student.status == 'Active'
                                    ? Colors.green.shade800
                                    : Colors.red.shade800,
                              ),
                            ),
                          ),
                          DataCell(
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.edit, size: 20),
                                  onPressed: () => _editStudent(index),
                                  tooltip: 'Edit',
                                  splashRadius: 20,
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete, size: 20),
                                  onPressed: () => _deleteStudent(index),
                                  tooltip: 'Delete',
                                  splashRadius: 20,
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    }).toList(),
                  ),
                ),
        ),
      ),
    );
  }

  Widget _buildAddStudentDrawer() {
    return Drawer(
      width: MediaQuery.of(context).size.width * 0.35,
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _isEdit ? 'Edit Student' : 'Add New Student',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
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
                        width: 200,
                        validator: (value) {
                          if (value == null || value.isEmpty)
                            return 'Please enter a full name';
                          return null;
                        },
                      ),
                      _buildTextField(
                        'Admission No',
                        _admissionNoController,
                        width: 150,
                        validator: (value) {
                          if (value == null || value.isEmpty)
                            return 'Please enter an admission number';
                          return null;
                        },
                      ),
                      _buildTextField(
                        'Roll No',
                        _rollNoController,
                        width: 100,
                        validator: (value) {
                          if (value == null || value.isEmpty)
                            return 'Please enter a roll number';
                          return null;
                        },
                      ),
                      _buildClassDropdown(),
                      _buildSectionDropdown(),
                      _buildGenderDropdown(),
                      _buildDateField(
                        'Date of Birth',
                        _dobController,
                        width: 150,
                      ),
                      _buildTextField(
                        'Parent Name',
                        _parentNameController,
                        width: 200,
                        validator: (value) {
                          if (value == null || value.isEmpty)
                            return 'Please enter a parent name';
                          return null;
                        },
                      ),
                      _buildTextField(
                        'Contact Number',
                        _contactController,
                        width: 180,
                        validator: (value) {
                          if (value == null || value.isEmpty)
                            return 'Please enter a contact number';
                          if (!RegExp(r'^[1-9][0-9]{9}$').hasMatch(value)) {
                            return 'Enter a valid 10-digit number';
                          }
                          return null;
                        },
                      ),
                      _buildTextField(
                        'Address',
                        _addressController,
                        width: 300,
                        validator: (value) {
                          if (value == null || value.isEmpty)
                            return 'Please enter an address';
                          return null;
                        },
                      ),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.upload_file, size: 16),
                          label: const Text('Upload Photo'),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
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
                    child: const Text('Cancel'),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton(
                    onPressed: _submitForm,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFC9942B),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 16,
                      ),
                    ),
                    child: Text(_isEdit ? 'Save Changes' : 'Add Student'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller, {
    required double width,
    required FormFieldValidator<String> validator,
  }) {
    return SizedBox(
      width: width,
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
        ),
        validator: validator,
      ),
    );
  }

  Widget _buildDateField(
    String label,
    TextEditingController controller, {
    required double width,
  }) {
    return SizedBox(
      width: width,
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
          suffixIcon: IconButton(
            icon: const Icon(Icons.calendar_today),
            onPressed: () => _selectDate(context),
          ),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) return 'Please enter a date';
          try {
            final date = DateFormat('dd/MM/yyyy').parseStrict(value);
            if (date.isAfter(DateTime.now()))
              return 'Date cannot be in the future';
          } catch (e) {
            return 'Invalid date format (dd/mm/yyyy)';
          }
          return null;
        },
      ),
    );
  }

  Widget _buildGenderDropdown() {
    return SizedBox(
      width: 120,
      child: DropdownButtonFormField<String>(
        value: _selectedGender,
        hint: const Text('Select Gender'),
        decoration: InputDecoration(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
        ),
        items: ['Male', 'Female', 'Transgender']
            .map(
              (gender) => DropdownMenuItem(value: gender, child: Text(gender)),
            )
            .toList(),
        onChanged: (value) {
          setState(() {
            _selectedGender = value;
          });
        },
        validator: (value) => value == null ? 'Please select a gender' : null,
      ),
    );
  }

  Widget _buildClassDropdown() {
    return SizedBox(
      width: 150,
      child: DropdownButtonFormField<String>(
        value: _selectedClass,
        hint: const Text('Select Class'),
        decoration: InputDecoration(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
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
                    child: Text(className),
                  ),
                )
                .toList(),
        onChanged: (value) {
          setState(() {
            _selectedClass = value;
          });
        },
        validator: (value) => value == null ? 'Please select a class' : null,
      ),
    );
  }

  Widget _buildSectionDropdown() {
    return SizedBox(
      width: 120,
      child: DropdownButtonFormField<String>(
        value: _selectedSection,
        hint: const Text('Select Section'),
        decoration: InputDecoration(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
        ),
        items: ['A', 'B', 'C']
            .map(
              (section) =>
                  DropdownMenuItem(value: section, child: Text(section)),
            )
            .toList(),
        onChanged: (value) {
          setState(() {
            _selectedSection = value;
          });
        },
        validator: (value) => value == null ? 'Please select a section' : null,
      ),
    );
  }
}
