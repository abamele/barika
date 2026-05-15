import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:legacy_progress_dialog/legacy_progress_dialog.dart';
import 'package:provider/provider.dart';

import '../../../components/page_title_bar.dart';
import '../../../components/under_part.dart';
import '../../../components/upside.dart';
import '../../../constants/colors.dart';
import '../../../constants/language_constants.dart';
import '../../../constants/phone_number_format.dart';
import '../../../models/users.dart';
import '../../../provider/auth_provider.dart';
import '../../../services/auth_service.dart';
import '../../widgets/rounded-tems-folder/rounded_button.dart';
import '../../widgets/rounded-tems-folder/text_field_container.dart';
import 'login_page.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({Key? key}) : super(key: key);

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  Users _users = new Users();
  Authentication _authentication = new Authentication();
  final UsNumberTextInputFormatter _phoneNumberFormatter =
      UsNumberTextInputFormatter();

  Uint8List webImage = Uint8List(8);

  bool showPassword = true;
  bool showConfirmPassword = true;
  final TextEditingController _passwordController = new TextEditingController();
/*// initstate
  @override
  void initState() {
    AuthNotifier authNotifier =
        Provider.of<AuthNotifier>(context, listen: false);
    // initialize current user
    _authentication.initializeCurrentUser(authNotifier, context);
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

  void _submitForm() {
    //var s = _users.password;
    /*if (s != null) {
      var len = s.length; // Safe
    }*/
    if (!_formKey.currentState!.validate()) {
      return;
    }
    _formKey.currentState!.save();
    RegExp regExp = new RegExp(
        r'^([a-zA-Z0-9_\-\.]+)@([a-zA-Z0-9_\-\.]+)\.([a-zA-Z]{2,5})$');
    AuthNotifier authNotifier =
        Provider.of<AuthNotifier>(context, listen: false);
    if (_users.firstName!.length < 3) {
      toast("Name must have atleast 3 characters");
    } else if (_users.lastName!.length < 3) {
      toast("Name must have atleast 3 characters");
    } else if (!regExp.hasMatch(_users.email!)) {
      toast("Warning! Enter a valid Email ID");
    } /*else if (_users.address!.length != 11) {
      toast("Contact number length must be 11");
    }*/
    else if (_users.address!.length < 3) {
      toast("Address must have atleast 3 characters");
    } else if (_users.password!.length < 8) {
      toast("Password must have atleast 8 characters");
    } else if (_passwordController.text.toString() != _users.password) {
      toast("Confirm password does'nt match your password");
    } else {
      _users.role = 'user';
      _authentication.signup(_users, authNotifier, context);
      print("Success");
    }
  }

  @override
  Widget build(BuildContext context) {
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
                  imgUrl: "assets/register.png",
                ),
                 PageTitleBar(title: '${translation(context).createNewAccount}'),
                Padding(
                  padding: const EdgeInsets.only(top: 300.0),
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
                        /*                  const SizedBox(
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
                            "${translation(context).createNewAccount}",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontFamily: 'OpenSans',
                                fontSize: 20,
                                letterSpacing: 1,
                                fontWeight: FontWeight.bold,
                                color: Color(0xfff575861)),
                          ),
                        ),*/
                        Padding(
                          padding: const EdgeInsets.only(top: 15.0),
                          child: Form(
                            key: _formKey,
                            child: Column(
                              children: [
                                TextFieldContainer(
                                  child: TextFormField(
                                    cursorColor: kPrimaryColor,
                                    decoration: InputDecoration(
                                        icon: Icon(
                                          Icons.person,
                                          color: kPrimaryColor,
                                        ),
                                        hintText: "${translation(context).firstName}",
                                        hintStyle: const TextStyle(
                                            fontFamily: 'OpenSans'),
                                        border: InputBorder.none),
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return '${translation(context).thisFieldIsRequired}';
                                      } else {
                                        return null;
                                      }
                                    },
                                    autovalidateMode:
                                        AutovalidateMode.onUserInteraction,
                                    onSaved: (newValue) {
                                      _users.firstName = newValue!;
                                    },
                                    keyboardType: TextInputType.name,
                                  ),
                                ),
                                TextFieldContainer(
                                  child: TextFormField(
                                    cursorColor: kPrimaryColor,
                                    decoration: InputDecoration(
                                        icon: Icon(
                                          Icons.person,
                                          color: kPrimaryColor,
                                        ),
                                        hintText: "${translation(context).lastName}",
                                        hintStyle: const TextStyle(
                                            fontFamily: 'OpenSans'),
                                        border: InputBorder.none),
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return '${translation(context).thisFieldIsRequired}';
                                      } else {
                                        return null;
                                      }
                                    },
                                    autovalidateMode:
                                        AutovalidateMode.onUserInteraction,
                                    onSaved: (newValue) {
                                      _users.lastName = newValue!;
                                    },
                                    keyboardType: TextInputType.name,
                                  ),
                                ),
                                TextFieldContainer(
                                  child: TextFormField(
                                    cursorColor: kPrimaryColor,
                                    decoration: InputDecoration(
                                        icon: Icon(
                                          Icons.email,
                                          color: kPrimaryColor,
                                        ),
                                        hintText: "${translation(context).email}",
                                        hintStyle: const TextStyle(
                                            fontFamily: 'OpenSans'),
                                        border: InputBorder.none),
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return '${translation(context).thisFieldIsRequired}';
                                      } else {
                                        return null;
                                      }
                                    },
                                    autovalidateMode:
                                        AutovalidateMode.onUserInteraction,
                                    onSaved: (newValue) {
                                      _users.email = newValue!;
                                    },
                                    keyboardType: TextInputType.emailAddress,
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
                                      hintText: '${translation(context).password}',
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
                                      _passwordController.text = newvalue!;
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
                                      hintText: '${translation(context).passwordConfirm}',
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
                                TextFieldContainer(
                                  child: TextFormField(
                                    cursorColor: kPrimaryColor,
                                    decoration: InputDecoration(
                                        icon: Icon(
                                          Icons.phone,
                                          color: kPrimaryColor,
                                        ),
                                        hintText: "(546) xxx-xxxx",
                                        hintStyle: const TextStyle(
                                            fontFamily: 'OpenSans'),
                                        border: InputBorder.none),
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return '${translation(context).thisFieldIsRequired}';
                                      } else {
                                        return null;
                                      }
                                    },
                                    autovalidateMode:
                                        AutovalidateMode.onUserInteraction,
                                    onSaved: (newValue) {
                                      _users.phoneNumber = newValue!;
                                    },
                                    keyboardType: TextInputType.number,
                                    inputFormatters: [
                                      FilteringTextInputFormatter.allow(
                                          RegExp("[0-9]")),
                                      LengthLimitingTextInputFormatter(10),
                                      _phoneNumberFormatter
                                    ],
                                  ),
                                ),
                                TextFieldContainer(
                                  child: TextFormField(
                                    cursorColor: kPrimaryColor,
                                    maxLines: 4,
                                    decoration: InputDecoration(
                                        /* icon: Icon(
                                          IconlyBold.location,
                                          color: kPrimaryColor,
                                        ),*/
                                        hintText: "${translation(context).address}",
                                        hintStyle: const TextStyle(
                                            fontFamily: 'OpenSans'),
                                        border: InputBorder.none),
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return '${translation(context).thisFieldIsRequired}';
                                      } else {
                                        return null;
                                      }
                                    },
                                    autovalidateMode:
                                        AutovalidateMode.onUserInteraction,
                                    onSaved: (newValue) {
                                      _users.address = newValue!;
                                    },
                                    keyboardType: TextInputType.text,
                                  ),
                                ),
                                /*RoundedInputField(
                                    hintText: "Email", icon: Icons.email),
                                 RoundedInputField(
                                    hintText: "Name", icon: Icons.person),
                                const RoundedPasswordField(),*/
                                RoundedButton(
                                    text: '${translation(context).register}',
                                    press: () {
                                      // submit function
                                      _submitForm();
                                      /*f (_formKey.currentState!.validate()) {
                                        _formKey.currentState!.save();
                                        AuthServices.signupUser(
                                            email, name, password, context);
                                      }*/
                                    }),
                                const SizedBox(
                                  height: 10,
                                ),
                                UnderPart(
                                  title: "${translation(context).alreadyHaveAnAccount}",
                                  navigatorText: "${translation(context).loginHere}",
                                  onTap: () {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) => LoginPage()));
                                  },
                                ),
                                const SizedBox(
                                  height: 20,
                                ),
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
