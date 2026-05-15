/*
import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/product_model.dart';




class ProductService {

  static Stream<List<ProductModel>> getUser() {
    final userCollection = FirebaseFirestore.instance.collection("shoppers");
    return userCollection.snapshots().map((querySnapshot) => querySnapshot.docs.map((e) => ProductModel.fromSnapshot(e)).toList());

  }

  static Future createUser(ProductModel user) async {
    final userCollection = FirebaseFirestore.instance.collection("shoppers");

    final uid = userCollection.doc().id;
    final docRef = userCollection.doc(uid);

    final newUser = ProductModel(
      productId: uid,
      productCertification: user.productCertification,
      productWieght: user.productWieght,
      productShelfLife: user.productShelfLife,
      productContainerLoadage: user.productContainerLoadage,
      productMinOrder: user.productMinOrder,
      productCoverage: user.productCoverage,
    ).toJson();

    try {
      await docRef.set(newUser);
    } catch (e) {
      print("some error occured $e");
    }
  }

  static Future updateUser(ProductModel user) async {
    final userCollection = FirebaseFirestore.instance.collection("shoppers");

    final docRef = userCollection.doc(user.productId);

    final newUser = ProductModel(
      productId: user.productId,
      productCertification: user.productCertification,
      productWieght: user.productWieght,
      productShelfLife: user.productShelfLife,
      productContainerLoadage: user.productContainerLoadage,
      productMinOrder: user.productMinOrder,
      productCoverage: user.productCoverage,
    ).toJson();

    try {
      await docRef.update(newUser);
    } catch (e) {
      print("some error occured $e");
    }
  }

  static Future deleteUser(ProductModel user) async {
    final userCollection = FirebaseFirestore.instance.collection("shoppers");

    final docRef = userCollection.doc(user.productId).delete();

  }



}*/
