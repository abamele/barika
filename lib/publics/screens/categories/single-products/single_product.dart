import 'package:barika/models/product_model.dart';
import 'package:barika/provider/cart_provider.dart';
import 'package:barika/provider/category_provider.dart';
import 'package:barika/publics/screens/categories/product_details.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:provider/provider.dart';

import '../../../../components/utils.dart';
import '../../../widgets/text_widget.dart';

class SingleProduct extends StatefulWidget {
  SingleProduct({Key? key, required this.productModel, required this.isVisible})
      : super(key: key);
  ProductModel productModel;
  bool isVisible;

  @override
  State<SingleProduct> createState() => _SingleProductState();
}

class _SingleProductState extends State<SingleProduct> {
  List<ProductModel>? products;
  final _quantityTextController = TextEditingController(text: "300");
  bool _isLike = false;
  bool _isCart = false;
  List fav = [];
  List cart = [];
  num _number = 0;
  num _result = 0.0;
  User? user = FirebaseAuth.instance.currentUser;

  @override
  void initState() {
    _quantityTextController.addListener(_onTextChanged);
    getFavourite();
    //getCart();
    super.initState();
  }

  @override
  void dispose() {
    _quantityTextController.removeListener(_onTextChanged);
    _quantityTextController.dispose();
    super.dispose();
  }

  void _onTextChanged() {
    setState(() {
      _number = int.tryParse(_quantityTextController.text) ?? 0;
      _result = _number * widget.productModel.productOriginalPrice;
    });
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
            _isLike = true;
          });
      } else {
        if (mounted)
          setState(() {
            _isLike = false;
          });
      }
    });
  }

  Map productQte(product, int minOrder) {
    var quantity = Map();
    products?.forEach((
      element,
    ) {
      if (quantity.containsKey(product)) {
        quantity[product] = minOrder;
      } else {
        quantity[product] += minOrder;
      }
    });
    return quantity;
  }

  /**getCart() {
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
        if (mounted)
          setState(() {
            _isCart = false;
          });
      }
    });
  }**/

  @override
  Widget build(BuildContext context) {
    final product = Provider.of<CategoryProvider>(context, listen: false);
    final cartProd = Provider.of<CategoryProvider>(context, listen: false);
    product.getFavouritesData();
    cartProd.getCartData();

    Size size = Utils(context).screensSize;
    Color color = Utils(context).color;
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.only(top: 8.0, left: 8.0, right: 8.0),
        child: Card(
          child: Column(
            children: [
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  icon: Icon(
                    _isLike ? IconlyBold.heart : IconlyLight.heart,
                    color: _isLike ? Colors.red : Colors.black,
                    size: 35,
                  ),
                  onPressed: () {
                    setState(() {
                      _isLike = !_isLike;
                      product.updateFavourite(
                          _isLike, widget.productModel.productId, context);
                    });
                  },
                ),
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding:
                        const EdgeInsets.all( 8.0),
                    child: FancyShimmerImage(
                      alignment: Alignment.bottomCenter,
                      imageUrl: "${widget.productModel.productImage}",
                      width: size.width * 0.4,
                      height: size.height * 0.22,
                      boxFit: BoxFit.fill,
                    ),
                  ),
                  /*Container(
                    width: 150,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset("${widget.productImage}"),
                    ),
                  ),*/
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /* Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: TextWidget(
                            text: "1kg",
                            color: color,
                            textSize: 22,
                            isTile: true,
                          ),
                        ),*/
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: TextWidget(
                            text:
                                "${widget.productModel.productDescription!}",
                            color: color,
                            textSize: 17,
                          ),
                        ),
                        Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  "\$${widget.productModel.productOriginalPrice} - ",
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 17),
                                ),
                                Text(
                                  "\$${widget.productModel.productDiscountPrice}",
                                  style: TextStyle(
                                      fontSize: 17,
                                      decoration: TextDecoration.lineThrough),
                                ),
                              ],
                            ) /*PriceWidget(
                            salePrice: 23,
                            price: productModel.productDiscountPrice,
                            textPrice: _quantityTextController.text,
                            isOnSale: true,
                          ),*/
                            ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: TextWidget(
                            text:
                                "${widget.productModel.orderQuantity} Pieces(Min.Order)",
                            color: color,
                            textSize: 16,
                          ),
                        ),
                        /* SizedBox(
                          height: 8.0,
                        ),
                        InkWell(
                          child: Container(
                            width: MediaQuery.of(context).size.width * 0.4,
                            decoration: BoxDecoration(
                                color: crimsonColor,
                                borderRadius: BorderRadius.circular(10)),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Center(
                                child: TextWidget(
                                  text: "Contact Supplier",
                                  color: Colors.white,
                                  textSize: 17,
                                ),
                              ),
                            ),
                          ),
                          onTap: () {},
                        ),*/
                        Padding(
                          padding: const EdgeInsets.all(15.0),
                          child: Text(
                            "4 yrs CN",
                            style: TextStyle(color: Colors.grey),
                          ),
                        ),

                      ],
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
      onTap: () {
        if (widget.isVisible) {
          return;
        } else {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => ProductDetails(
                        productModel: widget.productModel,
                        onBack: () => Navigator.pop(context, false),
                      )));
        }
      },
    );
  }

  Widget quantityController(
      {required Function fct,
      required IconData iconData,
      required Color color}) {
    return Flexible(
      flex: 2,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: Material(
          color: color,
          borderRadius: BorderRadius.circular(12),
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () {
              fct();
            },
            child: Padding(
              padding: const EdgeInsets.all(6.0),
              child: Icon(
                iconData,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
