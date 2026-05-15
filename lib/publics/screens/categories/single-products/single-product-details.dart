import 'package:flutter/foundation.dart';
import 'package:barika/constants/colors.dart';
import 'package:clippy_flutter/arc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_badged/flutter_badge.dart';
import 'package:provider/provider.dart';
import '../../../../components/utils.dart';
import '../../../../constants/language_constants.dart';
import '../../../../models/product_model.dart';
import '../../../../provider/category_provider.dart';
import '../../../widgets/navbar_widget.dart';
import '../../../widgets/text_widget.dart';
import '../../carts/cart-provider.dart';

class SingleProductDetails extends StatefulWidget {
  SingleProductDetails(
      {Key? key, required this.productModel, required this.onBack})
      : super(key: key);
  ProductModel productModel;
  final Function onBack;
  @override
  State<SingleProductDetails> createState() => _SingleProductDetailsState();
}

class _SingleProductDetailsState extends State<SingleProductDetails> {
  bool isTrue = false;
  bool isLiked = false;
  List fav = [];

  User? user = FirebaseAuth.instance.currentUser;

  @override
  void didChangeDependencies() {
    getFavourite();
    super.didChangeDependencies();
  }

  getFavourite() {
    FirebaseFirestore.instance
        .collection("products")
        .doc(widget.productModel.productId)
        .get()
        .then((value) {
      if (mounted)
        setState(() {
          fav = value["favourites"];
        });
      if (fav.contains(user?.uid)) {
        if (mounted)
          setState(() {
            isLiked = true;
          });
      } else {
        if (mounted)
          setState(() {
            isLiked = false;
          });
      }
    });
  }

  int count = 1;
  getCount() {
    setState(() {
      count = widget.productModel.orderQuantity;
    });
  }

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CategoryProvider>(context, listen: false);
    CartProvider cartProvider = Provider.of(context);
    CartProvider cartProd = Provider.of<CartProvider>(context);
    cartProd.getCartData();

