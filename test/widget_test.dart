
// Changelog:
// - [Test] Re-created widget test for student admission form validation (name, contact, DOB).
// - [Test] Re-created widget test to verify correct search result ordering.
// - [Test] Re-created widget test to confirm the status dropdown updates the UI state correctly.
// - [Test] Re-created integration-style widget test to ensure the Add Student drawer renders without overflow.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/src/ui/dashboard/modules/student_management/student_admission.dart';
import 'package:myapp/src/ui/dashboard/modules/student_management/student_database.dart';

void main() {
  group('Student Admission Form Tests', () {
    testWidgets('Form validation fails for empty required fields', (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(home: StudentAdmission()));

      await tester.tap(find.text('Save Student'));
      await tester.pump();

      expect(find.text('Please enter a student name'), findsOneWidget);
      expect(find.text('Please select a class'), findsOneWidget);
      expect(find.text('Please select a section'), findsOneWidget);
    });

    testWidgets('Contact number validation works', (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(home: StudentAdmission()));

      await tester.enterText(find.widgetWithText(TextFormField, 'Name'), 'Test Student');
      await tester.enterText(find.widgetWithText(TextFormField, 'Mobile'), '123');
      await tester.tap(find.text('Save Student'));
      await tester.pump();

      expect(find.text('Enter a valid 10-digit number'), findsOneWidget);

      await tester.enterText(find.widgetWithText(TextFormField, 'Mobile'), '9876543210');
      await tester.tap(find.text('Save Student'));
      await tester.pump();
      expect(find.text('Enter a valid 10-digit number'), findsNothing);
    });

     testWidgets('DOB validation works', (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(home: StudentAdmission()));

      await tester.enterText(find.widgetWithText(TextFormField, 'Date of Birth'), 'invalid-date');
      await tester.tap(find.text('Save Student'));
      await tester.pump();

      expect(find.text('Invalid format (dd-MMM-yyyy)'), findsOneWidget);

      await tester.enterText(find.widgetWithText(TextFormField, 'Date of Birth'), '01-Jan-2010');
      await tester.tap(find.text('Save Student'));
      await tester.pump();
      expect(find.text('Invalid format (dd-MMM-yyyy)'), findsNothing);
    });
  });

  group('Student Database Page Tests', () {

    Future<void> pumpStudentDatabase(WidgetTester tester, Size size) async {
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1.0;
        await tester.pumpWidget(const MaterialApp(home: StudentDatabase()));
    }

    testWidgets('Search sorts results correctly (exact > startsWith > contains)', (WidgetTester tester) async {
      await pumpStudentDatabase(tester, const Size(1920, 1080));

      // Exact match
      await tester.enterText(find.byType(TextField).first, 'Jane Smith');
      await tester.pumpAndSettle(const Duration(milliseconds: 400)); // Debounce
      var studentNames = tester.widgetList<Text>(find.descendant(of: find.byType(DataTable), matching: find.byType(Text)));
      expect(studentNames.firstWhere((txt) => txt.data == 'Jane Smith', orElse: () => const Text('')).data, 'Jane Smith');
      
      // StartsWith match
      await tester.enterText(find.byType(TextField).first, 'John');
      await tester.pumpAndSettle(const Duration(milliseconds: 400));
      studentNames = tester.widgetList<Text>(find.descendant(of: find.byType(DataTable), matching: find.byType(Text)));
      final johnIndex = studentNames.indexWhere((txt) => txt.data == 'John Doe');
      final johnnyIndex = studentNames.indexWhere((txt) => txt.data == 'Johnny');
      expect(johnIndex, lessThan(johnnyIndex));

      // Contains match
      await tester.enterText(find.byType(TextField).first, 'oe');
       await tester.pumpAndSettle(const Duration(milliseconds: 400));
      studentNames = tester.widgetList<Text>(find.descendant(of: find.byType(DataTable), matching: find.byType(Text)));
      expect(studentNames.any((txt) => txt.data == 'John Doe'), isTrue);
    });

    testWidgets('Status dropdown updates UI immediately', (WidgetTester tester) async {
      await pumpStudentDatabase(tester, const Size(1920, 1080));

      expect(find.text('Active'), findsWidgets);
      
      // Find the dropdown for the first student, Jane Smith
      await tester.tap(find.byType(DropdownButton<String>).at(3)); // 3 filter dropdowns + 1st student status
      await tester.pumpAndSettle();

      // Select 'Inactive'
      await tester.tap(find.text('Inactive').last);
      await tester.pumpAndSettle();

      // Verify UI updated
      expect(find.text('Inactive'), findsOneWidget);
      // Check the underlying data model
       final state = tester.state<State>(find.byType(StudentDatabase)) as _StudentDatabaseState;
      expect(state._allStudents.firstWhere((s) => s.admissionNo == '102').status, 'Inactive');
    });

    testWidgets('Add Student drawer has no overflow on 1366x768', (WidgetTester tester) async {
      await pumpStudentDatabase(tester, const Size(1366, 768));
      
      await tester.tap(find.byIcon(Icons.add));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
    });

    testWidgets('Add Student drawer has no overflow on 1280x800', (WidgetTester tester) async {
      await pumpStudentDatabase(tester, const Size(1280, 800));
      
      await tester.tap(find.byIcon(Icons.add));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
    });
  });
}
