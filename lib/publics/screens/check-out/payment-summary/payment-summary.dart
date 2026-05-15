import 'dart:math';

import 'package:barika/constants/colors.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../../constants/language_constants.dart';
import '../../../../models/delivery-address-model.dart';
import '../../../../models/product_model.dart';
import '../../../widgets/text_widget.dart';
import '../../carts/cart-provider.dart';
import '../delivery-details/single-delivery-item.dart';
import 'order-item.dart';

class PaymentSummary extends StatefulWidget {
  final DeliveryAddressModel deliverAddressList;
  PaymentSummary({required this.deliverAddressList});

  @override
  _PaymentSummaryState createState() => _PaymentSummaryState();
}

enum AddressTypes {
  Home,
  OnlinePayment,
}

class _PaymentSummaryState extends State<PaymentSummary> {
  List<ProductModel> cartDataList = [];
  CartProvider? cartProvider;
  final _formKey = GlobalKey<FormState>();
  User? user = FirebaseAuth.instance.currentUser;
  String dateAdded = DateFormat('dd/MM/yyyy ').format(DateTime.now());
  String timeAdded = DateFormat('hh:mm:ss').format(DateTime.now());
  var myType = AddressTypes.Home;
  bool _isLoading = false;
  bool _checkAgreement = true;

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
    CartProvider cartProvider = Provider.of(context);
    cartProvider.getCartData();

    double discount = 18;
    double discountValue = 0.0;
    double shippingChanrge = 3.7;
    double total = 0.0;
    double totalPrice = cartProvider.sumCart();
    if (totalPrice > 300) {
      discountValue = (totalPrice * discount) / 100;
      total = totalPrice - discountValue;
    }

    return Scaffold(
      appBar: AppBar(
        elevation: 0.0,
        backgroundColor: kPrimaryColor,
        title: Text(
          "Payment Summary",
          style: TextStyle(fontSize: 18),
        ),
      ),
      bottomNavigationBar: ListTile(
        title: Text("Total Amount"),
        subtitle: Text(
          "\$${cartProvider.sumCart().toStringAsFixed(2)}",
          style: TextStyle(
            color: Colors.green[900],
            fontWeight: FontWeight.bold,
            fontSize: 17,
          ),
        ),
        trailing: Container(
          width: 160,
          child: MaterialButton(
            height: 50,
            onPressed: () async {
              if (cartProvider.cartItems.isEmpty) {
                return;
                //Fluttertoast.showToast(msg: "No Cart Data Found");
              } else {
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
                        productDescription: element.get("productDescription"),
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
                          .add({
                        "productImage": products.productImage,
                        "productDescription": products.productDescription,
                        "productOriginalPrice": products.productOriginalPrice,
                        "productDiscountPrice": products.productDiscountPrice,
                        "OrderQuantity": products.orderQuantity,
                        "addresse":
                            "${widget.deliverAddressList.aera}, ${widget.deliverAddressList.street}, ${widget.deliverAddressList.scoirty}, ${widget.deliverAddressList.pinCode}",
                        "deliverTo":
                            "${widget.deliverAddressList.firstName} ${widget.deliverAddressList.lastName}",
                        "productCapacity": products.productCapacity,
                        "productCapacity": products.productCapacity,
                        "sellerName": "Abdoul-Madjid Attaher",
                        "sellerEmail": "a.attaher@outlook.com",
                        "sellerPhoneNumber": "+905319453804",
                        "orderNumber": generateOrderNumber(),
                        "dateAdded": dateAdded,
                        "timeAdded": timeAdded,
                        "totalUnit": products.totalUnit,
                        "total": cartProvider.totalPrice,
                        "status": "Have ordered"
                      }).then((value) => Navigator.pushNamedAndRemoveUntil(
                              context, "/your-order", (route) => false));
                    });
                    _isLoading = false;
                    // Sepeti temizle
                    // Sepet belgelerini sil
                    await Future.wait(
                        cartValue.docs.map((doc) => doc.reference.delete()));
                  });

              }
            },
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
                  text: "Pleace Order",
                  color: Colors.white,
                  textSize: 17,
                  isTile: true,
                ),
              ],
            ),
            color: kPrimaryColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 10),
        child: ListView.builder(
          itemCount: 1,
          itemBuilder: (context, index) {
            return Column(
              children: [
                SingleDeliveryItem(
                  address:
                      "aera, ${widget.deliverAddressList.aera}, street, ${widget.deliverAddressList.street}, society ${widget.deliverAddressList.scoirty}, pincode ${widget.deliverAddressList.pinCode}",
                  title:
                      "${widget.deliverAddressList.firstName} ${widget.deliverAddressList.lastName}",
                  number: widget.deliverAddressList.mobileNo,
                  addressType: widget.deliverAddressList.addressType ==
                          "AddressTypes.Home"
                      ? "Home"
                      : widget.deliverAddressList.addressType ==
                              "AddressTypes.Other"
                          ? "Other"
                          : "Work",
                ),
                Divider(),
                ExpansionTile(
                  children: cartProvider.cartItems.map((e) {
                    return OrderItem(
                      e: e,
                    );
                  }).toList(),
                  title: Text("Order Items ${cartProvider.cartItems.length}"),
                ),
                Divider(),
                ListTile(
                  minVerticalPadding: 5,
                  leading: Text(
                    "Sub Total",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  trailing: Text(
                    "\$${totalPrice.toStringAsFixed(2)}",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                ListTile(
                  minVerticalPadding: 5,
                  leading: Text(
                    "Shipping Charge",
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                  trailing: Text(
                    "\$${discountValue.toStringAsFixed(2)}",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                ListTile(
                  minVerticalPadding: 5,
                  leading: Text(
                    "Compen Discount",
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                  trailing: Text(
                    "\$10",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Divider(),
                ListTile(
                  leading: Text("Payment Options"),
                ),
                RadioListTile(
                  value: AddressTypes.Home,
                  groupValue: myType,
                  title: Text("Home"),
                  onChanged: (AddressTypes? value) {
                    setState(() {
                      myType = value!;
                    });
                  },
                  secondary: Icon(
                    Icons.work,
                    color: kPrimaryColor,
                  ),
                ),
                RadioListTile(
                  value: AddressTypes.OnlinePayment,
                  groupValue: myType,
                  title: Text("OnlinePayment"),
                  onChanged: (AddressTypes? value) {
                    setState(() {
                      myType = value!;
                    });
                  },
                  secondary: Icon(
                    Icons.devices_other,
                    color: kPrimaryColor,
                  ),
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
              ],
            );
          },
        ),
      ),
    );
  }
}
