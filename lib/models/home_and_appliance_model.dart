import 'package:cloud_firestore/cloud_firestore.dart';

class HomeAndApplianceModel {
  //Quicks Details
  final String? quickModelNo;
  final String? quickMainIngredient;
  final String? quickPackagingMaterial;
  final String? quickType;
  final String? quickCertification;
  final String? quickShelfLife;
  //product Details
  final String? homeAndAppId;
  final String? homeAndAppImage;
  final String? homeAndAppSpecication;
  final int? homeAndAppPrice;
  final String? homeAndAppWieght;
  final String? homeAndAppShelfLife;
  final String? homeAndAppContainerLoadage;
  final String? homeAndAppMinOrder;
  final String? homeAndAppCoverage;

  HomeAndApplianceModel(
      {this.homeAndAppId,
      this.homeAndAppImage,
      this.homeAndAppSpecication,
      required this.homeAndAppPrice,
      this.homeAndAppWieght,
      this.homeAndAppShelfLife,
      this.homeAndAppContainerLoadage,
      this.homeAndAppMinOrder,
      this.homeAndAppCoverage,
      this.quickModelNo,
      this.quickMainIngredient,
      this.quickPackagingMaterial,
      this.quickType,
      this.quickCertification,
      this.quickShelfLife});
}
