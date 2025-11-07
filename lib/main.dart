import 'package:flutter/material.dart';
import 'package:myapp/src/ui/dashboard/dashboard_layout.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'School ERP',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        fontFamily: 'Poppins',
      ),
      home: const DashboardLayout(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// Restarting the preview server.
