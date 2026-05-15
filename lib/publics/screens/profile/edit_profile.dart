import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_badged/flutter_badge.dart';
import 'package:provider/provider.dart';

import '../../../constants/colors.dart';
import '../../../constants/language_constants.dart';
import '../../../provider/category_provider.dart';
import '../../../provider/user_provider.dart';
import '../../widgets/navbar_widget.dart';
import '../../widgets/text_widget.dart';
import '../carts/cart-provider.dart';

class EditProfile extends StatefulWidget {
  UserProvider userProvider;
  EditProfile({Key? key, required this.userProvider}) : super(key: key);

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  @override
  void initState() {
    CategoryProvider cartProvider = Provider.of(context, listen: false);
    cartProvider.getCartData();
    cartProvider.counter;
    super.initState();
  }


  Future<void> updateUserProfile(context) async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      await widget.userProvider.updateUserData(
        userId: widget.userProvider.currentUserData?.userId,
        firstName: widget.userProvider.currentUserData?.firstName,
        lastName: widget.userProvider.currentUserData?.lastName,
        email: widget.userProvider.currentUserData?.email,
        phoneNumber: widget.userProvider.currentUserData?.phoneNumber,
        address: widget.userProvider.currentUserData?.address,
      ).then((value) => showDialog(
          context: context,
          builder: (context) {
            return AlertDialog(
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      "${translation(context).updatedSuccess}",
                      style: TextStyle(color: kPrimaryColor),
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 20.0),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
                          child: Text(
                            "close",
                            style: TextStyle(color: Colors.white),
                          ),
                          onPressed: () {
                            Navigator.pop(context);
                          },
                        ),
                      ),
                    ],
                  )
                ],
              ),
            );
          }));
      print("Kullanıcı profili güncellendi.");
    }
  }

  @override
  Widget build(BuildContext context) {
    CartProvider cartProvider = Provider.of(context);
    UserProvider userProvider = Provider.of(context);
    cartProvider.getCartData();
    Size size = MediaQuery.of(context).size;
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: kPrimaryColor,
          elevation: 0.0,
          title: Text("Barika Drinks"),
          actions: [
            InkWell(
              child: Padding(
                padding: const EdgeInsets.only(right: 8.0, left: 8.0),
                child: Center(
                  child: Icon(
                    CupertinoIcons.person,
                    size: 30,
                  ),
                ),
              ),
              onTap: () async {
                await Navigator.pushNamed(context, "/profile");
              },
            ),
            InkWell(
              child: Padding(
                padding: const EdgeInsets.only(right: 8.0, left: 8.0),
                child: Center(
                  child: Icon(
                    CupertinoIcons.heart,
                    size: 30,
                  ),
                ),
              ),
              onTap: () async {
                await Navigator.pushNamed(context, "/wishlist");
              },
            ),
            InkWell(
              child: Padding(
                padding: const EdgeInsets.only(right: 20.0, left: 8.0),
                child: Center(
                  child: FlutterBadge(
                    itemCount: cartProvider.cartCounter,
                    icon: Icon(
                      CupertinoIcons.cart,
                      size: 30,
                    ),
                  ),
                ),
              ),
              onTap: () async {
                await Navigator.pushNamed(context, "/cart");
              },
            ),
          ],
        ),
        drawer: NavberWidget(),
        body: SizedBox(
          width: size.width,
          height: size.height,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  children: [
                    IconButton(
                      icon: Icon(
                        CupertinoIcons.chevron_back,
                        size: 30,
                      ),
                      onPressed: () {
                        Navigator.pushNamed(context, "/profile");
                      },
                    ),
                    Expanded(
                      child: ListTile(
                        title: Center(
                          child: TextWidget(
                            text: "${translation(context).accountInformation}",
                            color: Colors.black,
                            textSize: 20,
                            isTile: true,
                          ),
                        ),
                        onTap: () {
                          Navigator.pushNamed(context, "/profile");
                        },
                      ),
                    ),
                  ],
                ),
                Divider(
                  thickness: 2,
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 15.0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              flex: 3,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(left: 8.0),
                                    child: Text(
                                        "${translation(context).firstName}",
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 18)),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Container(
                                      decoration:
                                          BoxDecoration(color: greyWhiteColor),
                                      child: TextFormField(
                                        initialValue: widget.userProvider
                                            .currentUserData?.firstName,
                                        cursorColor: kPrimaryColor,
                                        decoration: InputDecoration(
                                            hintText:
                                                "${translation(context).firstName}",
                                            hintStyle: const TextStyle(
                                                fontFamily: 'OpenSans'),
                                            border: OutlineInputBorder()),
                                        validator: (value) {
                                          return null;
                                        },
                                        onSaved: (newValue) {
                                          widget.userProvider.currentUserData?.firstName = newValue;
                                        },
                                        keyboardType: TextInputType.name,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              flex: 3,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(left: 8.0),
                                    child: Text(
                                        "${translation(context).lastName}",
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 18)),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Container(
                                      decoration:
                                          BoxDecoration(color: greyWhiteColor),
                                      child: TextFormField(
                                        initialValue: widget.userProvider
                                            .currentUserData?.lastName,
                                        cursorColor: kPrimaryColor,
                                        decoration: InputDecoration(
                                            hintText:
                                                "${translation(context).lastName}",
                                            hintStyle: const TextStyle(
                                                fontFamily: 'OpenSans'),
                                            border: OutlineInputBorder()),
                                        validator: (value) {
                                          return null;
                                        },
                                        onSaved: (newValue) {
                                          widget.userProvider.currentUserData?.lastName = newValue!;
                                        },
                                        keyboardType: TextInputType.name,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 8.0),
                              child: Text(
                                "${translation(context).email}",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 18),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                decoration:
                                    BoxDecoration(color: greyWhiteColor),
                                child: TextFormField(
                                  initialValue: widget
                                      .userProvider.currentUserData?.email,
                                  cursorColor: kPrimaryColor,
                                  decoration: InputDecoration(
                                      hintText: "${translation(context).email}",
                                      hintStyle: const TextStyle(
                                          fontFamily: 'OpenSans'),
                                      border: OutlineInputBorder()),
                                  validator: (value) {
                                    return null;
                                  },
                                  onSaved: (newValue) {
                                    widget.userProvider.currentUserData?.email = newValue!;
                                  },
                                  keyboardType: TextInputType.emailAddress,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 8.0),
                              child: Text(
                                "${translation(context).phoneNumber}",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 18),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                decoration:
                                    BoxDecoration(color: greyWhiteColor),
                                child: TextFormField(
                                  initialValue: widget.userProvider
                                      .currentUserData?.phoneNumber,
                                  cursorColor: kPrimaryColor,
                                  decoration: InputDecoration(
                                      hintText:
                                          "${translation(context).phoneNumber}",
                                      hintStyle: const TextStyle(
                                          fontFamily: 'OpenSans'),
                                      border: OutlineInputBorder()),
                                  validator: (value) {
                                    return null;
                                  },
                                  onSaved: (newValue) {
                                    widget.userProvider.currentUserData?.phoneNumber = newValue!;
                                  },
                                  keyboardType: TextInputType.emailAddress,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 8.0),
                              child: Text(
                                "${translation(context).address}",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 18),
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(color: greyWhiteColor),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: TextFormField(
                                  initialValue: widget
                                      .userProvider.currentUserData?.address,
                                  cursorColor: kPrimaryColor,
                                  maxLines: 4,
                                  decoration: InputDecoration(
                                      hintText:
                                          "${translation(context).address}",
                                      hintStyle: const TextStyle(
                                          fontFamily: 'OpenSans'),
                                      border: OutlineInputBorder()),
                                  validator: (value) {
                                    return null;
                                  },
                                  onSaved: (newValue) {
                                    widget.userProvider.currentUserData?.address = newValue!;
                                  },
                                  keyboardType: TextInputType.text,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Container(
                          margin: const EdgeInsets.symmetric(vertical: 10),
                          width: size.width * 0.8,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(29),
                            child: newElevatedButton(),
                          ),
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
        ),
      ),
    );
  }

  Widget newElevatedButton() {
    return ElevatedButton(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _isLoading
              ? Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "Loading...",
                  style: TextStyle(color: Colors.white),
                ),
              ),
              CircularProgressIndicator(
                color: Colors.white,
                backgroundColor: Colors.blueAccent,
              ),
            ],
          )
              : TextWidget(
            text: "${translation(context).submit}",
            color: Colors.white,
            textSize: 17,
            isTile: true,
          ),
        ],
      ),
      style: ElevatedButton.styleFrom(
          backgroundColor: kPrimaryColor,
          padding: const EdgeInsets.symmetric(horizontal: 40,vertical: 20),
          textStyle: TextStyle(
              letterSpacing: 2,
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
              fontFamily: 'OpenSans'
          )
      ),
      onPressed: () {
        setState(() {
          _isLoading = true;
        });
        Future.delayed(Duration(seconds: 3), (){
          setState(() {
            updateUserProfile(context);
          });
          _isLoading = false;
        });
      },
    );
  }
}
