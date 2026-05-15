import 'package:barika/models/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../constants/colors.dart';

class UserProvider with ChangeNotifier {
/*  void addUserData({
    User currentUser,
    String userName,
    String userImage,
    String userEmail,
  }) async {
    await FirebaseFirestore.instance
        .collection("usersData")
        .doc(currentUser.uid)
        .set(
      {
        "userName": userName,
        "userEmail": userEmail,
        "userImage": userImage,
        "userUid": currentUser.uid,
      },
    );
  }*/

  UserModel? currentData;
  void getUserData() async {
    UserModel userModel;
    DocumentSnapshot value = await FirebaseFirestore.instance
        .collection("users")
        .doc(FirebaseAuth.instance.currentUser?.uid)
        .get();
    //if (value.exists) {
    userModel = UserModel(
      userId: value.get("uuid"),
      firstName: value.get("firstName") ?? "",
      lastName: value.get("lastName") ?? "",
      email: value.get("email") ?? "",
      password: value.get("password") ?? "",
      role: value.get("role") ?? "",
      phoneNumber: value.get("phoneNumber") ?? "",
      address: value.get("address") ?? "",
    );
    currentData = userModel;
    notifyListeners();
    //}
  }

  UserModel? get currentUserData {
    return currentData;
  }

  Future<void> updateUserData({
    String? userId,
    String? firstName,
    String? lastName,
    String? email,
    String? phoneNumber,
    String? address,
     context
  }) async {
    try {
      await FirebaseFirestore.instance.collection("users").doc(userId).update({
        "uuid": userId,
        "firstName": firstName,
        "lastName": lastName,
        "email": email,
        "phoneNumber": phoneNumber,
        "address": address,
      });
    } on FirebaseException catch (e) {
      print('Hata: ${e.message}');
    }
  }

}
