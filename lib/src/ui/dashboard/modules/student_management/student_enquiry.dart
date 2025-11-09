import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class StudentEnquiry extends StatefulWidget {
  const StudentEnquiry({super.key});

  @override
  State<StudentEnquiry> createState() => _StudentEnquiryState();
}

class _EnquiryEntry {
  final Map<String, TextEditingController> controllers = {
    'name': TextEditingController(),
    'parent_name': TextEditingController(),
    'contact': TextEditingController(),
  };
  String? selectedClass;
  String? gender;
  DateTime? enquiryDate;
  bool isSubmitted = false;

  _EnquiryEntry();

  void dispose() {
    for (var controller in controllers.values) {
      controller.dispose();
    }
  }
}

class _StudentEnquiryState extends State<StudentEnquiry> {
  final List<_EnquiryEntry> _enquiries = [];
  List<_EnquiryEntry> _filteredEnquiries = [];
  bool _isAddingNewEnquiry = false;
  bool _isEditing = false;
  int? _editingIndex;
  final TextEditingController _searchController = TextEditingController();

  final List<FocusNode> _focusNodes = List.generate(3, (_) => FocusNode());

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_filterEnquiries);
  }

  @override
  void dispose() {
    for (var entry in _enquiries) {
      entry.dispose();
    }
    for (var node in _focusNodes) {
      node.dispose();
    }
    _searchController.dispose();
    super.dispose();
  }

  void _filterEnquiries() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredEnquiries = _enquiries.where((enquiry) {
        final name = enquiry.controllers['name']!.text.toLowerCase();
        final parentName = enquiry.controllers['parent_name']!.text
            .toLowerCase();
        final contact = enquiry.controllers['contact']!.text.toLowerCase();
        return name.contains(query) ||
            parentName.contains(query) ||
            contact.contains(query);
      }).toList();
    });
  }

  void _addNewEnquiry() {
    if (_isAddingNewEnquiry || _isEditing) return;
    setState(() {
      _isAddingNewEnquiry = true;
      _enquiries.insert(0, _EnquiryEntry());
      _filterEnquiries();
    });
    _focusNodes[0].requestFocus();
  }

  void _deleteEnquiry(int index) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Confirm Deletion'),
          content: const Text('Are you sure you want to delete this enquiry?'),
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
                final entry = _enquiries[index];
                final bool wasAddingNew = !entry.isSubmitted;

                entry.dispose();
                setState(() {
                  _enquiries.removeAt(index);
                  if (wasAddingNew) {
                    _isAddingNewEnquiry = false;
                  } else if (_editingIndex == index) {
                    _isEditing = false;
                    _editingIndex = null;
                  }
                  _filterEnquiries();
                });
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  void _editEnquiry(int index) {
    setState(() {
      _isEditing = true;
      _editingIndex = index;
      final entry = _enquiries.removeAt(index);
      entry.isSubmitted = false;
      _enquiries.insert(0, entry);
      _focusNodes[0].requestFocus();
    });
  }

  void _updateEnquiry(int index) {
    if (!mounted) return;

    final entry = _enquiries[index];
    bool allFieldsValid = true;

    entry.controllers.forEach((key, controller) {
      if (controller.text.trim().isEmpty) {
        allFieldsValid = false;
      }
    });

    if (entry.selectedClass == null || entry.gender == null) {
      allFieldsValid = false;
    }

    if (!allFieldsValid) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please fill all fields.')));
      return;
    }

    final contactNumber = entry.controllers['contact']!.text;
    if (contactNumber.length != 10 || contactNumber.startsWith('0')) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Invalid contact number.')));
      return;
    }

    entry.controllers.forEach((key, controller) {
      if (key != 'contact') {
        controller.text = _toCamelCase(controller.text);
      }
    });

    entry.enquiryDate = DateTime.now();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Enquiry for ${entry.controllers['name']!.text} updated.',
        ),
      ),
    );

    setState(() {
      entry.isSubmitted = true;
      final updatedEntry = _enquiries.removeAt(index);
      _enquiries.add(updatedEntry);

      if (_isAddingNewEnquiry) {
        _isAddingNewEnquiry = false;
      }
      if (_isEditing) {
        _isEditing = false;
        _editingIndex = null;
      }

      _filterEnquiries();
    });
  }

  String _toCamelCase(String text) {
    if (text.isEmpty) return '';
    return text
        .split(' ')
        .map((word) {
          if (word.isEmpty) return '';
          return word[0].toUpperCase() + word.substring(1).toLowerCase();
        })
        .join(' ');
  }

  @override
  Widget build(BuildContext context) {
    return KeyboardListener(
      focusNode: FocusNode(),
      onKeyEvent: (KeyEvent event) {
        if (event is KeyDownEvent &&
            (event.logicalKey == LogicalKeyboardKey.arrowRight ||
                event.logicalKey == LogicalKeyboardKey.arrowLeft)) {
          if (HardwareKeyboard.instance.isControlPressed) {
            int focusedIndex = -1;
            for (int i = 0; i < _focusNodes.length; i++) {
              if (_focusNodes[i].hasFocus) {
                focusedIndex = i;
                break;
              }
            }

            if (focusedIndex != -1) {
              if (event.logicalKey == LogicalKeyboardKey.arrowRight) {
                final nextFocusIndex = (focusedIndex + 1) % _focusNodes.length;
                _focusNodes[nextFocusIndex].requestFocus();
              } else if (event.logicalKey == LogicalKeyboardKey.arrowLeft) {
                final previousFocusIndex =
                    (focusedIndex - 1 + _focusNodes.length) %
                    _focusNodes.length;
                _focusNodes[previousFocusIndex].requestFocus();
              }
            }
          }
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF7F8FA),
        body: Padding(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
          child: Column(
            children: [
              _buildHeader(),
              const SizedBox(height: 20),
              Expanded(
                child: _enquiries.isEmpty
                    ? _buildEmptyState()
                    : _buildDataTable(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Student Enquiry',
          style: GoogleFonts.poppins(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF333333),
          ),
        ),
        Row(
          children: [
            SizedBox(
              width: 250,
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Search by name, parent, or contact...',
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 0,
                  ),
                ),
                style: GoogleFonts.poppins(fontSize: 13),
              ),
            ),
            const SizedBox(width: 16),
            ElevatedButton.icon(
              onPressed: _isAddingNewEnquiry || _isEditing
                  ? null
                  : _addNewEnquiry,
              icon: const Icon(Icons.add, size: 16, color: Colors.white),
              label: Text(
                'New Enquiry',
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                  fontSize: 13,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: _isAddingNewEnquiry || _isEditing
                    ? Colors.grey
                    : const Color(0xFF007A7A),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                elevation: 2,
                shadowColor: const Color(0xFF007A7A).withAlpha(77),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDataTable() {
    final enquiriesToShow = _searchController.text.isEmpty
        ? _enquiries
        : _filteredEnquiries;
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(10),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          headingRowHeight: 48,
          dataRowMinHeight: 48,
          dataRowMaxHeight: 52,
          columnSpacing: 25,
          headingTextStyle: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            color: const Color(0xFF333333),
            fontSize: 13,
          ),
          dataRowColor: WidgetStateProperty.all(Colors.white),
          columns: const [
            DataColumn(label: Text('S.L')),
            DataColumn(label: Text('Name')),
            DataColumn(label: Text('Parent Name')),
            DataColumn(label: Text('Contact')),
            DataColumn(label: Text('Class')),
            DataColumn(label: Text('Gender')),
            DataColumn(label: Text('Enquiry Date')),
            DataColumn(label: Text('Actions')),
          ],
          rows: enquiriesToShow.asMap().entries.map((entry) {
            final originalIndex = _enquiries.indexOf(entry.value);
            return _buildDataRow(originalIndex, entry.value);
          }).toList(),
        ),
      ),
    );
  }

  DataRow _buildDataRow(int index, _EnquiryEntry enquiryData) {
    final isSubmitted = enquiryData.isSubmitted;
    return DataRow(
      cells: [
        DataCell(
          Text(
            isSubmitted
                ? '${_enquiries.where((e) => e.isSubmitted).toList().indexOf(enquiryData) + 1}'
                : '*',
          ),
        ),
        isSubmitted
            ? _buildReadOnlyCell(enquiryData.controllers['name']!.text)
            : _buildEditableCell(
                enquiryData.controllers['name']!,
                _focusNodes[0],
              ),
        isSubmitted
            ? _buildReadOnlyCell(enquiryData.controllers['parent_name']!.text)
            : _buildEditableCell(
                enquiryData.controllers['parent_name']!,
                _focusNodes[1],
              ),
        isSubmitted
            ? _buildReadOnlyCell(enquiryData.controllers['contact']!.text)
            : _buildEditableCell(
                enquiryData.controllers['contact']!,
                _focusNodes[2],
              ),
        isSubmitted
            ? _buildReadOnlyCell(enquiryData.selectedClass ?? '')
            : DataCell(_buildClassDropdown(enquiryData)),
        isSubmitted
            ? _buildReadOnlyCell(enquiryData.gender ?? '')
            : DataCell(_buildGenderDropdown(enquiryData)),
        DataCell(
          Text(
            enquiryData.enquiryDate == null
                ? (isSubmitted
                      ? DateFormat('dd/MM/yyyy').format(DateTime.now())
                      : 'Not Set')
                : DateFormat('dd/MM/yyyy').format(enquiryData.enquiryDate!),
          ),
        ),
        DataCell(
          Row(
            children: [
              if (isSubmitted)
                IconButton(
                  icon: const Icon(Icons.edit, size: 20),
                  color: Colors.blue.shade600,
                  onPressed: _isAddingNewEnquiry || _isEditing
                      ? null
                      : () => _editEnquiry(index),
                  tooltip: 'Edit',
                  splashRadius: 20,
                )
              else
                IconButton(
                  icon: const Icon(Icons.check_circle_outline, size: 20),
                  color: Colors.green.shade600,
                  onPressed: () => _updateEnquiry(index),
                  tooltip: 'Update',
                  splashRadius: 20,
                ),
              IconButton(
                icon: const Icon(Icons.delete_outline, size: 20),
                color: Colors.red.shade600,
                onPressed: () => _deleteEnquiry(index),
                tooltip: 'Delete',
                splashRadius: 20,
              ),
            ],
          ),
        ),
      ],
    );
  }

  DataCell _buildEditableCell(
    TextEditingController controller,
    FocusNode focusNode,
  ) {
    return DataCell(
      SizedBox(
        width: 120,
        child: TextFormField(
          controller: controller,
          focusNode: focusNode,
          style: GoogleFonts.poppins(
            fontSize: 13,
            color: const Color(0xFF4A5568),
          ),
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(horizontal: 10),
            filled: true,
            fillColor: const Color(0xFFEFF1F3),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
              borderSide: const BorderSide(
                color: Color(0xFF007A7A),
                width: 1.5,
              ),
            ),
          ),
        ),
      ),
    );
  }

  DataCell _buildReadOnlyCell(String text) {
    return DataCell(
      Container(
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Text(
          text,
          style: GoogleFonts.poppins(
            fontSize: 13,
            color: const Color(0xFF4A5568),
          ),
        ),
      ),
    );
  }

  Widget _buildClassDropdown(_EnquiryEntry entry) {
    return DropdownButton<String>(
      value: entry.selectedClass,
      hint: const Text('Select Class'),
      items:
          <String>[
            'Nursery',
            'LKG',
            'UKG',
            '1st',
            '2nd',
            '3rd',
            '4th',
            '5th',
            '6th',
            '7th',
            '8th',
            '9th',
            '10th',
            '11th',
            '12th',
          ].map<DropdownMenuItem<String>>((String value) {
            return DropdownMenuItem<String>(value: value, child: Text(value));
          }).toList(),
      onChanged: (String? newValue) {
        setState(() {
          entry.selectedClass = newValue;
        });
      },
    );
  }

  Widget _buildGenderDropdown(_EnquiryEntry entry) {
    return DropdownButton<String>(
      value: entry.gender,
      hint: const Text('Select Gender'),
      items: <String>['Male', 'Female', 'Transgender']
          .map<DropdownMenuItem<String>>((String value) {
            return DropdownMenuItem<String>(value: value, child: Text(value));
          })
          .toList(),
      onChanged: (String? newValue) {
        setState(() {
          entry.gender = newValue;
        });
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.edit_note_rounded, size: 80, color: Colors.grey.shade300),
          const SizedBox(height: 20),
          Text(
            'No Enquiries Yet',
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Click "New Enquiry" to add the first one.',
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: Colors.grey.shade400,
            ),
          ),
        ],
      ),
    );
  }
}
