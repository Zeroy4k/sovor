import 'package:flutter/material.dart';

import 'screens/orders_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const SovorkOrdersApp());
}

class SovorkOrdersApp extends StatelessWidget {
  const SovorkOrdersApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Соворк',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: const OrdersScreen(),
    );
  }
}
