import 'package:flutter/material.dart';

class TopBar extends StatelessWidget implements PreferredSizeWidget {
  const TopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: const Color(0xFF1E1E2C),
      elevation: 0,
      title: Row(
        children: [
          // You can add a title or logo here if needed
          const Spacer(),
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.white70),
            onPressed: () {},
            tooltip: 'Notifications',
          ),
          const SizedBox(width: 10),
          const CircleAvatar(
            radius: 16,
            backgroundColor: Colors.white24,
            child: Icon(Icons.person, size: 20, color: Colors.white70),
          ),
          const SizedBox(width: 10),
          const Text(
            'Admin User',
            style: TextStyle(color: Colors.white70, fontSize: 16),
          ),
          const SizedBox(width: 20),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
