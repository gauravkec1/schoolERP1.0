import 'package:flutter/material.dart';

class StudentAdmissionForm extends StatefulWidget {
  const StudentAdmissionForm({super.key});

  @override
  State<StudentAdmissionForm> createState() => _StudentAdmissionFormState();
}

class _StudentAdmissionFormState extends State<StudentAdmissionForm> {
  final _formKey = GlobalKey<FormState>();

  // Form field values
  String? _name;
  String? _admissionNo;
  String? _rollNo;
  String? _class;
  String? _section;
  String? _gender;
  DateTime? _dob;
  String? _religion;
  String? _category;
  String? _address1;
  String? _address2;
  String? _city;
  String? _contactNo;
  String? _email;
  String? _fatherName;
  String? _fatherOccupation;
  String? _fatherQualification;
  DateTime? _fatherDob;
  String? _fatherAadhaar;
  String? _fatherMobile;
  String? _motherName;
  String? _motherOccupation;
  String? _motherQualification;
  DateTime? _motherDob;
  String? _motherAadhaar;
  String? _motherMobile;
  String? _bankAccountNo;
  String? _ifscCode;
  String? _lastSchoolName;
  String? _lastExamName;
  String? _result;
  String? _boardName;
  DateTime? _admissionDate;
  String? _registrationNo;
  String? _oldBalance;
  String? _rteStudent;
  String? _rteAdmissionBase;
  String? _discountCategory;
  String? _bloodGroup;
  String? _vehicleTransport;
  String? _udiseCode;
  String? _samagraId;
  String? _penNumber;
  String? _boardRegNo;
  String? _certificateNo;
  bool _sendSms = false;
  bool _sendWhatsApp = false;

