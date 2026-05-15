import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';

import '../models/food_model.dart';

class FoodProvider with ChangeNotifier {
  FoodModel? foodModel;

  List<FoodModel> foodDataList = [];
  void getFoodData() async {
    List<FoodModel> newList = [];

    QuerySnapshot reviewCartValue =
        await FirebaseFirestore.instance.collection("foods").get();
    reviewCartValue.docs.forEach((element) {
      FoodModel foodModel = FoodModel(
        //Food Data
        foodId: element.get("foodId"),
        foodImage: element.get("foodImage"),
        foodSpecification: element.get("foodSpecification"),
        foodPrice: element.get("foodPrice"),
        foodWieght: element.get("foodWieght"),
        foodShelfLife: element.get("foodShelfLife"),
        foodContainerLoadage: element.get("foodContainerLoadage"),
        foodMinOrder: element.get("foodMinOrder"),
        foodCoverage: element.get("foodCoverage"),
        //Quick Data
        quickModelNo: element.get("quickModelNo"),
        quickMainIngredient: element.get("quickMainIngredient"),
        quickPackagingMaterial: element.get("quickPackagingMaterial"),
        quickType: element.get("quickType"),
        quickCertification: element.get("quickCertification"),
        quickShelfLife: element.get("quickShelfLife"),
      );
      newList.add(foodModel);
    });
    foodDataList = newList;
    notifyListeners();
  }

  List<FoodModel> get getFoodDataList {
    return foodDataList;
  }

  ////////////// BeverageAddFunction ////////////
  void addFoodData({
    String? foodId,
    String? foodImage,
    String? foodSpecification,
    int? foodPrice,
    String? minOrder,
    var cartUnit,
  }) async {
    FirebaseFirestore.instance
        .collection("foods")
        /*.doc(FirebaseAuth.instance.currentUser?.uid)
        .collection("YourReviewCart")*/
        .doc(foodId)
        .set(
      {
        "foodId": foodId,
        "foodImage": foodImage,
        "foodSpecification": foodSpecification,
        "foodPrice": foodPrice,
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
        .collection("foods")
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
