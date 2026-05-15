import 'package:barika/models/cotegory_model.dart';
import 'package:barika/models/product_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class CategoryProvider with ChangeNotifier {
  User? user = FirebaseAuth.instance.currentUser;
  List<ProductModel> productDataList = [];
  List<ProductModel> favouritesDataList = [];
  List<ProductModel> cartDataList = [];
  List<ProductModel> productByCategoryList = [];
  List<ProductModel>? searchList;

  CollectionReference categories =
      FirebaseFirestore.instance.collection("categories");
  CollectionReference products =
      FirebaseFirestore.instance.collection("products");

  List<CategoryModel> categoryList = [];
  Future<void> getCategoryData() async {
    List<CategoryModel> newList = [];
    QuerySnapshot categorySnapShot = await categories.get();
    categorySnapShot.docs.forEach(
      (element) {
        CategoryModel categoryModel = CategoryModel(
          categoryId: element.get("categoryId"),
          categoryImage: element.get("categoryImage"),
          productCategory: element.get("productCategory"),
        );
        newList.add(categoryModel);
      },
    );
    categoryList = newList;
    notifyListeners();
  }

  List<CategoryModel> get getCategoryDataList {
    return categoryList;
  }

  Future<void> getProductByCategory(String? productCategory) async {
    List<ProductModel> newListProduct = [];
    QuerySnapshot beverageSnapShot = await products.get();
    beverageSnapShot.docs.forEach(
      (element) {
        if (element.exists) {
          if (productCategory == element.get("productCategory")) {
            ProductModel productModel = ProductModel(
              //product data
              productId: element.get("productId"),
              productCategory: element.get("productCategory"),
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
              quickShelfLife: element.get("quickShelfLife"), isChecked: false,
              totalUnit: 0,
            );
            newListProduct.add(productModel);
          }
        }
        productByCategoryList = newListProduct;
        notifyListeners();
      },
    );
  }

  List<ProductModel> get getProductByCategoryList {
    return productByCategoryList;
  }

  Future<void> getProductData() async {
    List<ProductModel> newList = [];
    QuerySnapshot productSnapShot = await products.get();
    productSnapShot.docs.forEach((element) {
      ProductModel productModel = ProductModel(
        //product data
        productId: element.get("productId"),
        productCategory: element.get("productCategory"),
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
        quickShelfLife: element.get("quickShelfLife"), isChecked: false,
        totalUnit: 0,
      );
      newList.add(productModel);
    });
    productDataList = newList;
    notifyListeners();
  }

  List<ProductModel> get getProductDataList {
    return productDataList;
  }

  Future<void> getFavouritesData() async {
    List<ProductModel> newList = [];
    QuerySnapshot productSnapShot =
        await products.where('favourites', arrayContains: user?.uid).get();
    productSnapShot.docs.forEach((element) {
      ProductModel productModel = ProductModel(
        //product data
        productId: element.get("productId"),
        productCategory: element.get("productCategory"),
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
        quickShelfLife: element.get("quickShelfLife"), isChecked: false,
        totalUnit: 0,
      );
      newList.add(productModel);
    });
    favouritesDataList = newList;
    notifyListeners();
  }

  List<ProductModel> get getfavouritesDataList {
    return favouritesDataList;
  }

  int get favCounter => favouritesDataList.length;

  Future<void> getCartData() async {
    List<ProductModel> newList = [];
    QuerySnapshot productSnapShot =
        await products.where('cart', arrayContains: user?.uid).get();
    productSnapShot.docs.forEach((element) {
      ProductModel productModel = ProductModel(
        //product data
        productId: element.get("productId"),
        productCategory: element.get("productCategory"),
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
        quickShelfLife: element.get("quickShelfLife"), isChecked: false,
        totalUnit: 0,
      );
      newList.add(productModel);
    });
    cartDataList = newList;
    notifyListeners();
  }

  List<ProductModel> get getCartDataList {
    return cartDataList;
  }

  int get counter {
    return cartDataList.length;
  }

  sumCart() {
    return cartDataList.length == 0
        ? 0.0
        : cartDataList
            .map((e) => e.productOriginalPrice * e.orderQuantity)
            .reduce((value, element) => value + element);
  }

  updateQuantity(
    productId,
    fProdId,
    fProdCategory,
    fProdImage,
    fProdSpecification,
    fProdOrijinalPrice,
    fProdDiscountPrice,
    fProdCapacity,
    fProdWieght,
    fProdShelflife,
    fProdContainerLoadage,
    int fProdMinOder,
    fProdCoverage,
    fQuickModel,
    fQuickMainIngre,
    fQuickPackagingMat,
    fQuickType,
    fQuickCertif,
    fQuickShelfLife,
  ) {
    return FirebaseFirestore.instance
        .collection("products")
        .doc(productId)
        .update(
      {
        "cart": FieldValue.arrayUnion(
          [
            {
              "productId": fProdId,
              "productCategory": fProdCategory,
              "productImage": fProdImage,
              "productDescription": fProdSpecification,
              "productOriginalPrice": fProdOrijinalPrice,
              "productDiscountPrice": fProdDiscountPrice,
              "productCapacity": fProdCapacity,
              "productWieght": fProdWieght,
              "productShelfLife": fProdShelflife,
              "productContainerLoadage": fProdContainerLoadage,
              "productMinOrder": fProdMinOder,
              "productCoverage": fProdCoverage,
              //quick data
              "quickModelNo": fQuickModel,
              "quickMainIngredient": fQuickMainIngre,
              "quickPackagingMaterial": fQuickPackagingMat,
              "quickType": fQuickPackagingMat,
              "quickCertification": fQuickCertif,
              "quickShelfLife": fQuickShelfLife,
            },
          ],
        ),
      },
    );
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

  updateCart(_isLiked, productId, context) {
    if (_isLiked) {
      FirebaseFirestore.instance.collection("products").doc(productId).update({
        "cart": FieldValue.arrayUnion([user?.uid])
      });
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Added to my cart.")));
      notifyListeners();
    } else {
      FirebaseFirestore.instance.collection("products").doc(productId).update({
        "cart": FieldValue.arrayRemove([user?.uid])
      });
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Remove from my cart.")));
      notifyListeners();
    }
  }

  // Bir ürünün sepet miktarını artırma
  Future<void> increaseCartItem(String? productId) async {
    List cartProducts = [];

    DocumentReference productRef =
        FirebaseFirestore.instance.collection('products').doc(productId);
    DocumentSnapshot productSnapshot = await productRef.get();
    if (!productSnapshot.exists) {
      return;
    }

    await FirebaseFirestore.instance.runTransaction((transaction) async {
      DocumentSnapshot cartSnapshot =
          await transaction.get(productSnapshot.reference);

      List<dynamic> cart = cartSnapshot['cart'];
      int index = cart.indexWhere((item) => item == user?.uid);
      if (index == -1) {
        return;
      } else {
        var productData = productSnapshot.data();
        cartProducts.add(productData);
        cartProducts[index]["productMinOrder"]++;
      }
      await transaction.update(productRef,
          {'productMinOrder': cartProducts[index]["productMinOrder"]++});
    });

    notifyListeners();
  }

  // Bir ürünün sepet miktarını azaltma
  Future<void> decreaseCartItem(String? productId) async {
    List cartProducts = [];
    DocumentReference productRef =
        FirebaseFirestore.instance.collection('products').doc(productId);
    DocumentSnapshot productSnapshot = await productRef.get();
    if (!productSnapshot.exists) {
      return;
    }

    await FirebaseFirestore.instance.runTransaction((transaction) async {
      DocumentSnapshot cartSnapshot = await transaction.get(productRef);
      List<dynamic> cart = cartSnapshot['cart'];
      int index = cart.indexWhere((item) => item == user?.uid);
      if (index == -1) {
        return;
      } else {
        var productData = productSnapshot.data();
        cartProducts.add(productData);
        int quantity = cartProducts[index]["productMinOrder"];
        if (quantity == 300) {
          cart.removeAt(index);
        } else {
          cartProducts[index]["productMinOrder"]--;
        }
      }
      await transaction.update(productRef,
          {'productMinOrder': cartProducts[index]["productMinOrder"]});
    });

    notifyListeners();
  }

  void deleteProduct(id) async {
    await FirebaseFirestore.instance.collection("products").doc(id).delete();
    notifyListeners();
  }
}
