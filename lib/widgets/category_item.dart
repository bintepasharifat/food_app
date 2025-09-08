import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CategoryItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final bool isAll;

  const CategoryItem({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
    this.isAll = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: isAll ? Color(0xFFFFD27C) : Color(0xFFFFFFFF),

        borderRadius: BorderRadius.circular(39),
        boxShadow: [
          BoxShadow(
            color: Color(0xFFEFE6E1),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, color: isAll ? Color(0xFFFFA611) : color),
          const SizedBox(width: 6),
          Text(
            label,
            style: GoogleFonts.sen(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              fontStyle: FontStyle.normal,
              color: isAll ? Color(0xFF32343E) : Color(0xFF32343E),
            ),
          ),
        ],
      ),
    );
  }
}
