import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';

import '../models/health_and_personal_care_model.dart';

class HealthAndPersonalCareProvider with ChangeNotifier {
  HealthAndPersonalCareModel? healthAndPersonalCareModel;

  List<HealthAndPersonalCareModel> healthAndPersonalCareDataList = [];
  void gethealthAndPersonalCareData() async {
    List<HealthAndPersonalCareModel> newList = [];

    QuerySnapshot reviewCartValue = await FirebaseFirestore.instance
        .collection("healthAndPersonalCares")
        .get();
    reviewCartValue.docs.forEach((element) {
      HealthAndPersonalCareModel healthAndPersonalCareModel =
          HealthAndPersonalCareModel(
        //Product Data
        healthAndPersonalId: element.get("healthAndPersonalId"),
        healthAndPersonalImage: element.get("healthAndPersonalImage"),
        healthAndPersonalSpecification:
            element.get("healthAndPersonalSpecification"),
        healthAndPersonalPrice: element.get("healthAndPersonalPrice"),
        healthAndPersonalWieght: element.get("healthAndPersonalWieght"),
        healthAndPersonalShelfLife: element.get("healthAndPersonalShelfLife"),
        healthAndPersonalContainerLoadage:
            element.get("healthAndPersonalContainerLoadage"),
        healthAndPersonalMinOrder: element.get("healthAndPersonalMinOrder"),
        healthAndPersonalCoverage: element.get("healthAndPersonalCoverage"),
        //Quick Data
        quickModelNo: element.get("quickModelNo"),
        quickMainIngredient: element.get("quickMainIngredient"),
        quickPackagingMaterial: element.get("quickPackagingMaterial"),
        quickType: element.get("quickType"),
        quickCertification: element.get("quickCertification"),
        quickShelfLife: element.get("quickShelfLife"),
      );
      newList.add(healthAndPersonalCareModel);
    });
    healthAndPersonalCareDataList = newList;
    notifyListeners();
  }

  List<HealthAndPersonalCareModel> get gethealthAndPersonalCareDataList {
    return healthAndPersonalCareDataList;
  }

  void addProductData({
    String? healthAndPersonalId,
    String? healthAndPersonalImage,
    String? healthAndPersonalSpecification,
    int? healthAndPersonalPrice,
    String? healthAndPersonalMinOrder,
    var healthAndPersonalUnit,
  }) async {
    FirebaseFirestore.instance
        .collection("healthAndPersonalCares")
        /*.doc(FirebaseAuth.instance.currentUser?.uid)
        .collection("YourReviewCart")*/
        .doc(healthAndPersonalId)
        .set(
      {
        "healthAndPersonalId": healthAndPersonalId,
        "healthAndPersonalImage": healthAndPersonalImage,
        "healthAndPersonalSpecification": healthAndPersonalSpecification,
        "healthAndPersonalPrice": healthAndPersonalPrice,
        "healthAndPersonalMinOrder": healthAndPersonalMinOrder,
        "healthAndPersonalMinOrder": healthAndPersonalMinOrder,
        "healthAndPersonalMinOrder": healthAndPersonalMinOrder,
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
        .collection("healthAndPersonalCares")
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
        .collection("foods")
        .doc(FirebaseAuth.instance.currentUser?.uid)
        .collection("YourReviewCart")
        .doc(foodId)
        .delete();
    notifyListeners();
  }
}
