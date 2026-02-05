class OrderActivity {
  const OrderActivity({
    required this.orderNumber,
    required this.status,
    required this.timeLabel,
    required this.isActive,
    required this.customerName,
  });

  final String orderNumber;
  final String status;
  final String timeLabel;
  final bool isActive;
  final String customerName;
}

const List<OrderActivity> recentOrderActivities = [
  OrderActivity(
    orderNumber: '2034',
    status: 'Completed',
    timeLabel: 'Just Now',
    isActive: true,
    customerName: 'Amina Yusuf',
  ),
  OrderActivity(
    orderNumber: '2033',
    status: 'Completed',
    timeLabel: '10 min ago',
    isActive: false,
    customerName: 'Mohamed Ali',
  ),
  OrderActivity(
    orderNumber: '2032',
    status: 'Completed',
    timeLabel: '35 min ago',
    isActive: false,
    customerName: 'Fatima Nur',
  ),
];
