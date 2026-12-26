enum OrderCategory { current, planned }

class EquipmentOrder {
  const EquipmentOrder({
    required this.id,
    required this.category,
    required this.title,
    required this.fullTitle,
    required this.dateLabel,
    required this.timeLabel,
    required this.address,
    required this.paymentMethod,
    required this.hourlyRateRub,
    required this.hours,
    required this.deliveryRub,
    required this.commissionRub,
  });

  final String id;
  final OrderCategory category;
  final String title;
  final String fullTitle;
  final String dateLabel;
  final String timeLabel;
  final String address;
  final String paymentMethod;
  final int hourlyRateRub;
  final int hours;
  final int deliveryRub;
  final int commissionRub;

  int get workCostRub => hourlyRateRub * hours;

  int get totalRub => workCostRub + deliveryRub;

  String get formattedWorkCost => '${formatRub(workCostRub)} ₽';

  String get formattedHourlyRate => '${formatRub(hourlyRateRub)} ₽';

  String get formattedDelivery => '${formatRub(deliveryRub)} ₽';

  String get formattedCommission => '${formatRub(commissionRub)} ₽';

  String get formattedTotal => '${formatRub(totalRub)} ₽';

  String get formattedDurationShort => '$hours час';

  String get formattedDurationLong {
    final mod10 = hours % 10;
    final mod100 = hours % 100;
    if (mod10 == 1 && mod100 != 11) {
      return '$hours час';
    }
    if (mod10 >= 2 && mod10 <= 4 && (mod100 < 12 || mod100 > 14)) {
      return '$hours часа';
    }
    return '$hours часов';
  }

  String get formattedDateTime => '$dateLabel в $timeLabel';

  static String formatRub(int value) {
    final digits = value.toString();
    final buffer = StringBuffer();
    for (int i = 0; i < digits.length; i++) {
      final fromEnd = digits.length - i;
      buffer.write(digits[i]);
      if (fromEnd > 1 && fromEnd % 3 == 1) {
        buffer.write(' ');
      }
    }
    return buffer.toString();
  }
}
