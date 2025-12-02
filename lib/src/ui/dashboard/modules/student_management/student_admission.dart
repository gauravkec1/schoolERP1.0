import 'dart:developer' as developer;
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:myapp/src/ui/dashboard/modules/student_management/student_data.dart';

class StudentAdmissionForm extends StatefulWidget {
  final Student? student;
  final bool isEditMode;

  const StudentAdmissionForm({
    super.key,
    this.student,
    this.isEditMode = false,
  });

  @override
  State<StudentAdmissionForm> createState() => _StudentAdmissionFormState();
}

class _StudentAdmissionFormState extends State<StudentAdmissionForm> {
  final _formKey = GlobalKey<FormState>();
  final _formData = <String, dynamic>{};

  // Helper function to safely parse dates
  DateTime? _parseDate(dynamic date) {
    if (date is DateTime) return date;
    if (date is String) {
      try {
        return DateTime.parse(date);
      } catch (e) {
        return null;
      }
    }
    return null;
  }

  @override
  void initState() {
    super.initState();
    if (widget.student != null) {
      _formData.addAll(widget.student!.toMap());
      // Ensure date fields are DateTime objects
      _formData['dateOfBirth'] = _parseDate(_formData['dateOfBirth']);
      _formData['admissionDate'] = _parseDate(_formData['admissionDate']);
      _formData['fatherDob'] = _parseDate(_formData['fatherDob']);
      _formData['motherDob'] = _parseDate(_formData['motherDob']);
    }
  }

  Future<void> _saveOrUpdateStudent() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    _formKey.currentState!.save();

    if (widget.isEditMode) {
      // Update existing student
      final index = studentList.indexWhere((s) => s.admissionNo == widget.student!.admissionNo);
      if (index != -1) {
        final updatedStudent = Student.fromMap(_formData);
        setState(() {
          studentList[index] = updatedStudent;
        });
        developer.log('Student Updated: ${updatedStudent.fullName}', name: 'student_admission_form');
      }
    } else {
      // Add new student
      final newStudent = Student.fromMap(_formData);
      studentList.add(newStudent);
      developer.log('Student Saved: ${newStudent.fullName}', name: 'student_admission_form');
    }

    if (!mounted) return;
    Navigator.of(context).pop(true); // Return true to indicate success
  }

  @override
  State<StudentAdmission> createState() => _StudentAdmissionState();
}

class _StudentAdmissionState extends State<StudentAdmission> {
  late final GlobalKey<FormState> _formKey;

  // Image Picker
  File? _imageFile;
  final ImagePicker _picker = ImagePicker();

  // Text Editing Controllers
  final TextEditingController _studentNameController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();
  final TextEditingController _contactNumberController = TextEditingController();
  final TextEditingController _address1Controller = TextEditingController();
  final TextEditingController _address2Controller = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _admissionDateController = TextEditingController();
  final TextEditingController _regNoController = TextEditingController();
  final TextEditingController _lastSchoolController = TextEditingController();
  final TextEditingController _lastExamController = TextEditingController();
  final TextEditingController _examResultController = TextEditingController();
  final TextEditingController _markController = TextEditingController();
  final TextEditingController _boardController = TextEditingController();
  final TextEditingController _aadhaarNoController = TextEditingController();
  final TextEditingController _fatherNameController = TextEditingController();
  final TextEditingController _fatherMobileController = TextEditingController();
  final TextEditingController _fatherQualificationController =
      TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _oldBalanceController = TextEditingController();
  final TextEditingController _fatherOccupationController =
      TextEditingController();
  final TextEditingController _fatherDobController = TextEditingController();
  final TextEditingController _fatherAadhaarController = TextEditingController();
  final TextEditingController _motherNameController = TextEditingController();
  final TextEditingController _motherMobileController = TextEditingController();
  final TextEditingController _motherQualificationController =
      TextEditingController();
  final TextEditingController _motherOccupationController =
      TextEditingController();
  final TextEditingController _motherDobController = TextEditingController();
  final TextEditingController _motherAadhaarController = TextEditingController();
  final TextEditingController _samagraIdController = TextEditingController();
  final TextEditingController _bankAcNoController = TextEditingController();
  final TextEditingController _ifscCodeController = TextEditingController();
  final TextEditingController _udiseCodeController = TextEditingController();
  final TextEditingController _rationCardNoController = TextEditingController();
  final TextEditingController _boardRegNoController = TextEditingController();
  final TextEditingController _penNumberController = TextEditingController();
  final TextEditingController _bloodGroupController = TextEditingController();

