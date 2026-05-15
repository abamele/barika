import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

class AddProductProvider with ChangeNotifier {
  final _uuid = const Uuid().v4();
  void addProductData({
    String? productCategory,
    String? productImage,
    String? quickModelNo,
    String? quickMainIngredient,
    String? quickPackagingMaterial,
    String? quickType,
    String? quickCertification,
    String? quickShelfLife,
    num? productDiscountPrice,
    num? productOriginalPrice,
    num? productMinOrder,
    num? productCapacity,
    String? productSpecification,
    String? productWieght,
    String? productShelfLife,
    String? productContainerLoadage,
    String? productCoverage,
  }) async {
    FirebaseFirestore.instance.collection("products").doc(_uuid).set(
      {
        "productCategory": productCategory,
        "productId": _uuid,
        "productImage": productImage,
        "quickModelNo": quickModelNo,
        "quickMainIngredient": quickMainIngredient,
        "quickPackagingMaterial": quickPackagingMaterial,
        "quickType": quickType,
        "quickCertification": quickCertification,
        "quickShelfLife": quickShelfLife,
        "productDiscountPrice": productDiscountPrice,
        "productOriginalPrice": productOriginalPrice,
        "OrderQuantity": productMinOrder,
        "productCapacity": productCapacity,
        "productSpecification": productSpecification,
        "productWieght": productWieght,
        "productShelfLife": productShelfLife,
        "productContainerLoadage": productContainerLoadage,
        "productCoverage": productCoverage,
        "favourites": [],
      },
    );
  }

  void updateProductData({
    String? uuid,
    String? productCategory,
    String? productImage,
    String? productSpecification,
    num? productOriginalPrice,
    num? productDiscountPrice,
    num? productCapacity,
    String? productWieght,
    String? productShelfLife,
    String? productContainerLoadage,
    num? productMinOrder,
    String? productCoverage,
    String? quickModelNo,
    String? quickMainIngredient,
    String? quickPackagingMaterial,
    String? quickType,
    String? quickCertification,
    String? quickShelfLife,
  }) async {
    FirebaseFirestore.instance.collection("products").doc(uuid).update(
      {
        "productId": uuid,
        "productCategory": productCategory,
        "productImage": productImage,
        "productSpecification": productSpecification,
        "productOriginalPrice": productOriginalPrice,
        "productDiscountPrice": productDiscountPrice,
        "productCapacity": productCapacity,
        "productWieght": productWieght,
        "productShelfLife": productShelfLife,
        "productContainerLoadage": productContainerLoadage,
        "productMinOrder": productMinOrder,
        "productCoverage": productCoverage,
        "quickModelNo": quickModelNo,
        "quickMainIngredient": quickMainIngredient,
        "quickPackagingMaterial": quickPackagingMaterial,
        "quickType": quickType,
        "quickCertification": quickCertification,
        "quickShelfLife": quickShelfLife,
      },
    );
  }

}
