import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/resturant.dart';

class Orders {
  final String uid = FirebaseAuth.instance.currentUser!.uid;
  CollectionReference<Map<String, dynamic>> get collection => FirebaseFirestore
      .instance
      .collection('users')
      .doc(uid)
      .collection('orders');

  Stream<QuerySnapshot<Map<String, dynamic>>> history() =>
      collection.orderBy('createdAt', descending: true).snapshots();

  late final _order = collection.doc();

  Future<void> save(Resturant cart) async {
    if (cart.cart.isEmpty || FirebaseAuth.instance.currentUser?.uid != uid) {
      throw StateError('Sign in and add a meal first.');
    }
    final data = {
      'createdAt': FieldValue.serverTimestamp(),
      'quantity': cart.getTotalItems(),
      'totalCents': (cart.getTotalPrice() * 100).round(),
      'items': [
        for (final row in cart.cart)
          {
            'name': row.food.name,
            'quantity': row.quantity,
            'addons': row.selectedAddons.map((a) => a.name).toList(),
            'cents': (row.totalPrice * 100).round(),
          },
      ],
    };
    // A retry after a lost response must not create another order.
    await FirebaseFirestore.instance.runTransaction<void>((tx) async {
      final existing = await tx.get(_order);
      if (!existing.exists) tx.set(_order, data);
    });
  }
}
