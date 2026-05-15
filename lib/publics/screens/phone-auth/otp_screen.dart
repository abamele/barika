import 'package:barika/publics/screens/phone-auth/phone_auth_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../constants/language_constants.dart';
import '../../../services/phone_service.dart';
import '../../widgets/text_widget.dart';

class OTPScreen extends StatefulWidget {
  OTPScreen({Key? key, required this.number, required this.verifId})
      : super(key: key);
  String number;
  String verifId;

  @override
  State<OTPScreen> createState() => _OTPScreenState();
}

class _OTPScreenState extends State<OTPScreen> {
  PhoneAuthService _service=PhoneAuthService();

  var text1 = TextEditingController();
  var text2 = TextEditingController();
  var text3 = TextEditingController();
  var text4 = TextEditingController();
  var text5 = TextEditingController();
  var text6 = TextEditingController();

  bool _loading = false;
  String error="";
  Future<void> phoneCredential(BuildContext context, String otp) async {
    FirebaseAuth auth = FirebaseAuth.instance;
    try {
      PhoneAuthCredential credential = PhoneAuthProvider.credential(
          verificationId: widget.verifId, smsCode: otp);
      //need to otp validated or not
      final User? user = (await auth.signInWithCredential(credential)).user;
      if (user != null) {
        //signed in
        _service.addUser(context, user.uid); // go to next Screen;

      } else {
        if(mounted){
          setState(() {
            error = 'Login faild';
          });
        }
      }
    } catch (e) {
      print(e.toString());
      if(mounted){
        setState(() {
          error = 'Invalid OTP';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final node = FocusScope.of(context);
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 70,
              ),
              CircleAvatar(
                radius: 30,
                backgroundColor: Colors.red.shade200,
                child: Icon(
                  CupertinoIcons.person_alt_circle,
                  size: 60,
                  color: Colors.red,
                ),
              ),
              SizedBox(
                height: 12,
              ),
              TextWidget(
                text: "${translation(context).welcomeBack}",
                color: Colors.black,
                textSize: 30,
                isTile: true,
              ),
              Row(
                children: [
                  Expanded(
                    child: RichText(
                      text: TextSpan(
                          text: '${translation(context).weSentDigit}',
                          style: TextStyle(color: Colors.grey, fontSize: 16),
                          children: [
                            TextSpan(
                                text: '${widget.number}',
                                style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16, ))
                          ]),
                    ),
                  ),
                  InkWell(
                    child: Icon(Icons.edit),
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => PhoneAuthScreen()));
                    },
                  )
                ],
              ),
              SizedBox(height: 15,),
              Row(
                children: [
                  Expanded(
                      child: TextFormField(
                    controller: text1,
                    textAlign: TextAlign.center,
                    textInputAction: TextInputAction.next,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(border: OutlineInputBorder()),
                    onChanged: (value) {
                      if (value.length == 1) {
                        node.nextFocus();
                      }
                    },
                  )),
                  SizedBox(
                    width: 10,
                  ),
                  Expanded(
                      child: TextFormField(
                    controller: text2,
                    textAlign: TextAlign.center,
                    textInputAction: TextInputAction.next,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(border: OutlineInputBorder()),
                    onChanged: (value) {
                      if (value.length == 1) {
                        node.nextFocus();
                      }
                    },
                  )),
                  SizedBox(
                    width: 10,
                  ),
                  Expanded(
                      child: TextFormField(
                    controller: text3,
                    textAlign: TextAlign.center,
                    textInputAction: TextInputAction.next,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(border: OutlineInputBorder()),
                    onChanged: (value) {
                      if (value.length == 1) {
                        node.nextFocus();
                      }
                    },
                  )),
                  SizedBox(
                    width: 10,
                  ),
                  Expanded(
                      child: TextFormField(
                    controller: text4,
                    textAlign: TextAlign.center,
                    textInputAction: TextInputAction.next,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(border: OutlineInputBorder()),
                    onChanged: (value) {
                      if (value.length == 1) {
                        node.nextFocus();
                      }
                    },
                  )),
                  SizedBox(
                    width: 10,
                  ),
                  Expanded(
                      child: TextFormField(
                    controller: text5,
                    textAlign: TextAlign.center,
                    textInputAction: TextInputAction.next,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(border: OutlineInputBorder()),
                    onChanged: (value) {
                      if (value.length == 1) {
                        node.nextFocus();
                      }
                    },
                  )),
                  SizedBox(
                    width: 10,
                  ),
                  Expanded(
                      child: TextFormField(
                    controller: text6,
                    textAlign: TextAlign.center,
                    textInputAction: TextInputAction.next,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(border: OutlineInputBorder()),
                    onChanged: (value) {
                      if (value.length == 1) {
                        if (text1.text.length == 1) {
                          if (text2.text.length == 1) {
                            if (text3.text.length == 1) {
                              if (text4.text.length == 1) {
                                if (text5.text.length == 1) {
                                  if (text6.text.length == 1) {
                                    //this is the OPT we have received
                                    String _otp =
                                        '${text1.text}${text2.text}${text3.text}${text4.text}${text5.text}${text6.text}';
                                    setState(() {
                                      _loading = true;
                                    });
                                    phoneCredential(context, _otp);
                                  }
                                }
                              }
                            }
                          }
                        }
                      } else {
                        setState(() {
                          _loading = false;
                        });
                      }
                    },
                  )),
                ],
              ),
              SizedBox(
                height: 18,
              ),
              if (_loading)
                Align(
                  alignment: Alignment.center,
                  child: SizedBox(
                    width: 50,
                    child: LinearProgressIndicator(
                      backgroundColor: Colors.grey.shade200,
                      valueColor: AlwaysStoppedAnimation<Color>(
                          Theme.of(context).primaryColor),
                    ),
                  ),
                ),
              SizedBox(
                height: 18,
              ),
              Text(
                "${error}",
                style: TextStyle(color: Colors.red),
              )
            ],
          ),
        ),
      ),
    );
  }
}