    return Scaffold(
      backgroundColor: greyWhiteColor,
      appBar: AppBar(
        elevation: 0.0,
        backgroundColor: kPrimaryColor,
        title: Text("${widget.productModel.productCategory}"),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            widget.onBack();
            Navigator.pop(context, true);
          },
        ),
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
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: FancyShimmerImage(
              imageUrl: "${widget.productModel.productImage}",
              boxFit: BoxFit.fill,
            ),
          ),
          Arc(
            edge: Edge.TOP,
            arcType: ArcType.CONVEY,
            height: 25,
            child: Container(
              width: double.infinity,
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 30.0),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          /*Text(
                            "Purshase Qty./FOB Price:",
                            style: const TextStyle(
                                color: Colors.grey,
                                fontSize: 17,
                                fontFamily: 'Roboto'),
                          ),*/
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextWidget(
                                text:
                                    "US \$${widget.productModel.productOriginalPrice}",
                                color: Colors.black,
                                textSize: 20,
                                isTile: true,
                              ),
                              SizedBox(
                                height: 4.0,
                              ),
                              Row(
                                children: [
                                  TextWidget(
                                    text: "min. Order:",
                                    color: Colors.grey,
                                    textSize: 18,
                                    isTile: true,
                                  ),
                                  SizedBox(
                                    height: 4.0,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 8.0),
                                    child: TextWidget(
                                      text:
                                          "${widget.productModel.orderQuantity} pieces",
                                      color: Colors.black,
                                      textSize: 18,
                                      isTile: true,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 20,
                              ),
                              Text(
                                  "${widget.productModel.productDescription}",
                                  style: const TextStyle(
                                      fontSize: 18,
                                      fontFamily: 'Roboto',
                                      color: Colors.grey)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Card(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextWidget(
                        text: "${translation(context).quickDetails}:",
                        color: Colors.black,
                        textSize: 20,
                        isTile: true,
                      ),
                      TextButton(
                        child: Text(
                          "View",
                          style: TextStyle(fontSize: 20),
                        ),
                        onPressed: () {
                          showModalBottomSheet(
                              context: context,
                              builder: (context) {
                                return SingleChildScrollView(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Center(
                                            child: TextWidget(
                                          text: "${translation(context).quickDetails}",
                                          color: Colors.grey,
                                          textSize: 20,
                                          isTile: true,
                                        )),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(3.0),
                                        child: Card(
                                          elevation: 0.0,
                                          child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 8.0),
                                                  child: TextWidget(
                                                    text: "${translation(context).port}:",
                                                    color: Colors.black,
                                                    textSize: 17,
                                                  ),
                                                ),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 8.0),
                                                  child: TextWidget(
                                                    text: "Istanbul",
                                                    color: Colors.grey,
                                                    textSize: 17,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(3.0),
                                        child: Card(
                                          color: greyWhiteColor,
                                          elevation: 0.0,
                                          child: Padding(
                                            padding: const EdgeInsets.only(
                                                left: 8.0),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 8.0),
                                                  child: TextWidget(
                                                    text: "${translation(context).paymentTerms}:",
                                                    color: Colors.black,
                                                    textSize: 17,
                                                  ),
                                                ),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: TextWidget(
                                                    text:
                                                        "Western\nUnion, MoneyGram",
                                                    color: Colors.grey,
                                                    textSize: 17,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(3.0),
                                        child: Card(
                                          elevation: 0.0,
                                          child: Padding(
                                            padding: const EdgeInsets.only(
                                                left: 8.0),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 8.0),
                                                  child: TextWidget(
                                                    text: "Weight(Kg):",
                                                    color: Colors.black,
                                                    textSize: 17,
                                                  ),
                                                ),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: TextWidget(
                                                    text: "0.33",
                                                    color: Colors.grey,
                                                    textSize: 17,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(3.0),
                                        child: Card(
                                          color: greyWhiteColor,
                                          elevation: 0.0,
                                          child: Padding(
                                            padding: const EdgeInsets.only(
                                                left: 8.0),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 8.0),
                                                  child: TextWidget(
                                                    text: "Brand Name:",
                                                    color: Colors.black,
                                                    textSize: 17,
                                                  ),
                                                ),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: TextWidget(
                                                    text: "Barika",
                                                    color: Colors.grey,
                                                    textSize: 17,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(3.0),
                                        child: Card(
                                          elevation: 0.0,
                                          child: Padding(
                                            padding: const EdgeInsets.only(
                                                left: 8.0),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 8.0),
                                                  child: TextWidget(
                                                    text: "${translation(context).supplyAbility}:",
                                                    color: Colors.black,
                                                    textSize: 17,
                                                  ),
                                                ),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: TextWidget(
                                                    text:
                                                        "5000000 pieces\nper Month",
                                                    color: Colors.grey,
                                                    textSize: 17,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(3.0),
                                        child: Card(
                                          color: greyWhiteColor,
                                          elevation: 0.0,
                                          child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: TextWidget(
                                                    text: "${translation(context).placeOfOrigin}:",
                                                    color: Colors.black,
                                                    textSize: 17,
                                                  ),
                                                ),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: TextWidget(
                                                    text: "Turkey, Istanbul",
                                                    color: Colors.grey,
                                                    textSize: 17,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(3.0),
                                        child: Card(
                                          elevation: 0.0,
                                          child: Padding(
                                            padding: const EdgeInsets.only(
                                                left: 8.0),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 8.0),
                                                  child: TextWidget(
                                                    text: "${translation(context).address}:",
                                                    color: Colors.black,
                                                    textSize: 17,
                                                  ),
                                                ),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: TextWidget(
                                                    text: "Turkey",
                                                    color: Colors.grey,
                                                    textSize: 17,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(3.0),
                                        child: Card(
                                          color: greyWhiteColor,
                                          elevation: 0.0,
                                          child: Padding(
                                            padding: const EdgeInsets.only(
                                                left: 8.0),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 8.0),
                                                  child: TextWidget(
                                                    text:
                                                        "${translation(context).instructionForUs}:",
                                                    color: Colors.black,
                                                    textSize: 17,
                                                  ),
                                                ),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: TextWidget(
                                                    text: "ready to drink",
                                                    color: Colors.grey,
                                                    textSize: 17,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(3.0),
                                        child: Card(
                                          elevation: 0.0,
                                          child: Padding(
                                            padding: const EdgeInsets.only(
                                                left: 8.0),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 8.0),
                                                  child: TextWidget(
                                                    text: "${translation(context).ingredient}:",
                                                    color: Colors.black,
                                                    textSize: 17,
                                                  ),
                                                ),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: TextWidget(
                                                    text: "see packing",
                                                    color: Colors.grey,
                                                    textSize: 17,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(3.0),
                                        child: Card(
                                          color: greyWhiteColor,
                                          elevation: 0.0,
                                          child: Padding(
                                            padding: const EdgeInsets.only(
                                                left: 8.0),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 8.0),
                                                  child: TextWidget(
                                                    text: "${translation(context).productName}:",
                                                    color: Colors.black,
                                                    textSize: 17,
                                                  ),
                                                ),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: TextWidget(
                                                    text:
                                                        "Barika drink beverage",
                                                    color: Colors.grey,
                                                    textSize: 17,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(3.0),
                                        child: Card(
                                          elevation: 0.0,
                                          child: Padding(
                                            padding: const EdgeInsets.only(
                                                left: 8.0),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 8.0),
                                                  child: TextWidget(
                                                    text: "${translation(context).customerOrder}:",
                                                    color: Colors.black,
                                                    textSize: 17,
                                                  ),
                                                ),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: TextWidget(
                                                    text: "accept",
                                                    color: Colors.grey,
                                                    textSize: 17,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(3.0),
                                        child: Card(
                                          color: greyWhiteColor,
                                          elevation: 0.0,
                                          child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 8.0),
                                                  child: TextWidget(
                                                    text: "${translation(context).certificat}:",
                                                    color: Colors.black,
                                                    textSize: 17,
                                                  ),
                                                ),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: TextWidget(
                                                    text: "ISO9001",
                                                    color: Colors.grey,
                                                    textSize: 17,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(3.0),
                                        child: Card(
                                          elevation: 0.0,
                                          child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 8.0),
                                                  child: TextWidget(
                                                    text: "${translation(context).modelNo}:",
                                                    color: Colors.black,
                                                    textSize: 17,
                                                  ),
                                                ),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: TextWidget(
                                                    text: "SP-04",
                                                    color: Colors.grey,
                                                    textSize: 17,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(3.0),
                                        child: Card(
                                          color: greyWhiteColor,
                                          elevation: 0.0,
                                          child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 8.0),
                                                  child: TextWidget(
                                                    text: "${translation(context).moq}:",
                                                    color: Colors.black,
                                                    textSize: 17,
                                                  ),
                                                ),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: TextWidget(
                                                    text: "20000pcs",
                                                    color: Colors.grey,
                                                    textSize: 17,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(3.0),
                                        child: Card(
                                          elevation: 0.0,
                                          child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 8.0),
                                                  child: TextWidget(
                                                    text: "${translation(context).industrialUse}:",
                                                    color: Colors.black,
                                                    textSize: 17,
                                                  ),
                                                ),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: TextWidget(
                                                    text: "Beverage",
                                                    color: Colors.grey,
                                                    textSize: 17,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(3.0),
                                        child: Card(
                                          color: greyWhiteColor,
                                          elevation: 0.0,
                                          child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 8.0),
                                                  child: TextWidget(
                                                    text: "${translation(context).packaging}:",
                                                    color: Colors.black,
                                                    textSize: 17,
                                                  ),
                                                ),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: TextWidget(
                                                    text: "Container",
                                                    color: Colors.grey,
                                                    textSize: 17,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(3.0),
                                        child: Card(
                                          elevation: 0.0,
                                          child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 8.0),
                                                  child: TextWidget(
                                                    text: "${translation(context).packagingDetails}:",
                                                    color: Colors.black,
                                                    textSize: 17,
                                                  ),
                                                ),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: TextWidget(
                                                    text:
                                                        "Post Quality\n exporting Container\n or customized outer\n packaging based on\n your requirement;\n Container size: \nCustomized or based\n on actual weight\n and volum",
                                                    color: Colors.grey,
                                                    textSize: 17,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              });
                        },
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(3.0),
                  child: Card(
                    elevation: 0.0,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 8.0),
                            child: TextWidget(
                              text: "${translation(context).port}:",
                              color: Colors.black,
                              textSize: 17,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 8.0),
                            child: TextWidget(
                              text: "Istanbul",
                              color: Colors.grey,
                              textSize: 17,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(3.0),
                  child: Card(
                    color: greyWhiteColor,
                    elevation: 0.0,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 8.0),
                            child: TextWidget(
                              text: "${translation(context).paymentTerms}:",
                              color: Colors.black,
                              textSize: 17,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: TextWidget(
                              text: "Western\nUnion, MoneyGram",
                              color: Colors.grey,
                              textSize: 17,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(3.0),
                  child: Card(
                    elevation: 0.0,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 8.0),
                            child: TextWidget(
                              text: "${translation(context).supplyAbility}:",
                              color: Colors.black,
                              textSize: 17,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: TextWidget(
                              text: "5000000 pieces\nper Month",
                              color: Colors.grey,
                              textSize: 17,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(3.0),
                  child: Card(
                    color: greyWhiteColor,
                    elevation: 0.0,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: TextWidget(
                              text: "${translation(context).placeOfOrigin}:",
                              color: Colors.black,
                              textSize: 17,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: TextWidget(
                              text: "Turkey, Istanbul",
                              color: Colors.grey,
                              textSize: 17,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(3.0),
                  child: Card(
                    elevation: 0.0,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 8.0),
                            child: TextWidget(
                              text: "${translation(context).customerOrder}:",
                              color: Colors.black,
                              textSize: 17,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: TextWidget(
                              text: "accept",
                              color: Colors.grey,
                              textSize: 17,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Card(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextWidget(
                        text: "Product Details:",
                        color: Colors.black,
                        textSize: 20,
                        isTile: true,
                      ),
                      TextButton(
                        child: Text(
                          "View All",
                          style: TextStyle(fontSize: 20),
                        ),
                        onPressed: () {
                          showDialog(
                              context: context,
                              builder: (context) {
                                return AlertDialog(
                                  title: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Align(
                                        alignment: Alignment.bottomRight,
                                        child: IconButton(
                                          icon: Icon(Icons.clear),
                                          onPressed: () {
                                            Navigator.pop(context);
                                          },
                                        ),
                                      ),
                                      Center(child: Text("Product Details")),
                                    ],
                                  ),
                                  content: SingleChildScrollView(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Container(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: Text(
                                                    "Specification:",
                                                    style: TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold),
                                                  ),
                                                ),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: Text(
                                                      "${widget.productModel.productDescription}"),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Container(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: Text(
                                                    "Weight:",
                                                    style: TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold),
                                                  ),
                                                ),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: Text(
                                                    "${widget.productModel.productWieght}",
                                                    style: TextStyle(),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Container(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: Text(
                                                    "Shelf Life:",
                                                    style: TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold),
                                                  ),
                                                ),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: Text(
                                                    "${widget.productModel.productShelfLife}",
                                                    style: TextStyle(),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Container(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: Text(
                                                    "20Ft Container Loadage:",
                                                    style: TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold),
                                                  ),
                                                ),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: Text(
                                                    "${widget.productModel.productContainerLoadage}",
                                                    style: TextStyle(),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Container(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: Text(
                                                    "Minimum Order:",
                                                    style: TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold),
                                                  ),
                                                ),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: Text(
                                                    "${widget.productModel.orderQuantity}",
                                                    style: TextStyle(),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Container(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: Text(
                                                    "Coverage:",
                                                    style: TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold),
                                                  ),
                                                ),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: Text(
                                                    "${widget.productModel.productCoverage}",
                                                    style: TextStyle(),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              });
                        },
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(3.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextWidget(
                        text: "Specification:",
                        color: Colors.black,
                        textSize: 17,
                      ),
                      TextWidget(
                        text:
                            "${widget.productModel.productDescription!.substring(0, 5) + "..."}",
                        color: Colors.grey,
                        textSize: 17,
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(3.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextWidget(
                        text: "Weight:",
                        color: Colors.black,
                        textSize: 17,
                      ),
                      TextWidget(
                        text: "${widget.productModel.productWieght}",
                        color: Colors.grey,
                        textSize: 17,
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(3.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextWidget(
                        text: "Shelf Life:",
                        color: Colors.black,
                        textSize: 17,
                      ),
                      TextWidget(
                        text: "${widget.productModel.productShelfLife}",
                        color: Colors.grey,
                        textSize: 17,
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(3.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextWidget(
                        text: "20Ft container loadage:",
                        color: Colors.black,
                        textSize: 17,
                      ),
                      TextWidget(
                        text:
                            "${widget.productModel.productContainerLoadage!.substring(0, 3) + "..."}",
                        color: Colors.grey,
                        textSize: 17,
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(3.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextWidget(
                        text: "Minimum Order:",
                        color: Colors.black,
                        textSize: 17,
                      ),
                      TextWidget(
                        text: "${widget.productModel.orderQuantity}",
                        color: Colors.grey,
                        textSize: 17,
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(3.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextWidget(
                        text: "Coverage:",
                        color: Colors.black,
                        textSize: 17,
                      ),
                      TextWidget(
                        text: "${widget.productModel.productCoverage}",
                        color: Colors.grey,
                        textSize: 17,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Padding(
            padding: const EdgeInsets.all(3.0),
            child: Card(
              elevation: 0.0,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 8.0),
                      child: TextWidget(
                        text: "${translation(context).leadTime}",
                        color: Colors.black,
                        textSize: 17,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextWidget(
                        text: "",
                        color: Colors.grey,
                        textSize: 17,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(3.0),
            child: Card(
              color: greyWhiteColor,
              elevation: 0.0,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 8.0),
                      child: TextWidget(
                        text: "15 ${translation(context).days}:",
                        color: Colors.black,
                        textSize: 17,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextWidget(
                        text: "2000 + pieces",
                        color: Colors.grey,
                        textSize: 17,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(3.0),
            child: Card(
              elevation: 0.0,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 8.0),
                      child: TextWidget(
                        text: "20 ${translation(context).days}:",
                        color: Colors.black,
                        textSize: 17,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextWidget(
                        text: "3000 + pieces",
                        color: Colors.grey,
                        textSize: 17,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(3.0),
            child: Card(
              color: greyWhiteColor,
              elevation: 0.0,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 8.0),
                      child: TextWidget(
                        text: "25 ${translation(context).days}:",
                        color: Colors.black,
                        textSize: 17,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextWidget(
                        text: "10000 + pieces",
                        color: Colors.grey,
                        textSize: 17,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(3.0),
            child: Card(
              elevation: 0.0,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 8.0),
                      child: TextWidget(
                        text: "${translation(context).toBeNegotiated}:",
                        color: Colors.black,
                        textSize: 17,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextWidget(
                        text: "300000 + pieces",
                        color: Colors.grey,
                        textSize: 17,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      //floatingActionButton: WhatsappButton(),
      bottomNavigationBar: Container(
        color: Colors.white,
        height: MediaQuery.of(context).size.height * 0.12,
        child: ListTile(
          title: TextWidget(
            text: "\$ ${cartProd.getTotalPrice()}",
            color: Colors.black,
            textSize: 18,
            isTile: true,
          ),
          subtitle: TextWidget(
            text: "Free Shipping",
            color: Colors.black,
            textSize: 18,
            isTile: true,
          ),
          trailing: isTrue == true
              ? SnackBar(
                  backgroundColor: crimsonColor,
                  content: Text(
                    '${translation(context).thisProductAlreadyExist}',
                    style: TextStyle(color: Colors.white),
                  ),
                )
              : Container(
                  width: MediaQuery.of(context).size.width * 0.5,
                  child: MaterialButton(
                    height: 50,
                    child: TextWidget(
                      text: "${translation(context).addToCart}",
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
                    onPressed: () {
                      cartProd.addCartData(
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
                  ),
                ),
        ),
      ),
    );
  }
}
