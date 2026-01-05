import 'package:flutter/material.dart';
import '../../design_system/colors.dart';

class StatusBadge extends StatelessWidget {
  final String status;

  const StatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color text;

    switch (status) {
      case "SELESAI":
        bg = AppColors.selesai.withOpacity(0.15);
        text = AppColors.selesai;
        break;
      case "TERLAMBAT":
        bg = AppColors.terlambat.withOpacity(0.15);
        text = AppColors.terlambat;
        break;
      default:
        bg = AppColors.berjalan.withOpacity(0.15);
        text = AppColors.berjalan;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: text,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
