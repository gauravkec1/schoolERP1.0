
import 'package:flutter/material.dart';
import 'package:myapp/src/ui/dashboard/modules/dashboard_home.dart';
import 'sidebar.dart';
import 'topbar.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  DashboardScreenState createState() => DashboardScreenState();
}

class DashboardScreenState extends State<DashboardScreen> {
  Widget _selectedWidget = const DashboardHome();

  void _onItemSelected(Widget selectedWidget) {
    setState(() {
      _selectedWidget = selectedWidget;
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
                const Topbar(),
                Expanded(
                  child: Container(
                    color: Colors.grey[100],
                    child: _selectedWidget,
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
