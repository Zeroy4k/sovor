import 'package:flutter/material.dart';

import '../data/mock_orders.dart';
import '../models/equipment_order.dart';
import '../theme/app_theme.dart';
import '../widgets/order_card.dart';
import '../widgets/orders_header.dart';
import '../widgets/orders_tabs.dart';
import 'order_details_screen.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  OrderCategory _selectedCategory = OrderCategory.current;

  List<EquipmentOrder> get _currentOrders => mockOrders
      .where((order) => order.category == OrderCategory.current)
      .toList();

  List<EquipmentOrder> get _plannedOrders => mockOrders
      .where((order) => order.category == OrderCategory.planned)
      .toList();

  void _openDetails(EquipmentOrder order) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => OrderDetailsScreen(order: order),
      ),
    );
  }

  void _showSnack(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final current = _currentOrders;
    final planned = _plannedOrders;
    final visibleOrders =
        _selectedCategory == OrderCategory.current ? current : planned;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            OrdersHeader(
              balanceRub: mockDriverBalanceRub,
              onNotificationsTap: () => _showSnack('Новых уведомлений нет'),
              onBalanceTap: () => _showSnack(
                'Баланс: ${EquipmentOrder.formatRub(mockDriverBalanceRub)} ₽',
              ),
            ),
            OrdersTabs(
              selected: _selectedCategory,
              currentCount: current.length,
              plannedCount: planned.length,
              onChanged: (category) =>
                  setState(() => _selectedCategory = category),
            ),
            Expanded(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 560),
                  child: ListView.separated(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    itemCount: visibleOrders.length,
                    separatorBuilder: (_, __) =>
                        const SizedBox(height: AppSpacing.md),
                    itemBuilder: (context, index) {
                      final order = visibleOrders[index];
                      return OrderCard(
                        order: order,
                        onOpenDetails: () => _openDetails(order),
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
