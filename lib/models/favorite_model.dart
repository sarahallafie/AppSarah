class FavoriteModel {
  final int? id;
  final int userId;
  final int productId;

  FavoriteModel({this.id, required this.userId, required this.productId});

  Map<String, dynamic> toMap() {
    return {'id': id, 'userId': userId, 'productId': productId};
  }

  factory FavoriteModel.fromMap(Map<String, dynamic> map) {
    return FavoriteModel(
      id: map['id'],
      userId: map['userId'],
      productId: map['productId'],
    );
  }
}