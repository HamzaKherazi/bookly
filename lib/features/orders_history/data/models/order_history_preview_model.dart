import 'package:bookly/features/orders_history/data/models/order_first_item_preview_model.dart';

class OrderHistoryPreviewModel {
  final String orderId;
  final String date;
  final String totalItems;
  final String status;
  final OrderFirstItemPreviewModel firstItem;
  final double totalAmount;

  OrderHistoryPreviewModel({
    required this.orderId,
    required this.date,
    required this.totalItems,
    required this.status,
    required this.firstItem,
    required this.totalAmount,
  });

  factory OrderHistoryPreviewModel.fromJson(Map<String, dynamic> json) {
    return OrderHistoryPreviewModel(
      orderId: json['orderId'],
      date: json['date'],
      totalItems: json['totalItems'],
      status: json['status'],
      firstItem: OrderFirstItemPreviewModel(
        imageUrl: json['firstItem']['imageUrl'],
        title: json['firstItem']['title'],
        author: json['firstItem']['author'],
        price: json['firstItem']['price'],
        quantity: json['firstItem']['quantity'],
      ),
      totalAmount: json['totalAmount'],
    );
  }
}
