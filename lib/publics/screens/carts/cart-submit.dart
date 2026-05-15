import 'dart:math';

import 'package:barika/publics/screens/carts/cart-provider.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_badged/flutter_badge.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../components/utils.dart';
import '../../../constants/colors.dart';
import '../../../constants/language_constants.dart';
import '../../../models/product_model.dart';
import '../../widgets/bottom_navigation_bar.dart';
import '../../widgets/text_widget.dart';
import '../check-out/delivery-details/delivery-details.dart';

class CartPage extends StatefulWidget {
  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  List<ProductModel> cartDataList = [];
  CartProvider? cartProvider;
  final _formKey = GlobalKey<FormState>();
  TextEditingController _controllerAdresse = TextEditingController();

  User? user = FirebaseAuth.instance.currentUser;

  String productId = "";

  String? newProductId;

  bool _checkbox = false;
  bool _checkAgreement = true;
  bool _isLoading = false;

  bool wishList = false;
  num total = 0.0;
  int count = 1;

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
    Size size = Utils(context).screensSize;
    Color color = Utils(context).color;
    getCount() {
      setState(() {
        //count = widget.productModel.orderQuantity;
      });
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        elevation: 0.0,
        title: Text("Barika"),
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
              await Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => BottomNavigationBarWidget(
                        selectedIndex: 3,
                        setLocale: (Locale locale) {},
                      )));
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
      body: ListView(
        children: [
          ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: cartProvider?.cartItems.length,
            itemBuilder: (context, index) {
              final cartItem = cartProvider?.cartItems[index];
              return Column(
                children: [
                  CheckboxListTile(
                    controlAffinity: ListTileControlAffinity.leading,
                    title: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(
                            8.0,
                          ),
                          child: FancyShimmerImage(
                            alignment: Alignment.bottomCenter,
                            imageUrl: "${cartItem?.productImage}",
                            width: size.width * 0.3,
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
                                child: TextWidget(
                                  text: "${cartItem?.productDescription!}",
                                  color: color,
                                  textSize: 17,
                                ),
                              ),
                              Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Flexible(
                                        child: Text(
                                          "\$${cartItem?.productOriginalPrice} - ",
                                          style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 17),
                                        ),
                                      ),
                                      Text(
                                        "\$${cartItem?.productDiscountPrice}",
                                        style: TextStyle(
                                            fontSize: 17,
                                            decoration:
                                                TextDecoration.lineThrough),
                                      ),
                                    ],
                                  )),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: TextWidget(
                                  text:
                                      "${cartItem?.orderQuantity} Pieces(Min.Order)",
                                  color: color,
                                  textSize: 16,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(15.0),
                                child: Text(
                                  "4 yrs CN",
                                  style: TextStyle(color: Colors.grey),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    value: cartItem?.isChecked,
                    onChanged: (value) {
                      cartProvider?.updateCartItem(cartItem!, value!);
                      updateTotalPrice(context, cartProvider!.totalPrice);
                    },
                  ),
                  Divider(
                    thickness: 3,
                  )
                ],
              );
            },
          ),
          /*Padding(
            padding: const EdgeInsets.all(8.0),
            child: Form(
              key: _formKey,
              child: TextFormField(
                controller: _controllerAdresse,
                maxLines: 4,
                decoration: InputDecoration(
                    hintText: '${translation(context).address}',
                    border: OutlineInputBorder()),
                validator: (value) {
                  if (value!.isEmpty) {
                    return '${translation(context).thisFieldIsRequired}';
                  } else {
                    return null;
                  }
                },
              ),
            ),
          ),*/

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
            text: "\$ ${cartProvider?.totalPrice.toStringAsFixed(2)}",
            color: Colors.black,
            textSize: 18,
            isTile: true,
          ),
          trailing: Container(
            width: MediaQuery.of(context).size.width * 0.5,
            child: MaterialButton(
                height: 50,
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
                color: crimsonColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    30,
                  ),
                ),
                onPressed: () async {
                  if (cartProvider!.cartItems.isEmpty) {
                    return;
                    //Fluttertoast.showToast(msg: "No Cart Data Found");
                  } else {
                    if (_formKey.currentState!.validate()) {
                      setState(() {
                        _isLoading = true;
                      });
                      List<ProductModel> newList = [];
                      QuerySnapshot cartValue = await FirebaseFirestore.instance
                          .collection("Carts")
                          .doc(FirebaseAuth.instance.currentUser?.uid)
                          .collection("YourCarts")
                          .get();
                      Future.delayed(Duration(seconds: 3), () async {
                        cartValue.docs.forEach((element) {
                          ProductModel reviewCartModel = ProductModel(
                            productId: element.get("productId"),
                            productImage: element.get("productImage"),
                            productDescription:
                                element.get("productDescription"),
                            productOriginalPrice:
                                element.get("productOriginalPrice"),
                            productDiscountPrice:
                                element.get("productDiscountPrice"),
                            orderQuantity: element.get("OrderQuantity"),
                            totalUnit: element.get("totalUnit"),
                            productCapacity: element.get("productCapacity"),
                            isChecked: false,
                          );
                          newList.add(reviewCartModel);
                        });
                        cartDataList = newList;

                        cartDataList.forEach((products) async {
                          await FirebaseFirestore.instance
                              .collection("Sellers")
                              .doc(user?.uid)
                              .collection("Products")
                              .add({
                            "productImage": products.productImage,
                            "productSpecification":
                                products.productDescription,
                            "productOriginalPrice":
                                products.productOriginalPrice,
                            "productDiscountPrice":
                                products.productDiscountPrice,
                            "OrderQuantity": products.orderQuantity,
                            "addresse": _controllerAdresse.text,
                            "productCapacity": products.productCapacity,
                            "productCapacity": products.productCapacity,
                            "sellerName": "Abdoul-Madjid Attaher",
                            "sellerEmail": "a.attaher@outlook.com",
                            "sellerPhoneNumber": "+905319453804",
                            "orderNumber": generateOrderNumber(),
                            "dateAdded": dateAdded,
                            "timeAdded": timeAdded,
                            "totalUnit": products.totalUnit,
                            "total": cartProvider?.totalPrice,
                            "status": "Have ordered"
                          }).then((value) => Navigator.pushNamedAndRemoveUntil(
                                  context, "/your-order", (route) => false));
                        });
                        _isLoading = false;
                        // Sepeti temizle
                        // Sepet belgelerini sil
                        await Future.wait(cartValue.docs
                            .map((doc) => doc.reference.delete()));
                      });
                    }
                  }
                }),
          ),
        ),
      ),
    );
  }

  void updateTotalPrice(BuildContext context, double totalPrice) async {
    CollectionReference cartCollection =
        FirebaseFirestore.instance.collection('cart');
    QuerySnapshot snapshot = await cartCollection.get();

    if (snapshot.docs.isNotEmpty) {
      DocumentSnapshot doc = snapshot.docs.first;
      await cartCollection.doc(doc.id).update({'totalPrice': totalPrice});
    } else {
      await cartCollection.add({'totalPrice': totalPrice});
    }
  }
}
