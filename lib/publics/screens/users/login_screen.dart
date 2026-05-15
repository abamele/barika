import 'package:barika/constants/colors.dart';
import 'package:barika/publics/widgets/text_widget.dart';
import 'package:barika/services/phone_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:sign_in_button/sign_in_button.dart';

import '../../../services/social_media_auth_service.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({Key? key}) : super(key: key);
  static const String id = "Phone-AuthScreen";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      body: Column(
        children: [
          Expanded(
              child: Container(
            color: greyWhiteColor,
            width: MediaQuery.of(context).size.width,
            child: ListView(
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.1,
                ),
                Container(
                    height: MediaQuery.of(context).size.height * 0.1,
                    child: Image.asset("assets/logo.jpg")),
                SizedBox(
                  height: 20,
                ),
                Center(
                  child: TextWidget(
                    text: "Barika Drinks",
                    color: kPrimaryColor,
                    textSize: 30,
                    isTile: true,
                  ),
                )
              ],
            ),
          )),
          Expanded(
              child: Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  /*Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      width: 220,
                      height: 40,
                      child: ElevatedButton(
                        style: ButtonStyle(
                            backgroundColor:
                                MaterialStateProperty.all(Colors.white)),
                        child: Row(
                          children: [
                            Icon(
                              Icons.phone_android_rounded,
                              color: Colors.black,
                            ),
                            SizedBox(
                              width: 8,
                            ),
                            TextWidget(
                                text: "Contiune with Phone",
                                color: Colors.black,
                                textSize: 15)
                          ],
                        ),
                        onPressed: () {
                          Navigator.pushNamed(context, PhoneAuthScreen.id);
                        },
                      ),
                    ),
                  ),*/
                  SignInButton(
                    Buttons.google,
                    onPressed: () async {
                      User? user =
                          await AuthService.signinWithGoogle(context: context);
                      if (user != null) {
                        //Login success
                        PhoneAuthService _authentification = PhoneAuthService();
                        _authentification.addUser(context, user.uid);
                      }
                    },
                  ),
                  SignInButton(
                    Buttons.facebook,
                    onPressed: () {},
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextWidget(
                      text: "OR",
                      color: Colors.white,
                      textSize: 17,
                      isTile: true,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size(220, 40),
                          backgroundColor: Colors.black54
                      ),
                      child: Text(
                        "Login with Email ",
                        style: TextStyle(
                            color: Colors.white,
                            ),
                      ),
                      onPressed: () {
                        Navigator.pushNamed(context, "/login");
                      },
                    ),
                  ),
                ],
              ),
            ),
          )),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              "If you continue, you are accepting\nTerms and Condition and Privacy Policy",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white, fontSize: 10),
            ),
          )
        ],
      ),
    );
  }
}
