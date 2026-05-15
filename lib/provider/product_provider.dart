import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';

import '../models/product_model.dart';

class ProductProvider with ChangeNotifier {
  ProductModel? productModel;

  List<ProductModel> beverageDataList = [];
  void getBeverageData() async {
    List<ProductModel> newList = [];

    QuerySnapshot reviewCartValue =
        await FirebaseFirestore.instance.collection("beverages").get();
    reviewCartValue.docs.forEach((element) {
      ProductModel productModel = ProductModel(
        //product data
        productId: element.get("productId"),
        productImage: element.get("productImage"),
        productDescription: element.get("productDescription"),
        productOriginalPrice: element.get("productOriginalPrice"),
        productDiscountPrice: element.get("productDiscountPrice"),
        productCapacity: element.get("productCapacity"),
        productWieght: element.get("productWieght"),
        productShelfLife: element.get("productShelfLife"),
        productContainerLoadage: element.get("productContainerLoadage"),
        orderQuantity: element.get("OrderQuantity"),
        productCoverage: element.get("productCoverage"),
        //quick data
        quickModelNo: element.get("quickModelNo"),
        quickMainIngredient: element.get("quickMainIngredient"),
        quickPackagingMaterial: element.get("quickPackagingMaterial"),
        quickType: element.get("quickType"),
        quickCertification: element.get("quickCertification"),
        quickShelfLife: element.get("quickShelfLife"),
        totalUnit: element.get("totalUnit"),
        total: element.get("total"), isChecked: false,
      );
      newList.add(productModel);
    });
    beverageDataList = newList;
    notifyListeners();
  }

  List<ProductModel> get getBeveragesProductDataList {
    return beverageDataList;
  }

  ////////////// BeverageAddFunction ////////////
  void addBeverageData({
    String? productId,
    String? productImage,
    String? productSpecification,
    int? productPrice,
    String? minOrder,
    var cartUnit,
  }) async {
    FirebaseFirestore.instance
        .collection("beverages")
        .doc(FirebaseAuth.instance.currentUser?.uid)
        .collection("YourReviewCart")
        .doc(productId)
        .set(
      {
        "productId": productId,
        "productImage": productImage,
        "productSpecification": productSpecification,
        "productPrice": productPrice,
        "productMinOrder": minOrder,
      },
    );
  }

  ////////////// BeverageUpdateFunction ////////////
  void updateBeverageData({
    String? productId,
    String? productImage,
    String? productSpecification,
    int? productPrice,
    int? productWieght,
  }) async {
    FirebaseFirestore.instance
        .collection("ReviewCart")
        .doc(FirebaseAuth.instance.currentUser?.uid)
        //.collection("YourReviewCart")
        //.doc(productId)
        .update(
      {
        "cartId": productId,
        "cartName": productImage,
        "cartImage": productSpecification,
        "cartPrice": productPrice,
        "cartQuantity": productWieght,
        "isAdd": true,
      },
    );
  }

  ////////////// BeverageDeleteFunction ////////////
  beverageDataDelete(cartId) {
    FirebaseFirestore.instance
        .collection("beverages")
        .doc(FirebaseAuth.instance.currentUser?.uid)
        //.collection("YourReviewCart")
        //.doc(cartId)
        .delete();
    notifyListeners();
  }
}