  final List<bool> _isExpanded = [true, false, false, false];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff9f9f9),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'New Student Admission',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8.0),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withAlpha(25),
                      spreadRadius: 1,
                      blurRadius: 5,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: ExpansionPanelList(
                  expansionCallback: (int index, bool isExpanded) {
                    setState(() {
                      _isExpanded[index] = !isExpanded;
                    });
                  },
                  children: [
                    _buildExpansionPanel(
                      title: 'Student Information',
                      isExpanded: _isExpanded[0],
                      child: _buildStudentInfoSection(),
                    ),
                    _buildExpansionPanel(
                      title: 'Parent Information',
                      isExpanded: _isExpanded[1],
                      child: _buildParentInfoSection(),
                    ),
                    _buildExpansionPanel(
                      title: 'Previous School Information',
                      isExpanded: _isExpanded[2],
                      child: _buildPreviousSchoolInfoSection(),
                    ),
                    _buildExpansionPanel(
                      title: 'Other Information',
                      isExpanded: _isExpanded[3],
                      child: _buildOtherInfoSection(),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              _buildButtons(),
            ],
          ),
        ),
      ),
    );
  }

  ExpansionPanel _buildExpansionPanel(
      {required String title,
      required bool isExpanded,
      required Widget child}) {
    return ExpansionPanel(
      headerBuilder: (BuildContext context, bool isExpanded) {
        return ListTile(
          title: Text(title,
              style: const TextStyle(fontWeight: FontWeight.bold)),
        );
      },
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: child,
      ),
      isExpanded: isExpanded,
    );
  }

  Widget _buildStudentInfoSection() {
    return Wrap(
      spacing: 16.0,
      runSpacing: 16.0,
      children: [
        _buildTextField(label: 'Full Name', onSaved: (value) => _name = value),
        _buildTextField(label: 'Admission No', onSaved: (value) => _admissionNo = value),
        _buildTextField(label: 'Roll No', onSaved: (value) => _rollNo = value),
        _buildDropdownField(label: 'Class', items: ['1', '2', '3', '4', '5', '6', '7', '8', '9', '10', '11', '12'], onSaved: (value) => _class = value),
        _buildDropdownField(label: 'Section', items: ['A', 'B', 'C', 'None'], onSaved: (value) => _section = value),
        _buildRadioGroup(label: 'Gender', options: ['Male', 'Female', 'Other'], onSaved: (value) => _gender = value),
        _buildDateField(label: 'Date of Birth', onSaved: (value) => _dob = value),
        _buildDropdownField(label: 'Religion', items: ['Hinduism', 'Islam', 'Christianity', 'Sikhism', 'Buddhism', 'Jainism', 'Other'], onSaved: (value) => _religion = value),
        _buildDropdownField(label: 'Category', items: ['General', 'OBC', 'SC', 'ST'], onSaved: (value) => _category = value),
        _buildTextField(label: 'Address Line 1', onSaved: (value) => _address1 = value),
        _buildTextField(label: 'Address Line 2', onSaved: (value) => _address2 = value),
        _buildTextField(label: 'City', onSaved: (value) => _city = value),
        _buildTextField(label: 'Contact Number', onSaved: (value) => _contactNo = value, keyboardType: TextInputType.phone),
        _buildTextField(label: 'Email', onSaved: (value) => _email = value, keyboardType: TextInputType.emailAddress),
        _buildPhotoUploadField(),
      ],
    );
  }

  Widget _buildParentInfoSection() {
    return Wrap(
      spacing: 16.0,
      runSpacing: 16.0,
      children: [
        _buildTextField(label: "Father's Name", onSaved: (value) => _fatherName = value),
        _buildTextField(label: "Father's Occupation", onSaved: (value) => _fatherOccupation = value),
        _buildTextField(label: "Father's Qualification", onSaved: (value) => _fatherQualification = value),
        _buildDateField(label: "Father's DOB", onSaved: (value) => _fatherDob = value),
        _buildTextField(label: "Father's Aadhaar No", onSaved: (value) => _fatherAadhaar = value),
        _buildTextField(label: "Father's Mobile No", onSaved: (value) => _fatherMobile = value, keyboardType: TextInputType.phone),
        _buildTextField(label: "Mother's Name", onSaved: (value) => _motherName = value),
        _buildTextField(label: "Mother's Occupation", onSaved: (value) => _motherOccupation = value),
        _buildTextField(label: "Mother's Qualification", onSaved: (value) => _motherQualification = value),
        _buildDateField(label: "Mother's DOB", onSaved: (value) => _motherDob = value),
        _buildTextField(label: "Mother's Aadhaar No", onSaved: (value) => _motherAadhaar = value),
        _buildTextField(label: "Mother's Mobile No", onSaved: (value) => _motherMobile = value, keyboardType: TextInputType.phone),
        _buildTextField(label: 'Bank Account No', onSaved: (value) => _bankAccountNo = value),
        _buildTextField(label: 'IFSC Code', onSaved: (value) => _ifscCode = value),
      ],
    );
  }

  Widget _buildPreviousSchoolInfoSection() {
    return Wrap(
      spacing: 16.0,
      runSpacing: 16.0,
      children: [
        _buildTextField(label: 'Last School Name', onSaved: (value) => _lastSchoolName = value),
        _buildTextField(label: 'Last Exam Name', onSaved: (value) => _lastExamName = value),
        _buildTextField(label: 'Result (in %)', onSaved: (value) => _result = value),
        _buildTextField(label: 'Board Name', onSaved: (value) => _boardName = value),
      ],
    );
  }

  Widget _buildOtherInfoSection() {
    return Wrap(
      spacing: 16.0,
      runSpacing: 16.0,
      children: [
        _buildDateField(label: 'Admission Date', onSaved: (value) => _admissionDate = value),
        _buildTextField(label: 'Registration No.', onSaved: (value) => _registrationNo = value),
        _buildTextField(label: 'Old Balance', onSaved: (value) => _oldBalance = value, keyboardType: TextInputType.number),
        _buildRadioGroup(label: 'RTE Student', options: ['Yes', 'No'], onSaved: (value) => _rteStudent = value),
        _buildRadioGroup(label: 'RTE Admission Base', options: ['None', 'BPL', 'Caste'], onSaved: (value) => _rteAdmissionBase = value),
        _buildDropdownField(label: 'Discount Category', items: ['None', 'Staff Ward', 'Sibling'], onSaved: (value) => _discountCategory = value),
        _buildDropdownField(label: 'Blood Group', items: ['A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'], onSaved: (value) => _bloodGroup = value),
        _buildDropdownField(label: 'Vehicle / Transport', items: ['None', 'Bus', 'Van'], onSaved: (value) => _vehicleTransport = value),
        _buildTextField(label: 'UDISE Code', onSaved: (value) => _udiseCode = value),
        _buildTextField(label: 'Samagra ID', onSaved: (value) => _samagraId = value),
        _buildTextField(label: 'PEN Number', onSaved: (value) => _penNumber = value),
        _buildTextField(label: 'Board Reg. No.', onSaved: (value) => _boardRegNo = value),
        _buildTextField(label: 'Certificate No.', onSaved: (value) => _certificateNo = value),
        _buildCheckbox(label: 'Send SMS', value: _sendSms, onChanged: (value) => setState(() => _sendSms = value!)),
        _buildCheckbox(label: 'Send WhatsApp', value: _sendWhatsApp, onChanged: (value) => setState(() => _sendWhatsApp = value!)),
      ],
    );
  }

  Widget _buildTextField(
      {required String label,
      required FormFieldSetter<String> onSaved,
      TextInputType? keyboardType}) {
    return SizedBox(
      width: 250,
      child: TextFormField(
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0)),
          filled: true,
          fillColor: Colors.white,
        ),
        onSaved: onSaved,
        keyboardType: keyboardType,
      ),
    );
  }

  Widget _buildDropdownField({
    required String label,
    required List<String> items,
    required FormFieldSetter<String> onSaved,
  }) {
    return SizedBox(
      width: 250,
      child: DropdownButtonFormField<String>(
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0)),
          filled: true,
          fillColor: Colors.white,
        ),
        items: items
            .map((item) => DropdownMenuItem(value: item, child: Text(item)))
            .toList(),
        onChanged: (value) {},
        onSaved: onSaved,
      ),
    );
  }

  Widget _buildRadioGroup({
    required String label,
    required List<String> options,
    required FormFieldSetter<String> onSaved,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        Row(
          children: options
              .map((option) => Row(
                    children: [
                      Radio<String>(
                        value: option,
                        groupValue: _gender,
                        onChanged: (String? value) {
                          setState(() {
                            _gender = value;
                          });
                        },
                      ),
                      Text(option),
                    ],
                  ))
              .toList(),
        ),
      ],
    );
  }

  Widget _buildDateField({
    required String label,
    required FormFieldSetter<DateTime> onSaved,
  }) {
    return SizedBox(
      width: 250,
      child: InkWell(
        onTap: () async {
          final date = await showDatePicker(
            context: context,
            initialDate: DateTime.now(),
            firstDate: DateTime(1900),
            lastDate: DateTime(2100),
          );
          if (date != null) {
            onSaved(date);
          }
        },
        child: InputDecorator(
          decoration: InputDecoration(
            labelText: label,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0)),
            filled: true,
            fillColor: Colors.white,
            suffixIcon: const Icon(Icons.calendar_today),
          ),
          child: const Text(''),
        ),
      ),
    );
  }

  Widget _buildPhotoUploadField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Photo Upload', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Row(
          children: [
            ElevatedButton(
              onPressed: () {},
              child: const Text('Choose File'),
            ),
            const SizedBox(width: 10),
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: const Center(child: Text('Preview')),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCheckbox({
    required String label,
    required bool value,
    required ValueChanged<bool?> onChanged,
  }) {
    return Row(
      children: [
        Checkbox(value: value, onChanged: onChanged),
        Text(label),
      ],
    );
  }

  Widget _buildButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        ElevatedButton(
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              _formKey.currentState!.save();
              // Handle save logic
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
          ),
          child: const Text('✅ Save Student'),
        ),
        const SizedBox(width: 10),
        ElevatedButton(
          onPressed: () {
            // Handle view all admissions logic
          },
          child: const Text('📄 View All Admissions'),
        ),
        const SizedBox(width: 10),
        ElevatedButton(
          onPressed: () {
            _formKey.currentState!.reset();
          },
          child: const Text('🔁 Reset Form'),
        ),
      ],
    );
  }
}
