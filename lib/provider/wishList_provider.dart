import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:uuid/uuid.dart';

import '../models/wishList_model.dart';

class WishlistProvider with ChangeNotifier {
  Map<String, WishlistModel> _wishListItems = {};

  Map<String, WishlistModel> get getWishListItems {
    return _wishListItems;
  }

  final userCollection = FirebaseFirestore.instance.collection("users");

  Future<void> fetchWithList() async {
    User? user = FirebaseAuth.instance.currentUser;
    final DocumentSnapshot userDoc = await userCollection.doc(user?.uid).get();
    if (userDoc == null) {
      return;
    }
    final leng = userDoc.get("userWish").length;
    for (int i = 0; i < leng; i++) {
      _wishListItems.putIfAbsent(
          userDoc.get("userWish")[i]["productId"],
          () => WishlistModel(
              id: userDoc.get("userWish")[i]["wishListId"],
              productId: userDoc.get("userWish")[i]["productId"]));
    }
    notifyListeners();
  }

  static Future<void> addWishListData(
      {required BuildContext context, required String productId}) async {
    User? user = FirebaseAuth.instance.currentUser;
    final _uid = user?.uid;
    final wishlistId = const Uuid().v4();
    try {
      FirebaseFirestore.instance.collection("users").doc(_uid).update({
        "userWish": FieldValue.arrayUnion([
          {"wishlistId": wishlistId, "productId": productId}
        ])
      });
      await Fluttertoast.showToast(
          msg: "Item has been added to your wishlist",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.CENTER);
    } catch (error) {
      print(error);
    }
    ;
  }

  Future<void> removeOneItem(
      {required String wishlistId, required String productId}) async {
    User? user = FirebaseAuth.instance.currentUser;
    await userCollection
        .doc(user?.uid)
        .update({"wishListId": wishlistId, "productId": productId});
    _wishListItems.remove(productId);
    await fetchWithList();
    notifyListeners();
  }

  Future<void> cleanOnlineWishList(wishlistId) async {
    User? user = FirebaseAuth.instance.currentUser;
    await userCollection.doc(user?.uid).update({"userWish": []});
  }

  void clearLocalWishList() {}
}
