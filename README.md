# Соворк — Заказы спецтехники (Flutter, вариант 6)

Минимальное приложение по 6-му варианту: два экрана («Мои заказы» с вкладками `Текущие заказы` / `Плановые` и «Детали заказа» с расчётом стоимости, адресом и таймером подтверждения).

## Структура

- `lib/main.dart` — точка входа и тема
- `lib/theme/app_theme.dart` — палитра, отступы, радиусы и стили текста
- `lib/models/equipment_order.dart` — модель заказа и единое форматирование сумм
- `lib/data/mock_orders.dart` — тестовые заказы для вкладок «Текущие заказы» и «Плановые»
- `lib/widgets/` — переиспользуемые компоненты (`ActionButton`, `DetailTile`, `InfoPill`, `OrderCard`, `OrdersHeader`, `OrdersTabs`)
- `lib/screens/` — экраны `OrdersScreen` и `OrderDetailsScreen`

## Запуск

```bash
flutter create .
flutter pub get
flutter run
```
