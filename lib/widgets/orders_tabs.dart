import 'package:flutter/material.dart';

import '../models/equipment_order.dart';
import '../theme/app_theme.dart';

class OrdersTabs extends StatelessWidget {
  const OrdersTabs({
    super.key,
    required this.selected,
    required this.currentCount,
    required this.plannedCount,
    required this.onChanged,
  });

  final OrderCategory selected;
  final int currentCount;
  final int plannedCount;
  final ValueChanged<OrderCategory> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(
          bottom: BorderSide(color: AppColors.border, width: 1),
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: Row(
              children: [
                _OrdersTabItem(
                  label: 'Текущие заказы',
                  count: currentCount,
                  isSelected: selected == OrderCategory.current,
                  onTap: () => onChanged(OrderCategory.current),
                ),
                const SizedBox(width: AppSpacing.xl),
                _OrdersTabItem(
                  label: 'Плановые',
                  count: plannedCount,
                  isSelected: selected == OrderCategory.planned,
                  onTap: () => onChanged(OrderCategory.planned),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _OrdersTabItem extends StatelessWidget {
  const _OrdersTabItem({
    required this.label,
    required this.count,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final int count;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textColor =
        isSelected ? AppColors.textPrimary : AppColors.textMuted;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadii.control),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isSelected ? AppColors.accent : Colors.transparent,
              width: 2,
            ),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 15,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                color: textColor,
              ),
            ),
            const SizedBox(width: AppSpacing.xs),
            Text(
              '$count',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: isSelected ? AppColors.accent : AppColors.textMuted,
                fontFeatures: AppText.tabular,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
