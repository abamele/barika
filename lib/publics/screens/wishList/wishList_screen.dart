import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_badged/flutter_badge.dart';
import 'package:provider/provider.dart';

import '../../../constants/colors.dart';
import '../../../provider/category_provider.dart';
import '../../widgets/navbar_widget.dart';
import '../../widgets/rounded-tems-folder/whatsapp_button.dart';
import '../../widgets/text_widget.dart';
import '../carts/cart-provider.dart';
import '../categories/single-products/single_product.dart';

class WishlistScreen extends StatefulWidget {
  const WishlistScreen({Key? key}) : super(key: key);

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
  @override
  void initState() {
    CategoryProvider cartProvider = Provider.of(context, listen: false);
    cartProvider.getCartData();
    cartProvider.counter;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    CartProvider cartProvider = Provider.of(context);
    cartProvider.getCartData();
    CategoryProvider favouritesProvider = Provider.of(context);
    favouritesProvider.getFavouritesData();
    return Scaffold(
        backgroundColor: greyWhiteColor,
        appBar: AppBar(
          backgroundColor: kPrimaryColor,
          elevation: 0.0,
          title: TextWidget(
            text: "Barika Drinks",
            color: Colors.white,
            textSize: 24,
            isTile: true,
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
                padding: const EdgeInsets.only(right: 20.0, left: 15.0,),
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
        body: favouritesProvider.favouritesDataList.isEmpty
            ? Center(
                child: Text("NO DATA"),
              )
            : ListView(
                children: [
                  Card(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        /*Container(
                          padding: EdgeInsets.all(10),
                          child: CircleAvatar(
                            backgroundImage: AssetImage("assets/profile-image.jpg"),
                            radius: 40,
                          ),
                        ),*/
                        IconButton(
                          icon: Icon(
                            CupertinoIcons.chevron_back,
                            size: 30,
                          ),
                          onPressed: () {
                            Navigator.pop(context);
                          },
                        ),
                        Expanded(
                          child: ListTile(
                            title: Center(
                              child: TextWidget(
                                text: "My Favorites",
                                color: Colors.black,
                                textSize: 18,
                                isTile: true,
                              ),
                            ),
                            onTap: () {
                              Navigator.pop(context);
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  ListView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: favouritesProvider.favouritesDataList.length,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      var data = favouritesProvider.favouritesDataList[index];

                      return SingleProduct(
                        productModel: data,
                        isVisible: false,
                      );
                    },
                  )
                ],
              ),
        floatingActionButton: WhatsappButton());
  }
}
