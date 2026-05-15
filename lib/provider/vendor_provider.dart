/*
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

import '../models/product_model.dart';
import '../models/seller.dart';
import 'category_provider.dart';

class VendorProvider with ChangeNotifier {
  final _uuid = const Uuid().v4();
  VendorModel? vendorModel;
  List<VendorModel> vendorDataList = [];
  List<ProductModel> productDataList = [];
  CollectionReference products =
  FirebaseFirestore.instance.collection("products");

  Future getVendorData() async {
    List<VendorModel> newList = [];

    QuerySnapshot reviewVendorValue = await FirebaseFirestore.instance
        .collection("vendors").get();
    reviewVendorValue.docs.forEach((element) {
      VendorModel vendorModel = VendorModel(
        //product data
        vendorId: element.get("VendorId"),
        vendorName: element.get("vendorName"),
      );
      newList.add(vendorModel);
    });
    vendorDataList = newList;
    notifyListeners();
  }
  List<VendorModel> get getBeveragesProductDataList {
    return vendorDataList;
  }

  Future getProductData() async {
    List<ProductModel> newList = [];
    QuerySnapshot productSnapShot = await products.get();
    productSnapShot.docs.forEach((element) {
      ProductModel productModel = ProductModel(
        //product data
        productId: element.get("productId"),
        productCategory: element.get("productCategory"),
        productImage: element.get("productImage"),
        productSpecification: element.get("productSpecification"),
        productOriginalPrice: element.get("productOriginalPrice"),
        productDiscountPrice: element.get("productDiscountPrice"),
        productCapacity: element.get("productCapacity"),
        productWieght: element.get("productWieght"),
        productShelfLife: element.get("productShelfLife"),
        productContainerLoadage: element.get("productContainerLoadage"),
        productMinOrder: element.get("productMinOrder"),
        productCoverage: element.get("productCoverage"),
        //quick data
        quickModelNo: element.get("quickModelNo"),
        quickMainIngredient: element.get("quickMainIngredient"),
        quickPackagingMaterial: element.get("quickPackagingMaterial"),
        quickType: element.get("quickType"),
        quickCertification: element.get("quickCertification"),
        quickShelfLife: element.get("quickShelfLife"),
      );
      newList.add(productModel);
    });
    productDataList = newList;
    notifyListeners();
  }

  List<ProductModel> get getProductDataList {
    return productDataList;
  }

  //Satıcı bilgileri ve ürün bilgilerini bir araya getirin
  Future getVendorProductData() async {
    Map<String, dynamic> vendorData = await getVendorData();
    List<Map<String, dynamic>> allProducts = await getProductData();
    return {'vendor': vendorData, 'products': allProducts};
  }

  //Mesajı veri yapısına ekleyin ve Firestore'a kaydedin
  Future<void> sendMessageToVendor() async {
    Map<String, dynamic> data = await getVendorProductData();
    //data['message'] = message;
    await FirebaseFirestore.instance.collection('vendors').add(data);
  }
}
*/
