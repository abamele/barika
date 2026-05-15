import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';

import 'package:barika/constants/colors.dart';
import 'package:barika/publics/widgets/text_widget.dart';
import 'package:flutter_badged/flutter_badge.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../components/utils.dart';
import '../../../constants/language_constants.dart';
import '../../../provider/category_provider.dart';

class SendMultipleOrder extends StatefulWidget {
  SendMultipleOrder({Key? key, required this.total}) : super(key: key);
  num total;
  @override
  State<SendMultipleOrder> createState() => _SendMultipleOrderState();
}

class _SendMultipleOrderState extends State<SendMultipleOrder> {
  bool _checkbox = false;
  bool _checkAgreement = true;
  bool _isLoading = false;

  TextEditingController _counterController = TextEditingController();
  num _number = 0;
  num _result = 0.0;

  @override
  void initState() {
    super.initState();
    _counterController.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    _counterController.removeListener(_onTextChanged);
    _counterController.dispose();
    super.dispose();
  }

  void _onTextChanged() {
    setState(() {
      _number = int.tryParse(_counterController.text) ?? 0;
      _result = _number * widget.total;
    });
  }

  // 8 haneli bir sipariş numarası oluşturma fonksiyonu
  String generateOrderNumber() {
    Random random = new Random();
    int numDigits = 8;
    String result = '';

    for (int i = 0; i < numDigits; i++) {
      result += random.nextInt(10).toString();
    }
    return result;
  }

