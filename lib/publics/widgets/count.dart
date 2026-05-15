import 'package:barika/constants/colors.dart';
import 'package:barika/publics/screens/carts/cart-provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../constants/language_constants.dart';
import '../../models/product_model.dart';
import '../../provider/cart_provider.dart';

class Count extends StatefulWidget {
  ProductModel productModel;
  Count({required this.productModel});
  @override
  _CountState createState() => _CountState();
}

class _CountState extends State<Count> {
  int count = 1;
  bool isTrue = false;

  getAddAndQuantity() {
    FirebaseFirestore.instance
        .collection("Carts")
        .doc(FirebaseAuth.instance.currentUser?.uid)
        .collection("YourCarts")
        .doc(widget.productModel.productId)
        .get()
        .then(
          (value) => {
            if (this.mounted)
              {
                if (value.exists)
                  {
                    setState(() {
                      count = value.get("productMinOrder");
                      //isTrue = value.get("isAdd");
                    })
                  }
              }
          },
        );
  }

  @override
  Widget build(BuildContext context) {
    getAddAndQuantity();
    CartProvider cartProvider = Provider.of(context);
    return Container(
      height: 35,
      width: 150,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(8),
      ),
      child: isTrue == true
          ? Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: InkWell(
                    onTap: () {
                      if (count == 1) {
                        setState(() {
                          isTrue = false;
                        });
                        cartProvider
                            .cartDataDelete(widget.productModel.productId);
                      } else if (count > 1) {
                        setState(() {
                          count--;
                        });
                        cartProvider.updateCartData(
                          productId: widget.productModel.productId,
                          productImage: widget.productModel.productImage,
                          productDescription:
                              widget.productModel.productDescription,
                          productOriginalPrice:
                              widget.productModel.productOriginalPrice,
                          productMinOrder: count,
                          totalUnit: cartProvider.getTotalPrice(),
                        );
                      }
                    },
                    child: Icon(
                      Icons.remove,
                      size: 15,
                      color: Color(0xffd0b84c),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "$count",
                    style: TextStyle(
                      color: Color(0xffd0b84c),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        count++;
                      });
                      cartProvider.updateCartData(
                        productId: widget.productModel.productId,
                        productImage: widget.productModel.productImage,
                        productDescription:
                            widget.productModel.productDescription,
                        productOriginalPrice:
                            widget.productModel.productOriginalPrice,
                        productMinOrder: count,
                        totalUnit: cartProvider.getTotalPrice(),
                      );
                    },
                    child: Icon(
                      Icons.add,
                      size: 15,
                      color: Color(0xffd0b84c),
                    ),
                  ),
                ),
              ],
            )
          : Center(
              child: InkWell(
                onTap: () {
                  setState(() {
                    isTrue = true;
                  });
                  cartProvider.addCartData(
                    productId: widget.productModel.productId,
                    productImage: widget.productModel.productImage,
                    productDescription:
                        widget.productModel.productDescription,
                    productOriginalPrice:
                        widget.productModel.productOriginalPrice,
                    productDiscountPrice:
                        widget.productModel.productDiscountPrice,
                    productCapacity: widget.productModel.productCapacity,
                    productMinOrder: count,
                    totalUnit: cartProvider.getTotalPrice(), isChecked: false,
                  );
                },
                child: Text(
                  "${translation(context).addToCart}",
                  style: TextStyle(color: kPrimaryColor),
                ),
              ),
            ),
    );
  }
}
