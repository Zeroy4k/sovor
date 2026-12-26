import 'package:flutter/material.dart';

import '../models/equipment_order.dart';
import '../theme/app_theme.dart';
import 'action_button.dart';
import 'info_pill.dart';

class OrderCard extends StatelessWidget {
  const OrderCard({
    super.key,
    required this.order,
    required this.onOpenDetails,
  });

  final EquipmentOrder order;
  final VoidCallback onOpenDetails;

  @override
  Widget build(BuildContext context) {
    final shortPayment = order.paymentMethod.startsWith('Перевод')
        ? 'Перевод на карту'
        : order.paymentMethod;

    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(AppRadii.card),
      child: InkWell(
        onTap: onOpenDetails,
        borderRadius: BorderRadius.circular(AppRadii.card),
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadii.card),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      order.title,
                      style: AppText.cardTitle,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(order.formattedWorkCost, style: AppText.price),
                      const SizedBox(height: 2),
                      Text(shortPayment, style: AppText.caption),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                order.formattedDateTime,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                  fontFeatures: AppText.tabular,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(order.address, style: AppText.bodySecondary),
              const SizedBox(height: AppSpacing.md),
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: [
                  InfoPill(text: order.formattedDurationShort),
                  InfoPill(text: 'Доставка ${order.formattedDelivery}'),
                  InfoPill(text: 'Комиссия ${order.formattedCommission}'),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              ActionButton(
                label: 'Детали заказа',
                height: 44,
                onPressed: onOpenDetails,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
