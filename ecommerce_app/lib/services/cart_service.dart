import 'package:cloud_firestore/cloud_firestore.dart';
import '../core/constants/app_constants.dart';
import '../models/cart_item_model.dart';
import '../models/product_model.dart';

class CartService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<CartItemModel>> getCartItems(String userId) async {
    try {
      final snapshot = await _firestore
          .collection(AppConstants.cartCollection)
          .where('userId', isEqualTo: userId)
          .orderBy('addedAt', descending: true)
          .get();

      return snapshot.docs
          .map((doc) => CartItemModel.fromMap(doc.data(), doc.id))
          .toList();
    } catch (e) {
      throw Exception('Failed to get cart items: $e');
    }
  }

  Stream<List<CartItemModel>> watchCartItems(String userId) {
    return _firestore
        .collection(AppConstants.cartCollection)
        .where('userId', isEqualTo: userId)
        .orderBy('addedAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => CartItemModel.fromMap(doc.data(), doc.id))
            .toList());
  }

  Future<void> addToCart({
    required String userId,
    required ProductModel product,
    int quantity = 1,
  }) async {
    try {
      final existingItem = await _firestore
          .collection(AppConstants.cartCollection)
          .where('userId', isEqualTo: userId)
          .where('productId', isEqualTo: product.id)
          .get();

      if (existingItem.docs.isNotEmpty) {
        final doc = existingItem.docs.first;
        final currentQuantity = doc.data()['quantity'] ?? 0;
        await doc.reference.update({
          'quantity': currentQuantity + quantity,
        });
      } else {
        final cartItem = CartItemModel(
          id: '',
          userId: userId,
          product: product,
          quantity: quantity,
          addedAt: DateTime.now(),
        );
        await _firestore
            .collection(AppConstants.cartCollection)
            .add(cartItem.toMap());
      }
    } catch (e) {
      throw Exception('Failed to add to cart: $e');
    }
  }

  Future<void> updateCartItemQuantity({
    required String cartItemId,
    required int quantity,
  }) async {
    try {
      if (quantity <= 0) {
        await removeFromCart(cartItemId);
      } else {
        await _firestore
            .collection(AppConstants.cartCollection)
            .doc(cartItemId)
            .update({'quantity': quantity});
      }
    } catch (e) {
      throw Exception('Failed to update cart item: $e');
    }
  }

  Future<void> removeFromCart(String cartItemId) async {
    try {
      await _firestore
          .collection(AppConstants.cartCollection)
          .doc(cartItemId)
          .delete();
    } catch (e) {
      throw Exception('Failed to remove from cart: $e');
    }
  }

  Future<void> clearCart(String userId) async {
    try {
      final snapshot = await _firestore
          .collection(AppConstants.cartCollection)
          .where('userId', isEqualTo: userId)
          .get();

      final batch = _firestore.batch();
      for (var doc in snapshot.docs) {
        batch.delete(doc.reference);
      }
      await batch.commit();
    } catch (e) {
      throw Exception('Failed to clear cart: $e');
    }
  }
}
