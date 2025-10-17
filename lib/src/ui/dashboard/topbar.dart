
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';

class Topbar extends StatelessWidget implements PreferredSizeWidget {
  const Topbar({super.key});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final formatter = DateFormat('MMMM dd, yyyy - hh:mm a');
    final formattedDate = formatter.format(now);

    return AppBar(
      backgroundColor: const Color(0xFF2A2A40),
      elevation: 0,
      title: Text(
        "🏫 School ERP Dashboard",
        style: GoogleFonts.roboto(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
      actions: [
        Row(
          children: [
            Text(
              formattedDate,
              style: GoogleFonts.roboto(
                color: Colors.white,
                fontSize: 14,
              ),
            ),
            const SizedBox(width: 20),
            const CircleAvatar(
              radius: 18,
              // Add a user profile image here if available
              // backgroundImage: NetworkImage('https://...'),
              child: Icon(Icons.person),
            ),
            const SizedBox(width: 20),
          ],
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