  // Dropdown and Radio Button states - initialized to null
  String? _selectedClass;
  String? _selectedSection;
  String _selectedGender = 'Boy';
  String? _selectedTransport;
  String? _selectedReligion;
  String? _selectedGeneral;
  String? _selectedVehicle;
  String? _selectedSession;
  String _selectedRteStudent = 'No';
  String _selectedRteAdmissionBase = 'NA';
  String? _selectedHouse;
  String? _selectedDiscountCategory;

  bool _tcReceived = false;
  bool _charCertReceived = false;
  bool _reportCardReceived = false;
  bool _dobCertReceived = false;

  @override
  void initState() {
    super.initState();
    _formKey = GlobalKey<FormState>();
    _admissionDateController.text = DateFormat('dd-MMM-yyyy').format(DateTime.now());
  }

  Future<void> _selectDate(
      BuildContext context, TextEditingController controller) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime(2101),
    );
    if (picked != null) {
      setState(() {
        controller.text = DateFormat('dd-MMM-yyyy').format(picked);
      });
    }
  }

  Future<void> _pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _imageFile = File(pickedFile.path);
      });
    }
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      toastification.show(
        context: context,
        title: const Text('Student admission saved successfully.'),
        autoCloseDuration: const Duration(seconds: 3),
        alignment: Alignment.bottomRight,
        backgroundColor: Colors.green,
      );
      _formKey.currentState!.reset();
      // Reset state variables as well
      setState(() {
        _selectedClass = null;
        _selectedSection = null;
        _selectedGender = 'Boy';
        _selectedTransport = null;
        _selectedReligion = null;
        _selectedGeneral = null;
        _selectedVehicle = null;
        _selectedSession = null;
        _selectedRteStudent = 'No';
        _selectedRteAdmissionBase = 'NA';
        _selectedHouse = null;
        _selectedDiscountCategory = null;
        _tcReceived = false;
        _charCertReceived = false;
        _reportCardReceived = false;
        _dobCertReceived = false;
        _imageFile = null;
        _admissionDateController.text = DateFormat('dd-MMM-yyyy').format(DateTime.now());
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isFormEnabled = widget.isEditMode || widget.student == null;

    String title;
    if (widget.student == null) {
      title = 'New Student Admission';
    } else if (widget.isEditMode) {
      title = 'Edit Student Details';
    } else {
      title = 'View Student Details';
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Go Back'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              _buildFormSection(
                enabled: isFormEnabled,
                children: [
                  _buildTextField(label: 'Admission No.', fieldName: 'admissionNo', enabled: isFormEnabled),
                  _buildTextField(label: 'Roll No.', fieldName: 'rollNo', enabled: isFormEnabled),
                  _buildTextField(label: 'Name', fieldName: 'fullName', enabled: isFormEnabled),
                  _buildDropdownField(label: 'Nursery', fieldName: 'studentClass', items: ['Nursery', 'LKG', 'UKG', '1', '2', '3', '4', '5', '6', '7', '8', '9', '10', '11', '12'], enabled: isFormEnabled),
                  _buildDropdownField(label: 'Section', fieldName: 'section', items: ['A', 'B', 'C'], enabled: isFormEnabled),
                  _buildDropdownField(label: 'Transport', fieldName: 'vehicleTransport', items: ['None', 'Bus', 'Van'], enabled: isFormEnabled),
                  _buildTextField(label: 'Address1', fieldName: 'address1', enabled: isFormEnabled),
                  _buildTextField(label: 'Address2', fieldName: 'address2', enabled: isFormEnabled),
                  _buildTextField(label: 'City', fieldName: 'city', enabled: isFormEnabled),
                  _buildTextField(label: 'Mobile', fieldName: 'contactNo', keyboardType: TextInputType.phone, enabled: isFormEnabled),
                  _buildChoiceChipGroup(label: 'Gender', fieldName: 'gender', options: ['Boy', 'Girl'], enabled: isFormEnabled),
                  _buildDateField(label: 'Date of Birth', fieldName: 'dateOfBirth', enabled: isFormEnabled),
                  _buildDropdownField(label: 'Religion', fieldName: 'religion', items: ['Hindu', 'Muslim', 'Christian', 'Sikh', 'Other'], enabled: isFormEnabled),
                  _buildDropdownField(label: 'Category', fieldName: 'category', items: ['General', 'OBC', 'SC', 'ST'], enabled: isFormEnabled),
                  _buildDateField(label: 'Adm.Date', fieldName: 'admissionDate', enabled: isFormEnabled),
                  _buildTextField(label: 'Reg. No.', fieldName: 'registrationNo', enabled: isFormEnabled),
                  _buildFileUploadField(label: 'Photo', fieldName: 'photo', enabled: isFormEnabled),
                  _buildCheckboxGroup(label: 'Received', fieldName: 'receivedDocs', options: ['TC', 'Char. Cer.', 'ReportCard', 'DOB Cert.'], enabled: isFormEnabled),
                  _buildDropdownField(label: 'Session', fieldName: 'session', items: ['2024-25', '2025-26'], enabled: isFormEnabled),
                  _buildTextField(label: 'Last School', fieldName: 'lastSchoolName', enabled: isFormEnabled),
                  _buildTextField(label: 'Last Exam', fieldName: 'lastExamName', enabled: isFormEnabled),
                  _buildTextField(label: 'Exam Result', fieldName: 'examResult', enabled: isFormEnabled),
                  _buildTextField(label: 'Mark', fieldName: 'result', enabled: isFormEnabled),
                  _buildTextField(label: 'Board', fieldName: 'boardName', enabled: isFormEnabled),
                  _buildTextField(label: 'Aadhar No.', fieldName: 'studentAadharNo', enabled: isFormEnabled),
                  _buildTextField(label: 'Father', fieldName: 'fatherName', enabled: isFormEnabled),
                  _buildTextField(label: 'Mobile', fieldName: 'fatherMobile', keyboardType: TextInputType.phone, enabled: isFormEnabled),
                  _buildTextField(label: 'Qualification', fieldName: 'fatherQualification', enabled: isFormEnabled),
                  _buildTextField(label: 'E Mail', fieldName: 'email', keyboardType: TextInputType.emailAddress, enabled: isFormEnabled),
                  _buildTextField(label: 'Old Balance', fieldName: 'oldBalance', keyboardType: TextInputType.number, enabled: isFormEnabled),
                  _buildTextField(label: 'Occupation', fieldName: 'fatherOccupation', enabled: isFormEnabled),
                  _buildDateField(label: 'Father\'s DOB', fieldName: 'fatherDob', enabled: isFormEnabled),
                  _buildTextField(label: 'Father\'s Adhar', fieldName: 'fatherAadhaar', enabled: isFormEnabled),
                  _buildTextField(label: 'Mother', fieldName: 'motherName', enabled: isFormEnabled),
                  _buildTextField(label: 'Mobile', fieldName: 'motherMobile', keyboardType: TextInputType.phone, enabled: isFormEnabled),
                  _buildTextField(label: 'Qualification', fieldName: 'motherQualification', enabled: isFormEnabled),
                  _buildTextField(label: 'Occupation', fieldName: 'motherOccupation', enabled: isFormEnabled),
                  _buildDateField(label: 'Mother\'s DOB', fieldName: 'motherDob', enabled: isFormEnabled),
                  _buildTextField(label: 'Mother\'s Adhar', fieldName: 'motherAadhaar', enabled: isFormEnabled),
                  _buildTextField(label: 'Samagra ID', fieldName: 'samagraId', enabled: isFormEnabled),
                  _buildTextField(label: 'Bank A/c No', fieldName: 'bankAccountNo', enabled: isFormEnabled),
                  _buildTextField(label: 'IFSC Code', fieldName: 'ifscCode', enabled: isFormEnabled),
                  _buildChoiceChipGroup(label: 'RTE Student', fieldName: 'rteStudent', options: ['No', 'Yes'], enabled: isFormEnabled),
                  _buildChoiceChipGroup(label: 'RTE Admission Base', fieldName: 'rteAdmissionBase', options: ['NA', 'BPL', 'Cast'], enabled: isFormEnabled),
                  _buildTextField(label: 'Certificate No', fieldName: 'certificateNo', enabled: isFormEnabled),
                  _buildTextField(label: 'UDISE Code', fieldName: 'udiseCode', enabled: isFormEnabled),
                  _buildTextField(label: 'Ration Card', fieldName: 'rationCard', enabled: isFormEnabled),
                  _buildTextField(label: 'Board Reg. No', fieldName: 'boardRegNo', enabled: isFormEnabled),
                  _buildDropdownField(label: 'House', fieldName: 'house', items: ['Red', 'Green', 'Blue', 'Yellow'], enabled: isFormEnabled),
                  _buildDropdownField(label: 'Discount Category', fieldName: 'discountCategory', items: ['None', 'Sibling', 'Staff'], enabled: isFormEnabled),
                  _buildTextField(label: 'PEN Number', fieldName: 'penNumber', enabled: isFormEnabled),
                  _buildTextField(label: 'Blood Group', fieldName: 'bloodGroup', enabled: isFormEnabled),
                ],
              ),
              const SizedBox(height: 24),
              if (isFormEnabled)
                Row(
                  children: [
                    _buildCheckbox(label: 'Send SMS', fieldName: 'sendSms', enabled: isFormEnabled),
                    _buildCheckbox(label: 'Send WhatsApp', fieldName: 'sendWhatsApp', enabled: isFormEnabled),
                    const Spacer(),
                    ElevatedButton.icon(
                      onPressed: _saveOrUpdateStudent,
                      icon: const Icon(Icons.save),
                      label: Text(widget.isEditMode ? 'Update Student' : 'Save Student'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: widget.isEditMode ? Colors.orange : Colors.green,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFormSection({required List<Widget> children, required bool enabled}) {
    return AbsorbPointer(
      absorbing: !enabled,
      child: Container(
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8.0),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              spreadRadius: 2,
              blurRadius: 5,
            ),
          ],
        ),
        child: Wrap(spacing: 16.0, runSpacing: 16.0, children: children),
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required String fieldName,
    TextInputType? keyboardType,
    required bool enabled,
  }) {
    return SizedBox(
      width: 220,
      child: TextFormField(
        initialValue: _formData[fieldName]?.toString(),
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          filled: true,
          fillColor: !enabled ? Colors.grey[200] : Colors.grey[100],
        ),
        keyboardType: keyboardType,
        onSaved: (value) => _formData[fieldName] = value,
        readOnly: !enabled,
      ),
    );
  }

  Widget _buildDropdownField({
    required String label,
    required String fieldName,
    required List<String> items,
    required bool enabled,
  }) {
    return SizedBox(
      width: 220,
      child: DropdownButtonFormField<String>(
        initialValue: _formData[fieldName],
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          filled: true,
          fillColor: !enabled ? Colors.grey[200] : Colors.grey[100],
        ),
        items: items.map((item) => DropdownMenuItem(value: item, child: Text(item))).toList(),
        onChanged: !enabled
            ? null
            : (value) {
                setState(() {
                  _formData[fieldName] = value;
                });
              },
        onSaved: (value) => _formData[fieldName] = value,
      ),
    );
  }

  Widget _buildChoiceChipGroup({
    required String label,
    required String fieldName,
    required List<String> options,
    required bool enabled,
  }) {
    return SizedBox(
      width: 220,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          Wrap(
            spacing: 8.0,
            children: options.map((option) {
              return ChoiceChip(
                label: Text(option),
                selected: _formData[fieldName] == option,
                onSelected: !enabled
                    ? null
                    : (selected) {
                        if (selected) {
                          setState(() {
                            _formData[fieldName] = option;
                          });
                        }
                      },
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildCheckboxGroup({
    required String label,
    required String fieldName,
    required List<String> options,
    required bool enabled,
  }) {
    final List<String> currentValues = _formData[fieldName] is List
        ? List<String>.from(_formData[fieldName])
        : [];

    return SizedBox(
      width: 440,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          Row(
            children: options.map((option) {
              return Row(
                children: [
                  Checkbox(
                    value: currentValues.contains(option),
                    onChanged: !enabled
                        ? null
                        : (value) {
                            setState(() {
                              if (value!) {
                                _formData[fieldName] = [...currentValues, option];
                              } else {
                                _formData[fieldName] = currentValues.where((v) => v != option).toList();
                              }
                            });
                          },
                  ),
                  Text(option),
                ],
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildDateField({
    required String label,
    required String fieldName,
    required bool enabled,
  }) {
    final DateTime? currentDate = _formData[fieldName];

    return SizedBox(
      width: 220,
      child: InkWell(
        onTap: !enabled
            ? null
            : () async {
                final date = await showDatePicker(
                  context: context,
                  initialDate: currentDate ?? DateTime.now(),
                  firstDate: DateTime(1900),
                  lastDate: DateTime.now(),
                );
                if (date != null) {
                  setState(() {
                    _formData[fieldName] = date;
                  });
                }
              },
        child: InputDecorator(
          decoration: InputDecoration(
            labelText: label,
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: !enabled ? Colors.grey[200] : Colors.grey[100],
            suffixIcon: const Icon(Icons.calendar_today),
          ),
          child: Text(
            currentDate != null ? DateFormat('yyyy-MM-dd').format(currentDate) : '',
          ),
        ),
      ),
    );
  }

  Widget _buildFileUploadField({
    required String label,
    required String fieldName,
    required bool enabled,
  }) {
    return SizedBox(
      width: 220,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ElevatedButton.icon(
            onPressed: !enabled ? null : () {},
            icon: const Icon(Icons.upload_file),
            label: const Text('Choose File'),
          ),
        ],
      ),
    );
  }

  Widget _buildCheckbox({
    required String label,
    required String fieldName,
    required bool enabled,
  }) {
    return Row(
      children: [
        Checkbox(
          value: _formData[fieldName] ?? false,
          onChanged: !enabled
              ? null
              : (value) {
                  setState(() {
                    _formData[fieldName] = value;
                  });
                },
        ),
        Text(label),
      ],
    );
  }
}
