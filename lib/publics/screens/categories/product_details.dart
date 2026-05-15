import 'package:clippy_flutter/arc.dart';
import 'package:flutter/foundation.dart';
import 'package:barika/constants/colors.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_badged/flutter_badge.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../components/utils.dart';
import '../../../constants/language_constants.dart';
import '../../../models/product_model.dart';
import '../../../provider/category_provider.dart';
import '../../widgets/bottom_navigation_bar.dart';
import '../../widgets/navbar_widget.dart';
import '../../widgets/text_widget.dart';
import '../carts/cart-provider.dart';
import '../carts/your_cart.dart';
import '../send-order/send_order_request.dart';

class ProductDetails extends StatefulWidget {
  ProductDetails({Key? key, required this.productModel, required this.onBack})
      : super(key: key);
  ProductModel productModel;
  final Function onBack;
  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  final String sellerEmail = 'abamele90@gmail.com';
  final String productName = 'Flutter T-Shirt';
  final String productDescription = 'A cool T-Shirt with the Flutter logo';
  final double productPrice = 19.99;

  bool isVisible=false;

  void sendOrder() async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: sellerEmail,
      queryParameters: <String, String>{
        'subject': 'Sipariş: $productName',
        'body':
            'Ürün Adı: $productName\nAçıklama: $productDescription\nFiyat: ${productPrice.toStringAsFixed(2)}',
      },
    );
    if (await canLaunch(emailUri.toString())) {
      await launch(emailUri.toString());
    } else {
      throw 'E-posta gönderilemedi';
    }
  }
  bool _isLoading = false;
  final String telephoneNumber = "+905319453804";
  bool _isLiked = false;
  bool _isCart = false;
  List fav = [];
  List cart = [];
  User? user = FirebaseAuth.instance.currentUser;

  bool isTrue = false;

/*  getCart() {
    FirebaseFirestore.instance
        .collection("products")
        .doc(widget.productModel.productId)
        .get()
        .then((value) {
      if (mounted)
        setState(() {
          cart = value["cart"];
        });
      if (cart.contains(user?.uid)) {
        if (mounted)
          setState(() {
            _isCart = true;
          });
      } else {
        _isCart = false;
      }
    });
  }*/

  @override
  void didChangeDependencies() {
    getFavourite();
    //getCart();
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
            _isLiked = true;
          });
      } else {
        if (mounted)
          setState(() {
            _isLiked = false;
          });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final product = Provider.of<CategoryProvider>(context, listen: false);
    CategoryProvider categoryProvider = Provider.of(context);
    categoryProvider.getCartData();
    CartProvider cartProvider = Provider.of(context);
    cartProvider.getCartData();
    CartProvider cartProd = Provider.of(context);

    return Scaffold(
      backgroundColor: greyWhiteColor,
      appBar: AppBar(
        elevation: 0.0,
        backgroundColor: kPrimaryColor,
        title: Text("Barika"),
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
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: Icon(
                  _isLiked ? IconlyBold.heart : IconlyLight.heart,
                  color: _isLiked ? Colors.red : Colors.black,
                  size: 40,
                ),
                onPressed: () {
                  setState(() {
                    _isLiked = !_isLiked;
                    product.updateFavourite(
                        _isLiked, widget.productModel.productId, context);
                  });
                },
              ),
              /*  IconButton(
                icon: Icon(
                  _isCart ? IconlyBold.bag : IconlyLight.bag,
                  color: _isCart ? Colors.red : Colors.black,
                  size: 40,
                ),
                onPressed: () {
                  setState(() {
                    _isCart = !_isCart;
                    cart.updateCart(
                        _isCart, widget.productModel.productId, context);
                  });
                },
              ),*/
            ],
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
                    /*Padding(
                      padding: const EdgeInsets.only(top: 50.0, bottom: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text("${widget.productModel?.productSpecification}",
                                style: const TextStyle(
                                    fontSize: 17,
                                    fontFamily: 'Roboto',
                                    color: Colors.grey)),
                          ),


                          */ /*Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(left: 8.0),
                                child: TextWidget(
                                  text: "min. Order:",
                                  color: Colors.grey,
                                  textSize: 18,
                                  isTile: true,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 8.0),
                                child: TextWidget(
                                  text: "${widget.productModel?.productMinOrder}",
                                  color: Colors.black,
                                  textSize: 18,
                                  isTile: true,
                                ),
                              ),
                            ],
                          ),*/ /*
                        ],
                      ),
                    ),*/
                  ],
                ),
              ),
            ),
          ),
