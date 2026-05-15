import 'package:cloud_firestore/cloud_firestore.dart';

class FoodModel {
  //Quicks Details
  final String? quickModelNo;
  final String? quickMainIngredient;
  final String? quickPackagingMaterial;
  final String? quickType;
  final String? quickCertification;
  final String? quickShelfLife;
  //product Details
  final String? foodId;
  final String? foodImage;
  final String? foodSpecification;
  final int? foodPrice;
  final String? foodWieght;
  final String? foodShelfLife;
  final String? foodContainerLoadage;
  final String? foodMinOrder;
  final String? foodCoverage;

  FoodModel(
      {this.foodId,
      this.foodImage,
      this.foodSpecification,
      this.foodPrice,
      this.foodWieght,
      this.foodShelfLife,
      this.foodContainerLoadage,
      this.foodMinOrder,
      this.foodCoverage,
      this.quickModelNo,
      this.quickMainIngredient,
      this.quickPackagingMaterial,
      this.quickType,
      this.quickCertification,
      this.quickShelfLife});

/*  factory FoodModel.fromSnapshot(DocumentSnapshot snap) {
    var snapshot = snap.data() as Map<String, dynamic>;

    return FoodModel(
      foodId: snapshot["id"],
      foodCertification: snapshot['email'],
      foodWieght: snapshot['name'],
      foodShelfLife: snapshot['password'],
      foodContainerLoadage: snapshot['password'],
      foodMinOrder: snapshot['password'],
      foodCoverage: snapshot['password'],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": foodId,
        "email": foodCertification,
        "name": foodWieght,
        "password": foodShelfLife,
        "password": foodContainerLoadage,
        "password": foodMinOrder,
        "password": foodCoverage,
      };*/
}
