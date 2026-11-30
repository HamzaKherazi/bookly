class OrderFirstItemPreviewModel {
  final String imageUrl;
  final String title;
  final String author;
  final double price;
  final int quantity;

  OrderFirstItemPreviewModel({
    required this.imageUrl,
    required this.title,
    required this.author,
    required this.price,
    required this.quantity,
  });
  factory OrderFirstItemPreviewModel.fromJson(Map<String, dynamic> json) {
    return OrderFirstItemPreviewModel(
      imageUrl: json['imageUrl'],
      title: json['title'],
      author: json['author'],
      price: json['price'],
      quantity: json['quantity'],
    );
  }
}
