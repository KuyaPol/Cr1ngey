import 'product_model.dart';

class CartItemModel {
  final String id;
  final String userId;
  final ProductModel product;
  final int quantity;
  final DateTime addedAt;

  CartItemModel({
    required this.id,
    required this.userId,
    required this.product,
    required this.quantity,
    required this.addedAt,
  });

  factory CartItemModel.fromMap(Map<String, dynamic> map, String id) {
    return CartItemModel(
      id: id,
      userId: map['userId'] ?? '',
      product: ProductModel.fromMap(map['product'], map['productId'] ?? ''),
      quantity: map['quantity'] ?? 1,
      addedAt: map['addedAt']?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'productId': product.id,
      'product': product.toMap(),
      'quantity': quantity,
      'addedAt': addedAt,
    };
  }

  double get totalPrice => product.finalPrice * quantity;

  CartItemModel copyWith({
    String? id,
    String? userId,
    ProductModel? product,
    int? quantity,
    DateTime? addedAt,
  }) {
    return CartItemModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
      addedAt: addedAt ?? this.addedAt,
    );
  }
}
