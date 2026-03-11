import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'dart:io';

class AdminAddProductScreen extends StatefulWidget {
  const AdminAddProductScreen({super.key});

  @override
  State<AdminAddProductScreen> createState() => _AdminAddProductScreenState();
}

class _AdminAddProductScreenState extends State<AdminAddProductScreen> {

  final titleController = TextEditingController();
  final priceController = TextEditingController();
  final categoryController = TextEditingController();
  final descriptionController = TextEditingController();

  File? imageFile;

  Future pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);

    if (picked != null) {
      setState(() {
        imageFile = File(picked.path);
      });
    }
  }

  Future<String> uploadImage() async {

    final ref = FirebaseStorage.instance
        .ref()
        .child("product_images")
        .child(DateTime.now().toString());

    await ref.putFile(imageFile!);

    return await ref.getDownloadURL();
  }

  Future addProduct() async {

    if (imageFile == null) return;

    final imageUrl = await uploadImage();

    await FirebaseFirestore.instance.collection("products").add({
      "title": titleController.text,
      "price": double.parse(priceController.text),
      "category": categoryController.text,
      "description": descriptionController.text,
      "imageUrl": imageUrl,
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Product Added")),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Admin - Add Product"),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            GestureDetector(
              onTap: pickImage,
              child: Container(
                height: 150,
                width: double.infinity,
                color: Colors.grey[300],
                child: imageFile == null
                    ? const Icon(Icons.image, size: 50)
                    : Image.file(imageFile!, fit: BoxFit.cover),
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: "Product Title"),
            ),

            TextField(
              controller: priceController,
              decoration: const InputDecoration(labelText: "Price"),
            ),

            TextField(
              controller: categoryController,
              decoration: const InputDecoration(labelText: "Category"),
            ),

            TextField(
              controller: descriptionController,
              decoration: const InputDecoration(labelText: "Description"),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: addProduct,
              child: const Text("Upload Product"),
            )
          ],
        ),
      ),
    );
  }
}