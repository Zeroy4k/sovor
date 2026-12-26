import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class DetailTile extends StatelessWidget {
  const DetailTile({
    super.key,
    required this.label,
    required this.value,
    this.emphasize = false,
  });

  final String label;
  final String value;
  final bool emphasize;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.md,
      ),
      decoration: BoxDecoration(
        color: emphasize ? AppColors.accentSoft : AppColors.surfaceTile,
        borderRadius: BorderRadius.circular(AppRadii.control),
        border: Border.all(
          color: emphasize ? const Color(0xFFEFC5C7) : AppColors.border,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w400,
              color: AppColors.textMuted,
              height: 1.25,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            value,
            style: emphasize ? AppText.tileValueEmphasis : AppText.tileValue,
          ),
        ],
      ),
    );
  }
}
