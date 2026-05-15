import 'package:barika/constants/colors.dart';
import 'package:barika/publics/widgets/text_widget.dart';
import 'package:barika/services/phone_service.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:legacy_progress_dialog/legacy_progress_dialog.dart';

import '../../../constants/language_constants.dart';

class PhoneAuthScreen extends StatefulWidget {
  PhoneAuthScreen({Key? key}) : super(key: key);
  static const String id = "Phone-AuthScreen";

  @override
  State<PhoneAuthScreen> createState() => _PhoneAuthScreenState();
}

class _PhoneAuthScreenState extends State<PhoneAuthScreen> {
  var countryCodeController = TextEditingController(text: "+90");

  var phoneNumberController = TextEditingController();
  String countyText = '0';
  bool isValid = false;

  PhoneAuthService _service = PhoneAuthService();

/*  showAlertDialog(BuildContext context) {
    AlertDialog aler = AlertDialog(
      content: Row(
        children: [
          CircularProgressIndicator(
            valueColor:
                AlwaysStoppedAnimation<Color>(Theme.of(context).primaryColor),
          ),
          SizedBox(
            height: 8,
          ),
          Text("Please wait")
        ],
      ),
    );
    showDialog(
        barrierDismissible: false,
        context: context,
        builder: (context) {
          return aler;
        });
  }*/

/*  @override
  void dispose() {
    //it will close alert dialog
    showAlertDialog(context);
    super.dispose();
  }*/

  @override
  Widget build(BuildContext context) {
    //Create an instance of ProgressDialog
    ProgressDialog progressDialog = ProgressDialog(
      context: context,
      backgroundColor: Colors.white,
      textColor: Colors.black,
      loadingText: 'Please wait...',
      //progressIndicatorColor: Theme.of(context).primaryColor,
    );
    return Scaffold(
      appBar: AppBar(
        elevation: 0.0,
        backgroundColor: kPrimaryColor,
        title: Text("Login"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 40,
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
                text: "${translation(context).enterYourPhone}",
                color: Colors.black,
                textSize: 30,
                isTile: true,
              ),
              Text(
                "${translation(context).weWillSendSonfirmation}",
                style: TextStyle(color: Colors.grey),
              ),
              Row(
                children: [
                  CountryCodePicker(
                    initialSelection: 'TR',
                    textStyle: TextStyle(fontSize: 17),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Expanded(
                      flex: 3,
                      child: TextFormField(
                        autofocus: true,
                        maxLength: 10,
                        keyboardType: TextInputType.number,
                        controller: phoneNumberController,
                        decoration: InputDecoration(
                            contentPadding: EdgeInsets.all(22),
                            counterText: "${countyText} / 10",
                            counterStyle: TextStyle(fontSize: 10),
                            labelText: "${translation(context).number} ",
                            hintText: "${translation(context).enterYourPhone}",
                            hintStyle:
                                TextStyle(color: Colors.grey, fontSize: 10)),
                        onChanged: (value) {
                          if (value.length == 10) {
                            setState(() {
                              isValid = true;
                            });
                          }
                          if (value.length < 10) {
                            isValid = false;
                          }
                        },
                      )),
                ],
              ),
              SizedBox(
                height: 40,
              ),
              Center(
                child: AbsorbPointer(
                  absorbing: isValid ? false : true,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        minimumSize: Size(290, 50), backgroundColor: kPrimaryColor),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: TextWidget(
                        text: "${translation(context).next}",
                        color: Colors.white,
                        textSize: 17,
                        isTile: true,
                      ),
                    ),
                    onPressed: () {
                      String number =
                          "${countryCodeController.text}${phoneNumberController.text}";
                      progressDialog.show();
                      _service
                          .verifyPhoneNumber(context, number)
                          .then((value) => progressDialog.dismiss());
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
