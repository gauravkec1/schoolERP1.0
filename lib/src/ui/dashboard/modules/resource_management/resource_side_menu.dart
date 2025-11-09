import 'package:flutter/material.dart';
import 'inventory_management/disposal_writeoff.dart';
import 'inventory_management/inventory_reports.dart';
import 'inventory_management/issue_to_department.dart';
import 'inventory_management/item_database.dart';
import 'inventory_management/purchase_stock.dart';
import 'library_management/book_database.dart';
import 'library_management/book_issue_return.dart';
import 'library_management/library_reports.dart';
import 'library_management/overdue_fines.dart';

class ResourceSideMenu extends StatefulWidget {
  const ResourceSideMenu({super.key});

  @override
  State<ResourceSideMenu> createState() => _ResourceSideMenuState();
}

class _ResourceSideMenuState extends State<ResourceSideMenu> {
  final ValueNotifier<Widget> _selectedPage = ValueNotifier<Widget>(
    const BookDatabase(),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          Container(
            width: 250,
            color: Colors.grey[800],
            child: ListView(
              children: [
                const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Text(
                    'Library Management',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.book, color: Colors.white),
                  title: const Text(
                    'Book Database',
                    style: TextStyle(color: Colors.white),
                  ),
                  onTap: () {
                    _selectedPage.value = const BookDatabase();
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.swap_horiz, color: Colors.white),
                  title: const Text(
                    'Book Issue/Return',
                    style: TextStyle(color: Colors.white),
                  ),
                  onTap: () {
                    _selectedPage.value = const BookIssueReturn();
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.warning, color: Colors.white),
                  title: const Text(
                    'Overdue & Fines',
                    style: TextStyle(color: Colors.white),
                  ),
                  onTap: () {
                    _selectedPage.value = const OverdueFines();
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.receipt, color: Colors.white),
                  title: const Text(
                    'Library Reports',
                    style: TextStyle(color: Colors.white),
                  ),
                  onTap: () {
                    _selectedPage.value = const LibraryReports();
                  },
                ),
                const Divider(color: Colors.white),
                const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Text(
                    'Inventory Management',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.inventory_2, color: Colors.white),
                  title: const Text(
                    'Item Database',
                    style: TextStyle(color: Colors.white),
                  ),
                  onTap: () {
                    _selectedPage.value = const ItemDatabase();
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.shopping_cart, color: Colors.white),
                  title: const Text(
                    'Purchase & Stock',
                    style: TextStyle(color: Colors.white),
                  ),
                  onTap: () {
                    _selectedPage.value = const PurchaseStock();
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.business, color: Colors.white),
                  title: const Text(
                    'Issue to Department',
                    style: TextStyle(color: Colors.white),
                  ),
                  onTap: () {
                    _selectedPage.value = const IssueToDepartment();
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.delete, color: Colors.white),
                  title: const Text(
                    'Disposal/Write-off',
                    style: TextStyle(color: Colors.white),
                  ),
                  onTap: () {
                    _selectedPage.value = const DisposalWriteoff();
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.summarize, color: Colors.white),
                  title: const Text(
                    'Inventory Reports',
                    style: TextStyle(color: Colors.white),
                  ),
                  onTap: () {
                    _selectedPage.value = const InventoryReports();
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: ValueListenableBuilder<Widget>(
              valueListenable: _selectedPage,
              builder: (context, page, child) {
                return page;
              },
            ),
          ),
        ],
      ),
    );
  }
}
