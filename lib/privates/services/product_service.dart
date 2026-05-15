import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../models/product_model.dart';
import '../../services/auth_service.dart';

class ProductServices {
  User? user = FirebaseAuth.instance.currentUser;
  static const String FAV_PRODUCT_KEY = "favourite_products";

  ProductServices._privateConstructor();

  static ProductServices _instance = ProductServices._privateConstructor();

  factory ProductServices() {
    return _instance;
  }

  FirebaseFirestore? _firebaseFirestore;
  FirebaseFirestore? get firestore {
    if (_firebaseFirestore == null) {
      _firebaseFirestore = FirebaseFirestore.instance;
    }
    return _firebaseFirestore;
  }

  // user favourite products list
  Future<List> userFavouriteProductsList() async {
    String uid = Authentication().auth.currentUser!.uid;
    final userDocSnapshot = await firestore?.collection('users').doc(uid);
    final userDocData = (await userDocSnapshot!.get()).data();
    final favList = userDocData![FAV_PRODUCT_KEY];
    return favList;
  }

  static Future deleteProduct(ProductModel productModel) async {
    final userCollection = FirebaseFirestore.instance.collection("shoppers");

    final docRef = userCollection.doc(productModel.productId).delete();
  }

  updateFavourite(_isLiked, productId, context) {
    if (_isLiked) {
      FirebaseFirestore.instance.collection("products").doc(productId).update({
        "favourites": FieldValue.arrayUnion([user?.uid])
      });
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Added to my favorite.")));
    } else {
      FirebaseFirestore.instance.collection("products").doc(productId).update({
        "favourites": FieldValue.arrayRemove([user?.uid])
      });
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Remove from my favorite.")));
    }
  }
}
