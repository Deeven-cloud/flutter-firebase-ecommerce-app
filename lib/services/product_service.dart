import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product.dart';

class ProductService {

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Stream<List<Product>> getProducts() {
    return _db.collection("products").snapshots().map((snapshot) {

      return snapshot.docs.map<Product>((doc) {

        final data = doc.data();

        return Product(
          id: doc.id,
          title: data["title"],
          price: (data["price"] as num).toDouble(),
          imageUrl: data["imageUrl"],
          category: data["category"],
          description: data["description"] ?? "",
        );

      }).toList();

    });
  }
}