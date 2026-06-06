class ProductModel {
  final int? id;
  final String name;
  final double price;
  final double oldPrice; // السعر القديم ليتطابق مع الـ UI الخاص بكِ
  final String image;
  final String description;
  final String category;

  ProductModel({this.id, required this.name, required this.price, required this.oldPrice, required this.image, required this.description, this.category = 'Chair'});

  Map<String, dynamic> toMap() {
    return {'id': id, 'name': name, 'price': price, 'oldPrice': oldPrice, 'image': image, 'description': description, 'category': category};
  }

  factory ProductModel.fromMap(Map<String, dynamic> map) {
    return ProductModel(
      id: map['id'],
      name: map['name'],
      price: map['price'],
      oldPrice: map['oldPrice'] ?? map['price'],
      image: map['image'],
      description: map['description'],
      category: map['category'] ?? 'Chair',
    );
  }
}