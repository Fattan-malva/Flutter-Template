import 'package:flutter/material.dart';
import '../constants/colors.dart';

class SearchBar extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback? onTap;
  final ValueChanged<String>? onChanged;

  SearchBar({required this.controller, this.onTap, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 48,
        padding: EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0,2))],
        ),
        child: Row(
          children: [
            Icon(Icons.search, color: AppColors.textMuted),
            SizedBox(width: 8),
            Expanded(
              child: TextField(
                controller: controller,
                onChanged: onChanged,
                decoration: InputDecoration.collapsed(hintText: 'Cari kelas atau pelatih...'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
