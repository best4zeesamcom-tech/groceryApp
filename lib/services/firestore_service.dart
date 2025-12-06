import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/grocery_item.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Add item to user's cart
  Future<void> addToCart(GroceryItem item) async {
    final user = _auth.currentUser;
    if (user == null) return;

    await _firestore
        .collection('users')
        .doc(user.uid)
        .collection('cart')
        .doc(item.id)
        .set(item.toMap());
  }

  // Get user's cart items
  Future<List<GroceryItem>> getCartItems() async {
    final user = _auth.currentUser;
    if (user == null) return [];

    final snapshot = await _firestore
        .collection('users')
        .doc(user.uid)
        .collection('cart')
        .get();

    return snapshot.docs
        .map((doc) => GroceryItem.fromMap(doc.data()))
        .toList();
  }

  // Remove item from cart
  Future<void> removeFromCart(String itemId) async {
    final user = _auth.currentUser;
    if (user == null) return;

    await _firestore
        .collection('users')
        .doc(user.uid)
        .collection('cart')
        .doc(itemId)
        .delete();
  }

  // Update item quantity in cart
  Future<void> updateCartItemQuantity(String itemId, int quantity) async {
    final user = _auth.currentUser;
    if (user == null) return;

    await _firestore
        .collection('users')
        .doc(user.uid)
        .collection('cart')
        .doc(itemId)
        .update({'quantity': quantity});
  }

  // Clear cart
  Future<void> clearCart() async {
    final user = _auth.currentUser;
    if (user == null) return;

    final snapshot = await _firestore
        .collection('users')
        .doc(user.uid)
        .collection('cart')
        .get();

    for (var doc in snapshot.docs) {
      await doc.reference.delete();
    }
  }

  // Save order history
  Future<void> saveOrder(List<GroceryItem> items, double total) async {
    final user = _auth.currentUser;
    if (user == null) return;

    await _firestore
        .collection('users')
        .doc(user.uid)
        .collection('orders')
        .add({
      'items': items.map((item) => item.toMap()).toList(),
      'total': total,
      'timestamp': FieldValue.serverTimestamp(),
      'status': 'Processing',
    });
  }
}