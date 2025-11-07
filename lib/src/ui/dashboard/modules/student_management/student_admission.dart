
import 'dart:io';

import 'package:flutter/material.dart' hide RadioGroup;
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:toastification/toastification.dart';
import 'package:myapp/src/ui/dashboard/modules/radio_group.dart';

class StudentAdmission extends StatefulWidget {
  const StudentAdmission({super.key});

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
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'New Student Admission',
                  style: GoogleFonts.inter(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF333333),
                  ),
                ),
                const SizedBox(height: 20),
                _buildFormFields(),
                const SizedBox(height: 20),
                Align(
                  alignment: Alignment.centerRight,
                  child: ElevatedButton(
                    onPressed: _submitForm,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF27AE60),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 30, vertical: 20),
                    ),
                    child: Text('Save Student',
                        style: GoogleFonts.inter(
                            fontWeight: FontWeight.w600, fontSize: 16)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFormFields() {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            spreadRadius: 1,
            blurRadius: 10,
          )
        ],
      ),
      child: Wrap(
        spacing: 16.0,
        runSpacing: 16.0,
        children: [
          // Row 1
          _buildTextField('Name', _studentNameController, validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter a student name';
            }
            if (!RegExp(r'^[a-zA-Z ]*$').hasMatch(value)) {
              return 'Only letters and spaces are allowed';
            }
            return null;
          }),
          _buildDropdown(
              'Class',
              _selectedClass,
              [
                'Nursery', 'LKG', 'UKG', '1', '2', '3', '4', '5', '6', '7', '8', '9', '10'
              ],
              (val) => setState(() => _selectedClass = val), 'Please select a class'),
          _buildDropdown('Section', _selectedSection, ['A', 'B', 'C', 'None'],
              (val) => setState(() => _selectedSection = val), 'Please select a section'),
          _buildDropdown(
              'Transport',
              _selectedTransport,
              ['None', 'Bus Service', 'Van Service'],
              (val) => setState(() => _selectedTransport = val),
              'Please select transport'),
          
          _buildTextField('Address1', _address1Controller),
          _buildTextField('Address2', _address2Controller),
          _buildTextField('City', _cityController),
          _buildTextField('Mobile', _contactNumberController,
              validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter a contact number';
            }
            if (!RegExp(r'^[1-9][0-9]{9}$').hasMatch(value)) {
              return 'Enter a valid 10-digit number';
            }
            return null;
          }),
          
          _buildGenderRadio(),
          _buildDateField('Date of Birth', _dobController),
          _buildDropdown(
              'Religion',
              _selectedReligion,
              ['Hindu', 'Muslim', 'Christian', 'Sikh', 'Other'],
              (val) => setState(() => _selectedReligion = val),
              'Please select a religion'),
          _buildDropdown('Caste', _selectedGeneral, ['General', 'OBC', 'SC', 'ST'],
              (val) => setState(() => _selectedGeneral = val), 'Please select a caste'),
          
          _buildDropdown('Vehicle', _selectedVehicle, ['None', 'Bus', 'Van'],
              (val) => setState(() => _selectedVehicle = val), 'Please select a vehicle'),
          _buildDateField('Adm.Date', _admissionDateController),
          _buildTextField('Reg. No.', _regNoController),
          _buildPhotoField(),
          
          _buildReceivedDocs(),
          _buildDropdown('Session', _selectedSession, ['2024-25', '2025-26'],
              (val) => setState(() => _selectedSession = val), 'Please select a session'),
          
          const _FormSectionHeader(title: 'Last School Details'),
          _buildTextField('Last School', _lastSchoolController),
          _buildTextField('Last Exam', _lastExamController),
          _buildTextField('Exam Result', _examResultController),
          _buildTextField('Mark (%)', _markController),
          _buildTextField('Board', _boardController),
          _buildTextField('Aadhar No.', _aadhaarNoController),

          const _FormSectionHeader(title: 'Father Details'),
          _buildTextField('Father\'s Name', _fatherNameController),
          _buildTextField('Mobile', _fatherMobileController),
          _buildTextField('Qualification', _fatherQualificationController),
          _buildTextField('E-Mail', _emailController),
          _buildTextField('Old Balance', _oldBalanceController),
          _buildTextField('Occupation', _fatherOccupationController),
          _buildDateField('Father\'s DOB', _fatherDobController),
          _buildTextField('Father\'s Adhar', _fatherAadhaarController),

          const _FormSectionHeader(title: 'Mother Details'),
          _buildTextField('Mother\'s Name', _motherNameController),
          _buildTextField('Mobile', _motherMobileController),
          _buildTextField('Qualification', _motherQualificationController),
          _buildTextField('Occupation', _motherOccupationController),
          _buildDateField('Mother\'s DOB', _motherDobController),
          _buildTextField('Mother\'s Adhar', _motherAadhaarController),

          const _FormSectionHeader(title: 'Other Details'),
          _buildTextField('Samagra ID', _samagraIdController),
          _buildTextField('Bank A/c No', _bankAcNoController),
          _buildTextField('IFSC Code', _ifscCodeController),
          _buildRteDetails(),
          _buildTextField('UDISE Code', _udiseCodeController),
          _buildTextField('Ration Card', _rationCardNoController),
          _buildTextField('Board Reg. No', _boardRegNoController),
          _buildTextField('PEN Number', _penNumberController),
          _buildTextField('Blood Group', _bloodGroupController),
          _buildDropdown('House', _selectedHouse, ['None', 'Red', 'Green', 'Blue', 'Yellow'], (val) => setState(() => _selectedHouse = val), null),
          _buildDropdown('Discount Category', _selectedDiscountCategory, ['None', 'Sibling', 'Staff Child'], (val) => setState(() => _selectedDiscountCategory = val), null),
        ],
      ),
    );
  }

  Widget _buildResponsiveWrapper({required Widget child}) {
      return LayoutBuilder(
        builder: (context, constraints) {
          double width = 180; 
          if (constraints.maxWidth > 800) {
            width = (constraints.maxWidth / 4) - 20;
          } else if (constraints.maxWidth > 500) {
            width = (constraints.maxWidth / 2) - 20;
          }
          return SizedBox(width: width, child: child);
        },
      );
  }

  Widget _buildTextField(String label, TextEditingController controller,
      {FormFieldValidator<String>? validator}) {
    return _buildResponsiveWrapper(
      child: TextFormField(
        controller: controller,
        decoration: _inputDecoration(label),
        validator: validator,
      ),
    );
  }

  Widget _buildDropdown(String label, String? value, List<String> items,
      ValueChanged<String?> onChanged, String? validationMessage) {
    return _buildResponsiveWrapper(
      child: DropdownButtonFormField<String>(
        value: value,
        hint: Text(label),
        isExpanded: true,
        decoration: _inputDecoration(label),
        items: items.map((String value) {
          return DropdownMenuItem<String>(value: value, child: Text(value, overflow: TextOverflow.ellipsis));
        }).toList(),
        onChanged: onChanged,
        validator: validationMessage != null ? (val) => val == null ? validationMessage : null : null,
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
            onPressed: () => _selectDate(context, controller),
            tooltip: 'Select Date',
          ),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Please enter a date';
          }
          try {
            DateFormat('dd-MMM-yyyy').parseStrict(value);
          } catch (e) {
            return 'Invalid format (dd-MMM-yyyy)';
          }
          return null;
        },
      ),
    );
  }

  Widget _buildGenderRadio() {
    return _buildResponsiveWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 4),
            child: Text('Gender:', style: GoogleFonts.inter(fontSize: 12, color: Colors.grey.shade700)),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade400),
              borderRadius: BorderRadius.circular(5),
            ),
            child: RadioGroup<String>(
              groupValue: _selectedGender,
              values: const ['Boy', 'Girl'],
              labels: const ['Boy', 'Girl'],
              onChanged: (val) => setState(() => _selectedGender = val!),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPhotoField() {
    return _buildResponsiveWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 4),
            child: Text('Photo:', style: GoogleFonts.inter(fontSize: 12, color: Colors.grey.shade700)),
          ),
          ElevatedButton.icon(
            onPressed: _pickImage,
            icon: const Icon(Icons.upload_file),
            label: const Text('Choose File'),
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 48),
              textStyle: GoogleFonts.inter(),
            ),
          ),
          const SizedBox(height: 4),
          if (_imageFile != null)
            Image.file(
              _imageFile!,
              height: 100,
              width: 100,
              fit: BoxFit.cover,
            )
          else
            Text('No file chosen', style: GoogleFonts.inter(fontSize: 12, fontStyle: FontStyle.italic)),
        ],
      ),
    );
  }

  Widget _buildReceivedDocs() {
    return _buildResponsiveWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 4),
            child: Text('Documents Received:', style: GoogleFonts.inter(fontSize: 12, color: Colors.grey.shade700)),
          ),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade400),
              borderRadius: BorderRadius.circular(5),
            ),
            child: Wrap(
              spacing: 8.0,
              runSpacing: 0.0,
              children: [
                _buildDocCheckbox('TC', _tcReceived, (bool? val) => setState(() => _tcReceived = val ?? false)),
                _buildDocCheckbox('Char. Cert', _charCertReceived, (bool? val) => setState(() => _charCertReceived = val ?? false)),
                _buildDocCheckbox('Report Card', _reportCardReceived, (bool? val) => setState(() => _reportCardReceived = val ?? false)),
                _buildDocCheckbox('DOB Cert', _dobCertReceived, (bool? val) => setState(() => _dobCertReceived = val ?? false)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDocCheckbox(
      String title, bool value, ValueChanged<bool?> onChanged) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Checkbox(
          value: value, 
          onChanged: onChanged,
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          visualDensity: VisualDensity.compact,
        ),
        Text(title, style: GoogleFonts.inter(fontSize: 14)),
      ],
    );
  }

  Widget _buildRteDetails() {
    return _buildResponsiveWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 4),
            child: Text('RTE Details:', style: GoogleFonts.inter(fontSize: 12, color: Colors.grey.shade700)),
          ),
          Container(
             padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade400),
              borderRadius: BorderRadius.circular(5),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Text('RTE Student:', style: GoogleFonts.inter(fontSize: 14)),
                    RadioGroup<String>(
                      groupValue: _selectedRteStudent,
                      values: const ['No', 'Yes'],
                      labels: const ['No', 'Yes'],
                      onChanged: (val) => setState(() => _selectedRteStudent = val!),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Text('RTE Base:', style: GoogleFonts.inter(fontSize: 14)),
                     RadioGroup<String>(
                      groupValue: _selectedRteAdmissionBase,
                      values: const ['NA', 'BPL', 'Cast'],
                      labels: const ['NA', 'BPL', 'Cast'],
                      onChanged: (val) => setState(() => _selectedRteAdmissionBase = val!),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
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

class _FormSectionHeader extends StatelessWidget {
  final String title;
  const _FormSectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          Text(title, style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.blue.shade800)),
          const Divider(),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
