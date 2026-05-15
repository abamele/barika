import 'package:barika/publics/screens/phone-auth/otp_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class PhoneAuthService {
  FirebaseAuth auth = FirebaseAuth.instance;
  User? user = FirebaseAuth.instance.currentUser;
  CollectionReference users = FirebaseFirestore.instance.collection("users");

  Future<void> addUser(context, uid) async {
    final QuerySnapshot result = await users.where('uid', isEqualTo: uid).get();

    List<DocumentSnapshot> document = result.docs;
    if (document.length > 0) {
      Navigator.pushReplacementNamed(context, "/home");
    } else {
      return users.doc(user?.uid).set({
        'uuid': user?.uid,
        'mobile': user?.phoneNumber,
        'email': user?.email
      }).then((value) {
        Navigator.pushReplacementNamed(context, "/home");
      }).catchError((onError) => print("Failed to add user: ${onError}"));
    }
  }

  Future<void> verifyPhoneNumber(BuildContext context, number) async {
    final PhoneVerificationCompleted verificationCompleted =
        (PhoneAuthCredential credential) async {
      //if we use real number, sometime in android device this will work that
      //system login automatically
      await auth.signInWithCredential(credential);
    };

    final PhoneVerificationFailed verificationFailed = (FirebaseException e) {
      if (e.code == "invalid-phone-number") {
        print("The provided phone number is not valid");
      }
      print("The error is ${e.code}");
    };

    final PhoneCodeSent codeSent = (String verifId, int? resendToken) async {
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => OTPScreen(
                    number: number,
                    verifId: verifId,
                  )));
    };
    try {
      auth.verifyPhoneNumber(
          phoneNumber: number,
          verificationCompleted: verificationCompleted,
          verificationFailed: verificationFailed,
          codeSent: codeSent,
          timeout: const Duration(seconds: 60),
          codeAutoRetrievalTimeout: (String VerificationId) {
            print("................................${VerificationId}");
          });
    } catch (e) {
      print(e.toString());
    }
  }
}
