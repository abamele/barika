import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';

import '../models/home_and_appliance_model.dart';

class HomeAndApplianceProvider with ChangeNotifier {
  HomeAndApplianceModel? homeAndAppModel;

  List<HomeAndApplianceModel> homeAndApplianceDataList = [];
  void gethomeAndApplianceData() async {
    List<HomeAndApplianceModel> newList = [];

    QuerySnapshot reviewCartValue =
        await FirebaseFirestore.instance.collection("homeAndAppliances").get();
    reviewCartValue.docs.forEach((element) {
      HomeAndApplianceModel homeAndApplianceModel = HomeAndApplianceModel(
        //Product Data
        homeAndAppId: element.get("homeAndAppId"),
        homeAndAppImage: element.get("homeAndAppImage"),
        homeAndAppSpecication: element.get("homeAndAppSpecication"),
        homeAndAppPrice: element.get("homeAndAppPrice"),
        homeAndAppWieght: element.get("homeAndAppWieght"),
        homeAndAppShelfLife: element.get("homeAndAppShelfLife"),
        homeAndAppContainerLoadage: element.get("homeAndAppContainerLoadage"),
        homeAndAppMinOrder: element.get("homeAndAppMinOrder"),
        homeAndAppCoverage: element.get("homeAndAppCoverage"),
        //Quick Data
        quickModelNo: element.get("quickModelNo"),
        quickMainIngredient: element.get("quickMainIngredient"),
        quickPackagingMaterial: element.get("quickPackagingMaterial"),
        quickType: element.get("quickType"),
        quickCertification: element.get("quickCertification"),
        quickShelfLife: element.get("quickShelfLife"),
      );
      newList.add(homeAndApplianceModel);
    });
    homeAndApplianceDataList = newList;
    notifyListeners();
  }

  List<HomeAndApplianceModel> get gethomeAndApplianceDataList {
    return homeAndApplianceDataList;
  }

  ////////////// BeverageAddFunction ////////////
  void addHomeAndApplianceData({
    String? homeAndApllianceId,
    String? homeAndApllianceImage,
    String? homeAndApllianceSpecification,
    int? homeAndAplliancePrice,
    String? minOrder,
    var homeAndApllianceUnit,
  }) async {
    FirebaseFirestore.instance
        .collection("homeAndAppliances")
        /*.doc(FirebaseAuth.instance.currentUser?.uid)
        .collection("YourReviewCart")*/
        .doc(homeAndApllianceId)
        .set(
      {
        "homeAndApllianceId": homeAndApllianceId,
        "homeAndApllianceImage": homeAndApllianceImage,
        "homeAndApllianceSpecification": homeAndApllianceSpecification,
        "homeAndAplliancePrice": homeAndAplliancePrice,
        "minOrder": minOrder,
      },
    );
  }

  ////////////// BeverageUpdateFunction ////////////
  void updateFoodData({
    String? foodId,
    String? foodImage,
    String? foodSpecification,
    int? foodPrice,
    int? foodWieght,
  }) async {
    FirebaseFirestore.instance
        .collection("homeAndAppliances")
        .doc(FirebaseAuth.instance.currentUser?.uid)
        //.collection("YourReviewCart")
        //.doc(productId)
        .update(
      {
        "foodId": foodId,
        "foodImage": foodImage,
        "foodSpecification": foodSpecification,
        "foodPrice": foodPrice,
        "foodWieght": foodWieght,
        "isAdd": true,
      },
    );
  }

  ////////////// BeverageDeleteFunction ////////////
  beverageDataDelete(foodId) {
    FirebaseFirestore.instance
        .collection("homeAndAppliances")
        .doc(FirebaseAuth.instance.currentUser?.uid)
        .collection("YourReviewCart")
        .doc(foodId)
        .delete();
    notifyListeners();
  }
}
