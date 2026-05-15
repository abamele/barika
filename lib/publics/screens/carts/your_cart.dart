import 'dart:math';
import 'package:barika/constants/colors.dart';
import 'package:barika/models/product_model.dart';
import 'package:barika/publics/screens/carts/singleItem.dart';
import 'package:barika/publics/screens/carts/cart-provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../constants/language_constants.dart';

import '../../widgets/text_widget.dart';
import '../check-out/delivery-details/delivery-details.dart';
import 'cart-submit.dart';

class ReviewCart extends StatefulWidget {
  bool isVisible;
  ReviewCart({Key? key, required this.isVisible}) : super(key: key);

  @override
  State<ReviewCart> createState() => _ReviewCartState();
}

class _ReviewCartState extends State<ReviewCart> {
  List<ProductModel> cartDataList = [];

  CartProvider? cartProvider;

  User? user = FirebaseAuth.instance.currentUser;

  String productId = "";

  String? newProductId;

  //bool _isVisible = false;

  showAlertDialog(BuildContext context, ProductModel delete) {
    // set up the buttons
    Widget cancelButton = ElevatedButton(
      style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
      child: Text("No"),
      onPressed: () {
        Navigator.of(context).pop();
      },
    );
    Widget continueButton = ElevatedButton(
      style: ElevatedButton.styleFrom(backgroundColor: kPrimaryColor),
      child: Text("Yes"),
      onPressed: () {
        cartProvider?.cartDataDelete(delete.productId);
        Navigator.of(context).pop();
      },
    );

    // set up the AlertDialog
    AlertDialog alert = AlertDialog(
        content: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.all(20.0),
          child: Center(child: Text("Are you sur to delete this product?")),
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            cancelButton,
            continueButton,
          ],
        ),
      ],
    ));

    // show the dialog
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }

  String dateAdded = DateFormat('dd/MM/yyyy ').format(DateTime.now());

  String timeAdded = DateFormat('hh:mm:ss').format(DateTime.now());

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

  @override
  Widget build(BuildContext context) {
    cartProvider = Provider.of<CartProvider>(context);
    cartProvider?.getCartData();
    return Scaffold(
      appBar: AppBar(
          backgroundColor: kPrimaryColor,
          elevation: 0.0,
          title: Center(
              child: Text(
                  "${translation(context).myCart} (${cartProvider?.cartItems.length})"))),
      /*actions: [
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
                  itemCount: cartProvider!.cartCounter,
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
      drawer: NavberWidget(),*/
      body: cartProvider!.cartItems.isEmpty
          ? Center(child: Text("NO DATA"))
          : ListView(
              children: [
                /*Row(
            children: [
              IconButton(
                icon: Icon(
                  CupertinoIcons.chevron_back,
                  size: 30,
                ),
                onPressed: () {
                  Navigator.pushNamed(context, "/home");
                },
              ),
              Expanded(
                child: ListTile(
                  title: Center(
                    child: TextWidget(
                      text: "${translation(context).myCart}",
                      color: Colors.black,
                      textSize: 20,
                      isTile: true,
                    ),
                  ),
                  onTap: () {
                    Navigator.pushNamed(context, "/home");
                  },
                ),
              ),
            ],
          ),
          Divider(
            thickness: 2,
          ),*/
                ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: cartProvider!.cartItems.length,
                  itemBuilder: (context, index) {
                    productId = cartProvider!.cartItems[index].productId!;
                    return SingleItem(
                      isBool: true,
                      wishList: false,
                      productModel: cartProvider!.cartItems[index],
                      onDelete: () {
                        //showAlertDialog(context, data);
                        cartProvider?.cartDataDelete(
                            cartProvider!.cartItems[index].productId);
                      },
                    );
                  },
                ),
              ],
            ),
      bottomNavigationBar: Container(
        color: Colors.white,
        height: MediaQuery.of(context).size.height * 0.12,
        child: ListTile(
          title: TextWidget(
            text: "${translation(context).totalAount}",
            color: Colors.black,
            textSize: 18,
            isTile: true,
          ),
          subtitle: TextWidget(
            text: "\$${cartProvider?.sumCart().toStringAsFixed(2)}",
            color: Colors.black,
            textSize: 18,
            isTile: true,
          ),
          trailing: cartProvider!.cartItems.isEmpty
              ? null
              : Visibility(
                  visible: widget.isVisible = true,
                  child: Container(
                    width: MediaQuery.of(context).size.width * 0.5,
                    child: MaterialButton(
                      height: 50,
                      child: TextWidget(
                        text: "${translation(context).submit}",
                        color: Colors.white,
                        textSize: 17,
                        isTile: true,
                      ),
                      color: crimsonColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          30,
                        ),
                      ),
                      onPressed: () async {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => DeliveryDetails()));
                      },
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}
