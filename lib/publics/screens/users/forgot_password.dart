import 'package:barika/constants/colors.dart';
import 'package:barika/publics/widgets/text_widget.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../../constants/language_constants.dart';
import '../../widgets/rounded-tems-folder/rounded_button.dart';
import '../../widgets/rounded-tems-folder/text_field_container.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({Key? key}) : super(key: key);

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  final _emailTextController = TextEditingController();

  @override
  void dispose() {
    _emailTextController.dispose();
    super.dispose();
  }

  //to create forgot password method
  void _forgotPassFCT() async {
    if (_emailTextController.text.isEmpty ||
        !_emailTextController.text.contains("@")) {
      //To create errorDialog message
    } else {
      setState(() {});
      try {
        await FirebaseAuth.instance.sendPasswordResetEmail(
            email: _emailTextController.text.toLowerCase());
        //to show a toast message on screen
        Fluttertoast.showToast(
            msg: "An email has been sent to your address",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.CENTER,
            timeInSecForIosWeb: 1,
            backgroundColor: Colors.grey.shade600,
            textColor: Colors.white);
        //To create errorDialog message
      }on FirebaseException catch (error) {
         setState(() {

         });
      } catch(error){
         setState(() {

         });
      }finally{
        setState(() {

        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0.0,
        backgroundColor: kPrimaryColor,
        title: Text("Barika"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(child: TextWidget(text: '${translation(context).sendUsYourEmail}', color: Colors.grey, textSize: 16)),
          TextWidget(text: '${translation(context).weWillSendLink}', color: Colors.grey, textSize: 16),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFieldContainer(
              child: TextFormField(
                controller: _emailTextController,
                cursorColor: kPrimaryColor,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  hintText: '${translation(context).email}',
                  hintStyle: TextStyle(fontFamily: 'OpenSans'),
                  // prefix icon
                  //icon: Icon(Icons.email),
                  icon: Icon(
                    Icons.email,
                    color: kPrimaryColor,
                  ),
                ),
              ),
          ),
            ),
          SizedBox(height: 30,),
          RoundedButton(
              text: '${translation(context).resetNow}',
              press: () {
                _forgotPassFCT();
              }),
        ],
      ),
    );
  }
}
