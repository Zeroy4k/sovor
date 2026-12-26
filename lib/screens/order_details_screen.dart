import 'dart:async';

import 'package:flutter/material.dart';

import '../models/equipment_order.dart';
import '../theme/app_theme.dart';
import '../widgets/action_button.dart';
import '../widgets/detail_tile.dart';

class OrderDetailsScreen extends StatefulWidget {
  const OrderDetailsScreen({
    super.key,
    required this.order,
  });

  final EquipmentOrder order;

  @override
  State<OrderDetailsScreen> createState() => _OrderDetailsScreenState();
}

class _OrderDetailsScreenState extends State<OrderDetailsScreen> {
  Timer? _timer;
  int _secondsLeft = 59;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_secondsLeft <= 1) {
        setState(() => _secondsLeft = 0);
        timer.cancel();
      } else {
        setState(() => _secondsLeft -= 1);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String get _formattedCountdown {
    final seconds = _secondsLeft.toString().padLeft(2, '0');
    return '00:$seconds';
  }

  void _finishOrderAction(String message) {
    _timer?.cancel();
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final order = widget.order;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          tooltip: 'Назад',
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 18,
            color: AppColors.accent,
          ),
        ),
        title: const Text('Мои заказы'),
        centerTitle: true,
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, thickness: 1, color: AppColors.border),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(AppRadii.card),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(order.fullTitle, style: AppText.detailsHeading),
                          const SizedBox(height: AppSpacing.lg),
                          Row(
                            children: [
                              Expanded(
                                child: DetailTile(
                                  label: 'Дата',
                                  value: order.dateLabel,
                                ),
                              ),
                              const SizedBox(width: AppSpacing.sm),
                              Expanded(
                                child: DetailTile(
                                  label: 'Время',
                                  value: order.timeLabel,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          Row(
                            children: [
                              Expanded(
                                child: DetailTile(
                                  label: 'Цена за единицу работ',
                                  value: order.formattedHourlyRate,
                                ),
                              ),
                              const SizedBox(width: AppSpacing.sm),
                              Expanded(
                                child: DetailTile(
                                  label: 'Объём работ',
                                  value: order.formattedDurationLong,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.xl),
                          const Text(
                            'Информация о стоимости',
                            style: AppText.sectionTitle,
                          ),
                          const SizedBox(height: AppSpacing.md),
                          DetailTile(
                            label: 'Форма оплаты',
                            value: order.paymentMethod,
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          Row(
                            children: [
                              Expanded(
                                child: DetailTile(
                                  label: 'Оплата за работу',
                                  value: order.formattedWorkCost,
                                ),
                              ),
                              const SizedBox(width: AppSpacing.sm),
                              Expanded(
                                child: DetailTile(
                                  label: 'Доставка',
                                  value: order.formattedDelivery,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          IntrinsicHeight(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Expanded(
                                  child: DetailTile(
                                    label: 'Итого за заказ (в т.ч. комиссия)',
                                    value: order.formattedTotal,
                                    emphasize: true,
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.sm),
                                Expanded(
                                  child: DetailTile(
                                    label: 'Комиссия',
                                    value: order.formattedCommission,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          DetailTile(
                            label: 'Адрес',
                            value: order.address,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  decoration: const BoxDecoration(
                    color: AppColors.surface,
                    border: Border(
                      top: BorderSide(color: AppColors.border, width: 1),
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ActionButton(
                        label: 'Подтвердить заказ $_formattedCountdown',
                        onPressed: () => _finishOrderAction(
                          'Заказ «${order.title}» принят в работу',
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      ActionButton(
                        label: 'Отказаться от заказа',
                        isPrimary: false,
                        onPressed: () => _finishOrderAction(
                          'Вы отказались от заказа «${order.title}»',
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
