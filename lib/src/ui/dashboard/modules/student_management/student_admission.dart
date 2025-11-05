import 'package:flutter/material.dart';

class StudentAdmission extends StatelessWidget {
  const StudentAdmission({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Student Admission",
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 16),
              _buildSectionTitle(context, "Personal Info"),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(child: _buildTextField("First Name")),
                  const SizedBox(width: 16),
                  Expanded(child: _buildTextField("Last Name")),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(child: _buildTextField("Date of Birth")),
                  const SizedBox(width: 16),
                  Expanded(child: _buildTextField("Gender")),
                ],
              ),
              const SizedBox(height: 8),
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.upload_file),
                label: const Text("Upload Photo"),
              ),
              const SizedBox(height: 16),
              _buildSectionTitle(context, "Academic Info"),
              const SizedBox(height: 8),
              _buildTextField("Previous School"),
              const SizedBox(height: 8),
              _buildTextField("Grade Applied For"),
              const SizedBox(height: 16),
              _buildSectionTitle(context, "Guardian Info"),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(child: _buildTextField("Guardian Name")),
                  const SizedBox(width: 16),
                  Expanded(child: _buildTextField("Guardian Contact")),
                ],
              ),
              const SizedBox(height: 8),
              _buildTextField("Address"),
              const SizedBox(height: 24),
              Center(
                child: ElevatedButton(
                  onPressed: () {},
                  child: const Text("Submit Application"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Text(title, style: Theme.of(context).textTheme.titleLarge);
  }

  Widget _buildTextField(String label) {
    return TextFormField(
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
    );
  }
}
