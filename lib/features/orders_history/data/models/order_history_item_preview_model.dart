class OrderHistoryItemPreviewModel {
  final String imageUrl;
  final String title;
  final String author;
  final double price;
  final int quantity;

  OrderHistoryItemPreviewModel({
    required this.imageUrl,
    required this.title,
    required this.author,
    required this.price,
    required this.quantity,
  });
  factory OrderHistoryItemPreviewModel.fromJson(Map<String, dynamic> json) {
    return OrderHistoryItemPreviewModel(
      imageUrl: json['imageUrl'],
      title: json['title'],
      author: json['author'],
      price: json['price'],
      quantity: json['quantity'],
    );
  }
}
