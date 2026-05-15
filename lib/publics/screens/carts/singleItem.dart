import 'package:barika/constants/colors.dart';
import 'package:barika/models/product_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

import '../../../components/utils.dart';
import '../../../constants/language_constants.dart';
import '../../../provider/cart_provider.dart';
import '../../widgets/text_widget.dart';
import 'cart-provider.dart';

class SingleItem extends StatefulWidget {
  ProductModel productModel;
  Function onDelete;
  bool isBool = false;
  var productUnit;
  bool wishList = false;
  SingleItem(
      {required this.productModel,
      required this.onDelete,
      required this.isBool,
      required this.wishList});

  @override
  _SingleItemState createState() => _SingleItemState();
}

class _SingleItemState extends State<SingleItem> {
  CartProvider? cartProvider;
  num total = 0.0;
  int count = 1;
  num totalUnit = 1;
  getCount() {
    setState(() {
      count = widget.productModel.orderQuantity;
    });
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

  @override
  Widget build(BuildContext context) {
    getCount();
    cartProvider = Provider.of<CartProvider>(context);
    cartProvider = Provider.of<CartProvider>(context);
    cartProvider!.getCartData();

    Size size = Utils(context).screensSize;
    Color color = Utils(context).color;
    return Card(
      child: CheckboxListTile(
        controlAffinity: ListTileControlAffinity.leading,
        value: widget.productModel.isChecked,
        onChanged: (value) {
          cartProvider?.updateCartItem(widget.productModel, value!);
          updateTotalPrice(context, cartProvider!.totalPrice);
        },
        title: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(
                    8.0,
                  ),
                  child: FancyShimmerImage(
                    alignment: Alignment.bottomCenter,
                    imageUrl: "${widget.productModel.productImage}",
                    width: size.width * 0.3,
                    height: size.height * 0.17,
                    boxFit: BoxFit.fill,
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              "Barika Drinks",
                              style: TextStyle(
                                  fontSize: 17, fontWeight: FontWeight.bold),
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              widget.onDelete();
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Icon(
                                CupertinoIcons.delete,
                                color: Colors.red,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: TextWidget(
                          text: "${widget.productModel.productDescription!}",
                          color: color,
                          textSize: 16,
                        ),
                      ),
                      Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                "\$${widget.productModel.productDiscountPrice} - ",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 16),
                              ),
                              Text(
                                "\$${widget.productModel.productOriginalPrice}",
                                style: TextStyle(
                                    fontSize: 16,
                                    decoration: TextDecoration.lineThrough),
                              ),
                            ],
                          )),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: TextWidget(
                          text:
                              "${widget.productModel.orderQuantity} Pieces(Min.Order)",
                          color: color,
                          textSize: 16,
                        ),
                      ),
                      /*Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: Text(
                          "4 yrs CN",
                          style: TextStyle(color: Colors.grey),
                        ),
                      ),*/
                      widget.wishList == false
                          ? Container(
                              margin: EdgeInsets.all(8.0),
                              width: 130,
                              height: 45,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(color: Colors.grey)),
                              child: Row(
                                children: [
                                  InkWell(
                                    onTap: () {
                                      if (count == 300) {
                                        Fluttertoast.showToast(
                                          msg:
                                              "${translation(context).yourReachMinimumLimit}",
                                        );
                                      } else {
                                        setState(() {
                                          count--;
                                        });
                                        cartProvider?.updateCartData(
                                          productImage:
                                              widget.productModel.productImage,
                                          productId:
                                              widget.productModel.productId,
                                          productDescription: widget
                                              .productModel.productDescription,
                                          productOriginalPrice: widget
                                              .productModel.productOriginalPrice,
                                          productMinOrder: count,
                                          totalUnit: widget.productModel
                                                  .productDiscountPrice *
                                              widget.productModel.orderQuantity,
                                        );
                                      }
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.all(10.0),
                                      child: Container(
                                        height: 30,
                                        width: 30,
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
                                  Flexible(
                                    flex: 1,
                                    child: TextFormField(
                                      readOnly: true,
                                      initialValue: count.toString(),
                                      keyboardType: TextInputType.number,
                                      maxLines: 1,
                                      decoration: const InputDecoration(
                                        focusedBorder: UnderlineInputBorder(
                                          borderSide: BorderSide(),
                                        ),
                                      ),
                                      inputFormatters: [
                                        //FilteringTextInputFormatter.allow(RegExp('[0-9]'),),
                                      ],
                                      onChanged: (v) {
                                        setState(() {
                                          if (v.isEmpty) {
                                            //_quantityTextController.text = '1';
                                          } else {
                                            return;
                                          }
                                        });
                                      },
                                    ),
                                  ),
                                  /*TextWidget(
                                    text: "${count}",
                                    color: kPrimaryColor,
                                    textSize: 20,
                                  ),*/
                                  InkWell(
                                    onTap: () {
                                      //if (count < 10) {
                                      setState(() {
                                        count++;
                                      });

                                      cartProvider?.updateCartData(
                                        productImage:
                                            widget.productModel.productImage,
                                        productId: widget.productModel.productId,
                                        productDescription: widget
                                            .productModel.productDescription,
                                        productOriginalPrice: widget
                                            .productModel.productOriginalPrice,
                                        productMinOrder: count,
                                        totalUnit: total +
                                            widget.productModel
                                                    .productOriginalPrice *
                                                widget.productModel.orderQuantity,
                                      );
                                      //}
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Container(
                                        height: 30,
                                        width: 30,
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
                              ),
                            )
                          : Container()
                    ],
                  ),
                ),
              ],
            ),
            widget.isBool == false
                ? Container()
                : Divider(
                    height: 1,
                    color: Colors.black45,
                  ),
          ],
        ),
      ),
    );
  }
}
