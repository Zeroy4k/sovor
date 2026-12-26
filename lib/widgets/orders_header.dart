import 'package:flutter/material.dart';

import '../models/equipment_order.dart';
import '../theme/app_theme.dart';

class OrdersHeader extends StatelessWidget {
  const OrdersHeader({
    super.key,
    required this.balanceRub,
    required this.onNotificationsTap,
    required this.onBalanceTap,
  });

  final int balanceRub;
  final VoidCallback onNotificationsTap;
  final VoidCallback onBalanceTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppColors.surface,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.sm,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Row(
            children: [
              IconButton(
                onPressed: onNotificationsTap,
                tooltip: 'Уведомления',
                icon: const Badge(
                  smallSize: 8,
                  backgroundColor: AppColors.accent,
                  child: Icon(
                    Icons.notifications_none_rounded,
                    size: 24,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              const Spacer(),
              InkWell(
                onTap: onBalanceTap,
                borderRadius: BorderRadius.circular(AppRadii.control),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm,
                    vertical: AppSpacing.xs,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.account_balance_wallet_outlined,
                        size: 18,
                        color: AppColors.textSecondary,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Text(
                        '${EquipmentOrder.formatRub(balanceRub)} ₽',
                        style: AppText.balance,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
