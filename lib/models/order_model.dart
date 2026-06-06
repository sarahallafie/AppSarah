class OrderModel {
  final int? id;
  final int userId;
  final int productId;
  final int quantity;
  final String? productName;
  final double? productPrice;

  OrderModel({this.id, required this.userId, required this.productId, required this.quantity, this.productName, this.productPrice});

  Map<String, dynamic> toMap() {
    return {'id': id, 'userId': userId, 'productId': productId, 'quantity': quantity};
  }

  factory OrderModel.fromMap(Map<String, dynamic> map) {
    return OrderModel(
      id: map['id'],
      userId: map['userId'],
      productId: map['productId'],
      quantity: map['quantity'],
      productName: map['productName'],
      productPrice: map['productPrice'],
    );
  }
}