  void _sendProductDetailsToSeller(
      String? productImage,
      String? productSpecification,
      int productMinPrice,
      num productPrice,
      String quantity,
      num result) async {
    try {
      User? user = FirebaseAuth.instance.currentUser;
      // Kullanımı
      String orderNumber = generateOrderNumber();

      final sellerData = await FirebaseFirestore.instance
          .collection('sellers')
          .doc("ycQq7fg0BgWll3I6ky7A")
          .get();
      final sellerId = sellerData['sellerId'];
      final sellerName = sellerData['sellerName'];
      final sellerEmail = sellerData['sellerEmail'];
      final sellerPhoneNumber = sellerData['sellerPhoneNumber'];

      DateTime dateAdded = DateTime.now();
      String date = DateFormat('dd/MM/yyyy ').format(dateAdded);
      String time = DateFormat('hh:mm:ss').format(dateAdded);
      // Yeni bir satıcı belgesi oluşturun
      //final yeniSaticiBelgesi = await FirebaseFirestore.instance.collection('sellers').add({});

      // Satıcı belgesinin kimliğini alın
      final saticiId = sellerId;

      // Satıcı belgesine ürün bilgilerini ekleyin
      await FirebaseFirestore.instance
          .collection('sellers')
          .doc(saticiId)
          .update({
        'products': FieldValue.arrayUnion([
          {
            'customerId': user?.uid,
            'productImage': productImage,
            'productName': productSpecification,
            'productMinOrder': productMinPrice,
            'productPrice': productPrice,
            'quantity': quantity,
            'total': result,
            'dateAdded': date,
            'timeAdded': time,
            'status': 'Have ordered',
            'orderNumber': orderNumber,
          }
        ])
      });
      showDialog(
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
                      "Submission successful!. \n\n Check supplier quotes via Email.",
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
                            Navigator.pushNamedAndRemoveUntil(
                                context, "/home", (route) => false);
                          },
                        ),
                      ),
                    ],
                  )
                ],
              ),
            );
          });
      // Kullanıcıya geri bildirim gösterin
      /*ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Satıcı bilgileri başarıyla kaydedildi.'),
        ),
      );*/
    } catch (e) {
      print('Hata: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Bir hata oluştu. Lütfen tekrar deneyin.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    CategoryProvider cartProvider = Provider.of(context);
    cartProvider.getCartData();
    cartProvider.getCartData();

    final theme = Utils(context).getTheme;
    Size size = Utils(context).screensSize;
    Color color = Utils(context).color;
    return Scaffold(
      backgroundColor: greyWhiteColor,
      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        elevation: 0.0,
        title: Text(
          "Send All Order",
        ),
        actions: [
          InkWell(
            child: Padding(
              padding: const EdgeInsets.only(right: 8.0, left: 8.0),
              child: Center(
                child: Icon(
                  IconlyBold.profile,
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
                child: FlutterBadge(
                  itemCount: cartProvider.counter,
                  icon: Icon(
                    CupertinoIcons.cart,
                    size: 30,
                  ),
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
                  itemCount: cartProvider.counter,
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
      body: ListView(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 15.0, top: 25),
                child: TextWidget(
                  text: "To:",
                  textSize: 20,
                  color: Colors.black,
                  isTile: true,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  child: CircleAvatar(
                    backgroundImage: AssetImage("assets/profile-image.jpg"),
                    radius: 30,
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 8.0, top: 25),
                    child: Text(
                      "Abdoulmadjid Attaher | Barika",
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ),
              )
            ],
          ),
          ListView.builder(
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: cartProvider.cartDataList.length,
              itemBuilder: (context, index) {
                var data = cartProvider.cartDataList[index];

                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Card(
                    elevation: 0.0,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: ListTile(
                            title: TextWidget(
                              text: "Product Details",
                              color: color,
                              textSize: 18,
                              isTile: true,
                            ),
                            subtitle: TextWidget(
                              text:
                                  "Specify your purchase details and let the supplier know you requirements.",
                              color: color,
                              textSize: 10,
                            ),
                          ),
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(15.0),
                              child: FancyShimmerImage(
                                imageUrl: "${data.productImage}",
                                width: size.width * 0.27,
                                height: size.height * 0.12,
                                boxFit: BoxFit.fill,
                              ),
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text("${data.productDescription}"),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text(
                                        "Min.Order.Qte: ${data.orderQuantity} Pieces"),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text(
                                        " \$${data.productOriginalPrice} "),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: TextWidget(
                                text: "${translation(context).quantity}: ",
                                textSize: 16,
                                color: Colors.black,
                              ),
                            ),
                            Expanded(
                              flex: 3,
                              child: TextFormField(
                                initialValue: data.orderQuantity.toString(),
                                keyboardType: TextInputType.number,
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return 'This field is required';
                                  } else if (_number < 200) {
                                    return "Minimum order request is 2000";
                                  } else {
                                    return null;
                                  }
                                },
                                autovalidateMode:
                                    AutovalidateMode.onUserInteraction,
                                decoration: InputDecoration(
                                    hintText: 'ex: 2000',
                                    border: OutlineInputBorder()),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(25.0),
                              child: TextWidget(
                                text: "\$${data.productOriginalPrice.toStringAsFixed(2)}",
                                textSize: 20,
                                color: Colors.black,
                                isTile: true,
                              ),
                            )
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(""),
                        )
                      ],
                    ),
                  ),
                );
              }),
          ListTile(
            leading: Checkbox(
              value: _checkbox,
              onChanged: (value) {
                setState(() => _checkbox = !_checkbox);
              },
            ),
            title: Text("${translation(context).recommendMatching}"),
          ),
          ListTile(
            leading: Checkbox(
              value: _checkAgreement,
              onChanged: (value) {
                setState(() => _checkAgreement = !_checkAgreement);
              },
            ),
            title: Text("${translation(context).agreeToShare}"),
          ),
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: Text("${translation(context).makeSureText}"),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(""),
          )
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(15.0),
        child: MaterialButton(
          height: 55,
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
                      text: "Send inquiry now",
                      color: Colors.white,
                      textSize: 17,
                      isTile: true,
                    ),
            ],
          ),
          color: crimsonColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              30,
            ),
          ),
          onPressed: () {
            if (_number < 2000) {
              showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Minimum order request is 2000 ",
                            style: TextStyle(color: Colors.redAccent),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 20.0),
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.grey),
                              child: Text("close"),
                              onPressed: () {
                                Navigator.pop(context);
                              },
                            ),
                          )
                        ],
                      ),
                    );
                  });
            } else {
              setState(() {
                _isLoading = true;
              });
              Future.delayed(Duration(seconds: 3), () {
                setState(() {
                  /*_sendProductDetailsToSeller(
                      widget.productModel?.productImage,
                      widget.productModel?.productSpecification,
                      widget.productModel!.productMinOrder,
                      widget.productModel!.productOriginalPrice,
                      _counterController.text,
                      _result);*/
                  _isLoading = false;
                });
              });
            }
          },
        ),
      ),
    );
  }
}
//Submission successful!
//Check supplier quotes via Email or Message Center
