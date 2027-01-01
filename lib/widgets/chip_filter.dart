// Widget reusable: chip filter genre dan warna per genre.
import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

Color warnaGenre(String genre) {
  switch (genre) {
    case 'Action':
      return const Color(0xFFC45B32);
    case 'Drama':
      return const Color(0xFF5269A8);
    case 'Comedy':
      return const Color(0xFFB47A16);
    case 'Horror':
      return const Color(0xFF536675);
    case 'Sci-Fi':
      return const Color(0xFF168779);
    default:
      return const Color(0xFF64748B);
  }
}

class ChipFilter extends StatelessWidget {
  final String label;
  final bool aktif;
  final Color warna;
  final VoidCallback onTap;

  const ChipFilter({
    super.key,
    required this.label,
    required this.aktif,
    required this.warna,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: aktif,
      showCheckmark: false,
      selectedColor: warna,
      backgroundColor: AppColors.surface,
      side: BorderSide(
        color: aktif ? warna : AppColors.muted.withValues(alpha: 0.35),
      ),
      labelStyle: TextStyle(
        color: aktif ? Colors.white : AppColors.text,
        fontWeight: aktif ? FontWeight.bold : FontWeight.normal,
      ),
      onSelected: (_) => onTap(),
    );
  }
}
