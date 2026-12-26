import '../models/equipment_order.dart';

const int mockDriverBalanceRub = 24000;

const List<EquipmentOrder> mockOrders = [
  EquipmentOrder(
    id: 'ord-1',
    category: OrderCategory.current,
    title: 'Автокран, 16 тонн',
    fullTitle:
        'Автокран грузоподъёмностью 16 т, осн. стрела 18 м, вылет до 21 м. Подача с водителем',
    dateLabel: '21.06.21',
    timeLabel: '14:00',
    address:
        'Россия, Новосибирская обл., г. Бердск, ул. Промышленная, дом 17',
    paymentMethod: 'Перевод на карту MIR6157',
    hourlyRateRub: 1500,
    hours: 8,
    deliveryRub: 1000,
    commissionRub: 600,
  ),
  EquipmentOrder(
    id: 'ord-2',
    category: OrderCategory.current,
    title: 'Экскаватор-погрузчик с гидромолотом',
    fullTitle:
        'Экскаватор-погрузчик JCB 3CX с гидромолотом и ковшом 0,3 м³. Смена с оператором',
    dateLabel: '21.06.21',
    timeLabel: '18:00',
    address:
        'Россия, Новосибирская обл., г. Бердск, ул. Ленина, участок 42',
    paymentMethod: 'Наличные',
    hourlyRateRub: 2000,
    hours: 4,
    deliveryRub: 1000,
    commissionRub: 500,
  ),
  EquipmentOrder(
    id: 'ord-3',
    category: OrderCategory.current,
    title: 'Автокран, 90 тонн',
    fullTitle:
        'Автокран грузоподъёмностью 90 т, осн. стрела 47 м (65 м с гуськом). Противовесы отдельно',
    dateLabel: '22.06.21',
    timeLabel: '09:00',
    address:
        'Россия, г. Новосибирск, ул. Большевистская, площадка 131',
    paymentMethod: 'Перевод на карту MIR6157',
    hourlyRateRub: 3500,
    hours: 8,
    deliveryRub: 3000,
    commissionRub: 1200,
  ),
  EquipmentOrder(
    id: 'ord-4',
    category: OrderCategory.planned,
    title: 'Манипулятор, борт 10 тонн',
    fullTitle:
        'Кран-манипулятор, грузоподъёмность борта 10 т, стрела 7 т, длина кузова 6,2 м',
    dateLabel: '24.06.21',
    timeLabel: '10:30',
    address:
        'Россия, Новосибирская обл., п. Кольцово, ул. Технопарковая, дом 4',
    paymentMethod: 'Безналичный расчёт',
    hourlyRateRub: 1800,
    hours: 6,
    deliveryRub: 1200,
    commissionRub: 550,
  ),
  EquipmentOrder(
    id: 'ord-5',
    category: OrderCategory.planned,
    title: 'Самосвал, кузов 20 м³',
    fullTitle:
        'Самосвал 8×4, кузов 20 м³, вывоз грунта и строительного мусора с объекта',
    dateLabel: '26.06.21',
    timeLabel: '08:00',
    address:
        'Россия, г. Новосибирск, Северный проезд, дом 9, корп. 2',
    paymentMethod: 'Перевод на карту MIR6157',
    hourlyRateRub: 1600,
    hours: 5,
    deliveryRub: 1000,
    commissionRub: 450,
  ),
];
