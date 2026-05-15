import 'package:barika/publics/screens/users/signup_page.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:legacy_progress_dialog/legacy_progress_dialog.dart';
import 'package:provider/provider.dart';

import '../../../components/page_title_bar.dart';
import '../../../components/under_part.dart';
import '../../../components/upside.dart';
import '../../../constants/colors.dart';
import '../../../constants/language_constants.dart';
import '../../../models/users.dart';
import '../../../provider/auth_provider.dart';
import '../../../services/auth_service.dart';
import '../../widgets/rounded-tems-folder/rounded_button.dart';
import '../../widgets/rounded-tems-folder/text_field_container.dart';
import 'forgot_password.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final ValueNotifier<Map> _loginLoading =
      ValueNotifier<Map>({"state": 0, "message": ""});
  Users _users = new Users();
  Authentication _authentication = new Authentication();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool showPassword = true;
  bool _isLoading = false;

/*  // initstate
  @override
  void initState() {
    AuthNotifier authNotifier =
    Provider.of<AuthNotifier>(context, listen: false);
    // initialize current user
    _authentication.initializeCurrentUser(authNotifier);
    super.initState();
  }*/

  void toast(String msg) {
    Fluttertoast.showToast(
      msg: msg,
      textColor: Colors.white,
      toastLength: Toast.LENGTH_SHORT,
      backgroundColor: Colors.grey,
      gravity: ToastGravity.BOTTOM,
    );
  }

  // submit form
  void _submitForm() {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    _formKey.currentState!.save();
    AuthNotifier authNotifier =
        Provider.of<AuthNotifier>(context, listen: false);
    RegExp regExp = new RegExp(
        r'^([a-zA-Z0-9_\-\.]+)@([a-zA-Z0-9_\-\.]+)\.([a-zA-Z]{2,5})$');
    if (!regExp.hasMatch(_users.email!)) {
      // toast
      //toast("Enter a valid Email ID");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: crimsonColor,
          content: Text(
            "${translation(context).enterAValidEmailID}",
            style: TextStyle(color: Colors.white),
          ),
        ),
      );
    } else if (_users.password!.length < 8) {
      //toast('Password must have atleast 8 characters');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: crimsonColor,
          content: Text(
            '${translation(context).passwordMustHave}',
            style: TextStyle(color: Colors.white),
          ),
        ),
      );
    } else {
      /*ProgressDialog(
        context: context,
        backgroundColor: Colors.white,
        textColor: Colors.black,
        loadingText: 'Please wait...',
        //progressIndicatorColor: Theme.of(context).primaryColor,
      ).show();*/
      // login function
      _authentication.login(_users, authNotifier, context);
    }
  }

  @override
  Widget build(BuildContext context) {
    //Create an instance of ProgressDialog
    ProgressDialog progressDialog = ProgressDialog(
      context: context,
      backgroundColor: Colors.white,
      textColor: Colors.black,
      loadingText: '${translation(context).pleaseWait}',
      progressIndicatorColor: Theme.of(context).primaryColor,
    );
    Size size = MediaQuery.of(context).size;
    return SafeArea(
      child: Scaffold(
        body: SizedBox(
          width: size.width,
          height: size.height,
          child: SingleChildScrollView(
            child: Stack(
              children: [
                const Upside(
                  imgUrl: "assets/login.png",
                ),
                PageTitleBar(
                    title: '${translation(context).loginToYourAccount}'),
                Padding(
                  padding: const EdgeInsets.only(top: 315.0),
                  child: Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(50),
                        topRight: Radius.circular(50),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        /* const SizedBox(
                          height: 15,
                        ),
                        iconButton(context),
                        const SizedBox(
                          height: 20,
                        ),
                        const Text(
                          "or use your email account",
                          style: TextStyle(
                              color: Colors.grey,
                              fontFamily: 'OpenSans',
                              fontSize: 13,
                              fontWeight: FontWeight.w600),
                        ),*/
                        /*Padding(
                          padding: const EdgeInsets.all(15.0),
                          child: Text(
                            "${translation(context).loginToYourAccount}",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontFamily: 'OpenSans',
                                fontSize: 20,
                                letterSpacing: 1,
                                fontWeight: FontWeight.bold,
                                color: Color(0xfff575861)),
                          ),
                        ),*/
                        Form(
                          key: _formKey,
                          child: Padding(
                            padding: const EdgeInsets.only(top: 15.0),
                            child: Column(
                              children: [
                                TextFieldContainer(
                                  child: TextFormField(
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return '${translation(context).thisFieldIsRequired}';
                                      } else {
                                        return null;
                                      }
                                    },
                                    onSaved: (newvalue) {
                                      _users.email = newvalue;
                                    },
                                    autovalidateMode:
                                        AutovalidateMode.onUserInteraction,
                                    cursorColor: kPrimaryColor,
                                    keyboardType: TextInputType.emailAddress,
                                    decoration: InputDecoration(
                                      enabledBorder: InputBorder.none,
                                      focusedBorder: InputBorder.none,
                                      hintText: '${translation(context).email}',
                                      hintStyle:
                                          TextStyle(fontFamily: 'OpenSans'),
                                      // prefix icon
                                      //icon: Icon(Icons.email),
                                      icon: Icon(
                                        Icons.email,
                                        color: kPrimaryColor,
                                      ),
                                    ),
                                  ),
                                ),
                                TextFieldContainer(
                                  child: TextFormField(
                                    obscureText: showPassword,
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return '${translation(context).thisFieldIsRequired}';
                                      } else {
                                        return null;
                                      }
                                    },
                                    autovalidateMode:
                                        AutovalidateMode.onUserInteraction,
                                    onSaved: (newvalue) {
                                      _users.password = newvalue;
                                    },
                                    cursorColor: kPrimaryColor,
                                    keyboardType: TextInputType.visiblePassword,
                                    decoration: InputDecoration(
                                      suffixIcon: IconButton(
                                          icon: Icon(
                                            (showPassword)
                                                ? Icons.visibility_off
                                                : Icons.visibility,
                                            color: kPrimaryColor,
                                          ),
                                          onPressed: () {
                                            setState(() {
                                              showPassword = !showPassword;
                                            });
                                          }),
                                      enabledBorder: InputBorder.none,
                                      focusedBorder: InputBorder.none,
                                      hintText:
                                          '${translation(context).password}',
                                      hintStyle:
                                          TextStyle(fontFamily: 'OpenSans'),
                                      // prefix icon
                                      //icon: Icon(Icons.email),
                                      icon: Icon(
                                        Icons.lock,
                                        color: kPrimaryColor,
                                      ),
                                    ),
                                  ),
                                ),
                                //switchListTile(),
                                RoundedButton(
                                    text: '${translation(context).login}',
                                    press: () {
                                      // submit function
                                      _submitForm();
                                      /*Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                          const HomePage()));*/
                                    }),
                                const SizedBox(
                                  height: 10,
                                ),
                                UnderPart(
                                  title:
                                      "${translation(context).dontHaveAnAccount}",
                                  navigatorText:
                                      "${translation(context).registerHere}",
                                  onTap: () {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                const SignUpScreen()));
                                  },
                                ),
                                const SizedBox(
                                  height: 20,
                                ),
                                InkWell(
                                  child: Text(
                                    '${translation(context).forgotPassword}',
                                    style: TextStyle(
                                        color: kPrimaryColor,
                                        fontFamily: 'OpenSans',
                                        fontWeight: FontWeight.w600,
                                        fontSize: 15),
                                  ),
                                  onTap: () {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                ForgotPassword()));
                                  },
                                ),
                                const SizedBox(
                                  height: 20,
                                )
                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
