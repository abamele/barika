import 'package:cloud_firestore/cloud_firestore.dart';

class QuickModel {
  //Quicks Details
  final String? quickId;
  final String? modelNo;
  final String? mainIngredient;
  final String? packagingMaterial;
  final String? type;
  final String? certification;
  final String? shelfLife;

  QuickModel(
      {this.quickId,
      this.modelNo,
      this.mainIngredient,
      this.packagingMaterial,
      this.type,
      this.certification,
      this.shelfLife});

  factory QuickModel.fromSnapshot(DocumentSnapshot snap) {
    var snapshot = snap.data() as Map<String, dynamic>;

    return QuickModel(
      quickId: snapshot["id"],
      modelNo: snapshot['email'],
      mainIngredient: snapshot['name'],
      packagingMaterial: snapshot['password'],
      type: snapshot['password'],
      certification: snapshot['password'],
      shelfLife: snapshot['password'],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": quickId,
        "email": modelNo,
        "name": mainIngredient,
        "password": packagingMaterial,
        "password": type,
        "password": certification,
        "password": shelfLife,
      };
}
