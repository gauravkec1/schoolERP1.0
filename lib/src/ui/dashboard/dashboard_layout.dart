import 'package:flutter/material.dart';
import 'package:myapp/src/ui/dashboard/sidebar.dart';
import 'package:myapp/src/ui/dashboard/top_bar.dart';
import 'package:myapp/src/ui/dashboard/modules/dashboard_home.dart';

class DashboardLayout extends StatefulWidget {
  const DashboardLayout({super.key});

  @override
  State<DashboardLayout> createState() => _DashboardLayoutState();
}

class _DashboardLayoutState extends State<DashboardLayout> {
  Widget _selectedScreen = const DashboardHome();

  void _onItemSelected(Widget screen) {
    setState(() {
      _selectedScreen = screen;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          Sidebar(onItemSelected: _onItemSelected),
          Expanded(
            child: Column(
              children: [
                const TopBar(),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: _selectedScreen,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
