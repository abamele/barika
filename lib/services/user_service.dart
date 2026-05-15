/*
import 'package:cloud_firestore/cloud_firestore.dart';

import '../screens/models/users.dart';


class UserService {

  static Stream<List<UserModel>> getUser() {
    final userCollection = FirebaseFirestore.instance.collection("shoppers");
    return userCollection.snapshots().map((querySnapshot) => querySnapshot.docs.map((e) => UserModel.fromSnapshot(e)).toList());

  }

  static Future createUser(UserModel user) async {
    final userCollection = FirebaseFirestore.instance.collection("shoppers");

    final uid = userCollection.doc().id;
    final docRef = userCollection.doc(uid);

    final newUser = UserModel(
        id: uid,
        email: user.email,
        name: user.name,
        password: user.password,
    ).toJson();

    try {
      await docRef.set(newUser);
    } catch (e) {
      print("some error occured $e");
    }
  }

  static Future updateUser(UserModel user) async {
    final userCollection = FirebaseFirestore.instance.collection("shoppers");

    final docRef = userCollection.doc(user.id);

    final newUser = UserModel(
        id: user.id,
        email: user.email,
        name: user.name,
        password: user.password,
    ).toJson();

    try {
      await docRef.update(newUser);
    } catch (e) {
      print("some error occured $e");
    }
  }

  static Future deleteUser(UserModel user) async {
    final userCollection = FirebaseFirestore.instance.collection("shoppers");

    final docRef = userCollection.doc(user.id).delete();

  }



}*/
