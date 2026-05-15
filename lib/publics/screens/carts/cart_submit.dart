import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:msh_checkbox/msh_checkbox.dart';
import 'package:provider/provider.dart';

import '../../../components/utils.dart';
import '../../../constants/colors.dart';
import '../../../constants/language_constants.dart';

import '../../widgets/text_widget.dart';
import 'cart-provider.dart';

class CartPage extends StatefulWidget {
  @override
  _CartPageState createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  List cartData=[];

  CartProvider? cartProvider;
  bool wishList = false;
  num total = 0.0;
  int count = 1;

  List<CartItem> cartItems = [
    CartItem(name: 'Ürün 1', price: 10.0, quantity: 1, isChecked: false),
    CartItem(name: 'Ürün 2', price: 20.0, quantity: 2, isChecked: false),
    CartItem(name: 'Ürün 3', price: 15.0, quantity: 3, isChecked: false),
  ];

  double get totalPrice {
    double total = 0;
    for (var item in cartItems) {
      if (item.isChecked) {
        total += item.totalPrice;
      }
    }
    return total;
  }
  /*"getCount() {
    setState(() {
      count = widget.productModel.orderQuantity;
    });
  }*/


  void updateTotalPrice(BuildContext context, num? totalPrice) async{
    CollectionReference cartCollection = FirebaseFirestore.instance
        .collection("Carts");
    QuerySnapshot snapshot = await cartCollection.doc(FirebaseAuth.instance.currentUser?.uid)
        .collection("YourCarts").get();

    if (snapshot.docs.isNotEmpty) {
      DocumentSnapshot doc = snapshot.docs.first;
      await cartCollection.doc(doc.id).update({'totalPrice': totalPrice});
    } else {
      await cartCollection.add({'totalPrice': totalPrice});
    }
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
        title: Text('Sepet'),
      ),
      body: ListView.builder(
        shrinkWrap: true,
        itemCount: cartProvider!.cartItems.length,
        itemBuilder: (context, index) {
          final cartItem = cartProvider!.cartItems[index];
          return ListTile(
            leading: MSHCheckbox(
              size: 25,
              value: cartItem.isChecked,
              colorConfig: MSHColorConfig.fromCheckedUncheckedDisabled(
                checkedColor: Colors.blue,
              ),
              style: MSHCheckboxStyle.stroke,
              onChanged: (value) {
                setState(() {
                  cartItem.isChecked = value;
                  updateTotalPrice(context, cartItem.total);
                  //calculateTotalPrice();
                });
              },
            ),
            title:  Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(
                    8.0,
                  ),
                  child: FancyShimmerImage(
                    alignment: Alignment.bottomCenter,
                    imageUrl: "${cartItem.productImage}",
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
                          text: "${cartItem.productDescription!}",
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
                                  "\$${cartItem.productOriginalPrice} - ",
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold, fontSize: 17),
                                ),
                              ),
                              Text(
                                "\$${cartItem.productDiscountPrice}",
                                style: TextStyle(
                                    fontSize: 17,
                                    decoration: TextDecoration.lineThrough),
                              ),
                            ],
                          )),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: TextWidget(
                          text:
                          "${cartItem.orderQuantity} Pieces(Min.Order)",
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
                      wishList == false
                          ? Row(
                        children: [
                          InkWell(
                            onTap: () {
                              if (count == 300) {
                                Fluttertoast.showToast(
                                  msg: "${translation(context).yourReachMinimumLimit}",
                                );
                              } else {
                                setState(() {
                                  count--;
                                });
                                cartProvider?.updateCartData(
                                  productImage:
                                  cartItem.productImage,
                                  productId:
                                  cartItem.productId,
                                  productDescription: cartItem.productDescription,
                                  productOriginalPrice: cartItem.productOriginalPrice,
                                  productMinOrder: count,
                                  totalUnit: total + cartItem
                                      .productOriginalPrice *
                                      cartItem.orderQuantity,
                                );
                              }
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                height: 35,
                                width: 35,
                                decoration: BoxDecoration(
                                    color: Colors.grey,
                                    borderRadius:
                                    BorderRadius.circular(10)),
                                child: Icon(
                                  Icons.remove,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                            ),
                          ),
                          Text(
                            "${count}",
                            style: TextStyle(
                                color: kPrimaryColor, fontSize: 20),
                          ),
                          InkWell(
                            onTap: () {
                              //if (count < 10) {
                              setState(() {
                                count++;
                              });

                              cartProvider?.updateCartData(
                                productImage:
                                cartItem.productImage,
                                productId: cartItem.productId,
                                productDescription: cartItem.productDescription,
                                productOriginalPrice: cartItem.productOriginalPrice,
                                productMinOrder: count,
                                totalUnit: total + cartItem
                                    .productOriginalPrice *
                                    cartItem.orderQuantity,
                              );
                              //}
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                height: 35,
                                width: 35,
                                decoration: BoxDecoration(
                                    color: kPrimaryColor,
                                    borderRadius:
                                    BorderRadius.circular(10)),
                                child: Icon(
                                  Icons.add,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                            ),
                          ),
                        ],
                      )
                          : Container()
                    ],
                  ),
                ),
              ],
            ),
          );
        },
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
            text: "\$ $totalPrice",
            color: Colors.black,
            textSize: 18,
            isTile: true,
          ),
          trailing: Container(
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
                onPressed: () {}),
          ),
        ),
      ),
    );
  }

  /*void calculateTotalPrice() {
    double totalPrice = 0.0;
    for (final cartItem in cartItems) {
      if (cartItem.isChecked) {
        totalPrice += cartItem.totalPrice;
      }
    }
    print('Toplam Fiyat: $totalPrice');
  }*/
}

class CartItem {
  String name;
  double price;
  int quantity;
  bool isChecked;

  CartItem(
      {required this.name,
      required this.price,
      required this.quantity,
      required this.isChecked});

  double get totalPrice => price * quantity;
}
