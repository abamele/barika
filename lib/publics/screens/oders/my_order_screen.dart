/*
import 'package:badges/badges.dart';
import 'package:barika/constants/colors.dart';
import 'package:barika/models/seller.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../components/utils.dart';
import '../../../provider/cart_provider.dart';
import '../../../provider/category_provider.dart';
import '../../widgets/text_widget.dart';
import 'order_details.dart';

class MyOrderScreen extends StatefulWidget {
  const MyOrderScreen({Key? key}) : super(key: key);

  @override
  State<MyOrderScreen> createState() => _MyOrderScreenState();
}

class _MyOrderScreenState extends State<MyOrderScreen> {
  List<SellerModel>? _sellerData;

  @override
  void initState() {
    super.initState();
    _fetchOrder();
    CategoryProvider cartProvider = Provider.of(context, listen: false);
    cartProvider.getCartData();
    cartProvider.counter;
  }

  Future<void> _fetchOrder() async {
    try {
      // Kullanıcının siparişlerini yükleyin
      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('sellers')
          .where('products',
              isNotEqualTo: FirebaseAuth.instance.currentUser?.uid)
          .get();

      // Siparişler listesini oluşturun
      final orders = snapshot.docs.map((doc) {
        final product = List<Map<String, dynamic>>.from(doc['products']);

        return SellerModel(
          sellerName: doc['sellerName'],
          sellerEmail: doc['sellerEmail'],
          sellerPhoneNumber: doc['sellerPhoneNumber'],
          productSold: product,
        );
      }).toList();

      // State değişikliği yapın
      setState(() {
        _sellerData = orders;
      });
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
    CartProvider cartProvider = Provider.of(context);
    cartProvider.getCartData();
    Color color = Utils(context).color;
    final theme = Utils(context).getTheme;
    Size size = Utils(context).screensSize;
    return Scaffold(
      appBar: AppBar(
        elevation: 0.0,
        backgroundColor: kPrimaryColor,
        title: Text(""),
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
                child: Badge(
                  badgeContent: Text(
                    '${cartProvider.cartCounter}',
                    style: TextStyle(color: Colors.white),
                  ),
                  badgeAnimation: BadgeAnimation.fade(),
                  child: Icon(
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
      body: _sellerData != null
          ? SingleChildScrollView(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ListTile(
                      title: Center(
                        child: TextWidget(
                          text: "Order Details",
                          color: color,
                          textSize: 20,
                          isTile: true,
                        ),
                      ),
                      onTap: () {
                        //Navigator.pushNamed(context, "/profile");
                      },
                    ),
                  ),
                  Divider(
                    thickness: 2,
                  ),
                  ListView.builder(
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: _sellerData?.length,
                      itemBuilder: (BuildContext context, index) {
                        final order = _sellerData![index];
                        final productData = _sellerData![index].productSold;

                        return ListView.builder(
                            physics: NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            itemCount: productData?.length,
                            itemBuilder: (context, idx) {
                              var data = productData![idx];
                              return Column(
                                children: [
                                  Card(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        SizedBox(
                                          height: 20,
                                        ),
                                        ListTile(
                                          title: TextWidget(
                                            text: "${data["dateAdded"]}",
                                            color: color,
                                            textSize: 20,
                                          ),
                                          subtitle: TextWidget(
                                            text: "${data["timeAdded"]}",
                                            color: color,
                                            textSize: 18,
                                          ),
                                          trailing: InkWell(
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                TextWidget(
                                                  text: "Details ",
                                                  color: Colors.orange,
                                                  textSize: 18,
                                                  isTile: true,
                                                ),
                                                Icon(Icons.chevron_right),
                                              ],
                                            ),
                                            onTap: () {
                                              Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                      builder: (context) =>
                                                          OrderDetails(
                                                            productModel:
                                                                data,
                                                          )));
                                            },
                                          ),
                                        ),
                                        Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(15.0),
                                              child: Text(
                                                "Total: ",
                                                style: TextStyle(fontSize: 20),
                                              ),
                                            ),
                                            TextWidget(
                                              text:
                                                  "\$${data["total"].toStringAsFixed(2)}",
                                              color: color,
                                              textSize: 20,
                                              isTile: true,
                                            ),
                                          ],
                                        ),
                                        Divider(
                                          thickness: 2,
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  Icon(
                                                    Icons.check,
                                                    color: kPrimaryColor,
                                                  ),
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            8.0),
                                                    child: TextWidget(
                                                        text:
                                                            "${data["status"]}",
                                                        color: kPrimaryColor,
                                                        textSize: 18),
                                                  ),
                                                ],
                                              ),
                                              Padding(
                                                padding:
                                                    const EdgeInsets.all(8.0),
                                                child: Center(
                                                  child: FancyShimmerImage(
                                                    alignment:
                                                        Alignment.bottomCenter,
                                                    imageUrl:
                                                        "${data["productImage"]}",
                                                    width: size.width * 0.4,
                                                    height: size.height * 0.22,
                                                    boxFit: BoxFit.fill,
                                                  ),
                                                ),
                                              ),
                                              Padding(
                                                padding:
                                                    const EdgeInsets.all(8.0),
                                                child: TextWidget(
                                                    text:
                                                        "${data["quantity"]} items have been ordered. ",
                                                    color: color,
                                                    textSize: 18),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              );
                            });
                      }),
                ],
              ),
            )
          : Center(
              child: Text("NO DATA"),
            ),
    );
  }
}
*/
