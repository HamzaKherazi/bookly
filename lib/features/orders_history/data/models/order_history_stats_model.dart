class OrderHistoryStatsModel {
  final int totalOrders;
  final int inTransitOrders;
  final int deliveredOrders;

  OrderHistoryStatsModel({
    required this.totalOrders,
    required this.inTransitOrders,
    required this.deliveredOrders,
  });
}
