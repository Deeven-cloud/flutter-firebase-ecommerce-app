import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/order.dart';

class OrderService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> addOrder(double amount) async {
    await _db.collection('orders').add({
      'amount': amount,
      'date': Timestamp.now(),
    });
  }

  Stream<List<OrderModel>> getOrders() {
    return _db
        .collection('orders')
        .orderBy('date', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data();

        return OrderModel(
          id: doc.id,
          amount: (data['amount'] as num).toDouble(),
          date: (data['date'] as Timestamp).toDate(),
        );
      }).toList();
    });
  }
}