/*          Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Center(
                        child: FancyShimmerImage(
                          imageUrl: "${widget.productModel?.productImage}",
                          width: size.width * 0.4,
                          height: size.height * 0.22,
                          boxFit: BoxFit.fill,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: Icon(
                        _isLiked ? IconlyBold.heart : IconlyLight.heart,
                        color: _isLiked ? Colors.red : Colors.black,
                        size: 40,
                      ),
                      onPressed: () {
                        setState(() {
                          _isLiked = !_isLiked;
                          product.updateFavourite(_isLiked,
                              widget.productModel?.productId, context);
                        });
                      },
                    )
                  ],
                ),
                */ /*AspectRatio(
                    aspectRatio: 1.5 / 1,
                    child: Image.network(
                        "https://static.ticimax.cloud/37071/uploads/urunresimleri/buyuk/malta-erigi-yenidunya-494c-8.jpg")),*/ /*
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text("${widget.productModel?.productSpecification}",
                      style: const TextStyle(
                          fontSize: 17,
                          fontFamily: 'Roboto',
                          color: Colors.grey)),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Text(
                        "Purshase Qty./FOB Price:",
                        style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 17,
                            fontFamily: 'Roboto'),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextWidget(
                    text:
                        "US\$ ${widget.productModel?.productOriginalPrice}/Box",
                    color: Colors.black,
                    textSize: 18,
                    isTile: true,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: TextWidget(
                    text: "min. Order:${widget.productModel?.productMinOrder}",
                    color: Colors.grey,
                    textSize: 18,
                    isTile: true,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(3.0),
                  child: Text(""),
                )
              ],
            ),
          ),*/
          /*    Card(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextWidget(
                    text: "Production Capacity:",
                    color: Colors.grey,
                    textSize: 17,
                  ),
                  TextWidget(
                    text:
                        "${widget.productModel?.productCapacity} Cartons/Years",
                    color: Colors.grey,
                    textSize: 17,
                  ),
                ],
              ),
            ),
          ),*/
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
                                                    text: "${translation(context).weight}:",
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
                                                    text: "${translation(context).bandName}:",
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
          /*     Card(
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
                                                      "${widget.productModel.productSpecification}"),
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
                                                    "${widget.productModel.productMinOrder}",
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
                            "${widget.productModel.productSpecification!.substring(0, 5) + "..."}",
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
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: TextWidget(
                          text:
                              "${widget.productModel.productContainerLoadage!.substring(0, 3) + "..."}",
                          color: Colors.grey,
                          textSize: 17,
                        ),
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
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: TextWidget(
                          text: "${widget.productModel.productMinOrder}",
                          color: Colors.grey,
                          textSize: 17,
                        ),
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
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 8.0, left: 40, bottom: 8),
                          child: TextWidget(
                            text: "${widget.productModel.productCoverage}",
                            color: Colors.grey,
                            textSize: 17,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),*/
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
                        text: "15 ${translation(context).days}",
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
                        text: "20 ${translation(context).days}",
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
                        text: "25 ${translation(context).days}",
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
        padding: EdgeInsets.only(left: 10, right: 10),
        color: kPrimaryColor,
        height: MediaQuery.of(context).size.height * 0.1,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: MediaQuery.of(context).size.width * 0.39,
              child: MaterialButton(
                height: 45,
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
                      text: "${translation(context).addToCart}",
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
                  final QuerySnapshot querySnapshot = await FirebaseFirestore
                      .instance
                      .collection('Carts')
                      .doc(FirebaseAuth.instance.currentUser?.uid)
                      .collection("YourCarts")
                      .where('productId',
                          isEqualTo: widget.productModel.productId)
                      .get();
                  if (querySnapshot.docs.isEmpty) {
                    setState(() {
                      _isLoading = true;
                    });

                    Future.delayed(Duration(seconds: 3),
                        () async{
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
                              productMinOrder: widget.productModel.orderQuantity,
                              totalUnit: (widget.productModel.productDiscountPrice *
                                  widget.productModel.orderQuantity),
                              isChecked: true
                          );
                          _isLoading = false;
                        }).then((value) async => await Navigator.push(context,
                        MaterialPageRoute(builder: (context) => ReviewCart(isVisible: widget.productModel.isChecked))));


                  } else {
                    Fluttertoast.showToast(
                      msg: "this product already exist",
                    );
                  }
                  /*String telephoneUrl = "tel:$telephoneNumber";

                  if (await canLaunch(telephoneUrl)) {
                    await launch(telephoneUrl);
                  } else {
                    throw "Can't phone that number.";
                  }*/
                },
              ),
            ),
            Container(
              width: MediaQuery.of(context).size.width * 0.4,
              child: MaterialButton(
                height: 45,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    /*Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Icon(
                        CupertinoIcons.mail,
                        color: Colors.white,
                      ),
                    ),*/
                    TextWidget(
                      text: "${translation(context).startOrder}",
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
                  //sendProductInfoToSeller();
                  //generateAndSendPdf();
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => SendOrderRequest(
                                productModel: widget.productModel,
                              )));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  /* Future<void> sendProductInfoToSeller() async {
    CollectionReference _collectionRef =
    FirebaseFirestore.instance.collection('products');
    // Firestore veritabanına bağlan
    */ /*final QuerySnapshot snapshot =
  await FirebaseFirestore.instance.collection('products').get();*/ /*
    QuerySnapshot querySnapshot = await _collectionRef.get();

    // Tüm ürün belgelerinin verilerini bir listede topla
    final products = querySnapshot.docs.map((doc) => doc.data()).toList();

    */ /*final List<Map<String, dynamic>> products =
  snapshot.documents.map((doc) => doc.data).toList();*/ /*

    // E-posta gövdesini formatla
    final String emailBody = 'Tüm ürünler:\n\n${json.encode(products)}';

    // E-posta gönderme işlemini yapacak SMTP sunucusunu yapılandır
    final SmtpServer smtpServer = gmail('abamele90@gmail.com', 'bcoxwyhwmezupmkd');

    // E-posta gönderme işlemini yap
    final Message message = Message()
      ..from = Address('abamele90@gmail.com', 'Aba Mele')
      ..recipients.add('abamele20@gmail.com')
      ..subject = 'Tüm Ürünler'
      ..text = emailBody;

    try {
      final sendReport = await send(message, smtpServer);
      print('E-posta gönderildi: ${sendReport.toString()}');
    } on MailerException catch (e) {
      print('E-posta gönderme hatası: ${e.toString()}');
    }
  }
*/
//Firestore'dan satıcı verilerini okuyun
/*  Future<Map<String, dynamic>> getVendorData(String vendorId) async {
    DocumentSnapshot snapshot =
    await FirebaseFirestore.instance.collection('vendors').doc(vendorId).get();
    return snapshot.data();
  }*/

//Tüm ürünleri Firestore'dan okuyun
  /* Future<List<Map<String, dynamic>>> getAllProducts() async {
    QuerySnapshot snapshot =
    await FirebaseFirestore.instance.collection('products').get();
    return snapshot.docs.map((doc) => doc.data()).toList();
  }*/

//Mesajı veri yapısına ekleyin ve Firestore'a kaydedin
/*  Future<void> sendMessageToVendor(
      String vendorId, String message) async {
    Map<String, dynamic> data = await getVendorProductData(vendorId);
    data['message'] = message;
    await FirebaseFirestore.instance.collection('vendor_messages').add(data);
  }*/

// function to send order to vendor
/*  void sendOrderToVendor(Order order) {
    // get a reference to the orders node in your database
    final ordersRef = FirebaseFirestore.instance.collection('vendors').doc(vendorId).collection('orders');;

    // generate a new key for the order
    final newOrderRef = ordersRef.push();

    // insert the order data into the database
    newOrderRef.set(order.toMap()).then((value) {
      // order sent successfully
      print('Order sent to vendor');
    }).catchError((error) {
      // error occurred while sending order
      print('Error sending order: $error');
    });
}*/
}
