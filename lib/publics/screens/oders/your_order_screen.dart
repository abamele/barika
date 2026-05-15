import 'package:barika/constants/colors.dart';
import 'package:barika/publics/screens/oders/single_order.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_badged/flutter_badge.dart';
import 'package:provider/provider.dart';

import '../../../constants/language_constants.dart';
import '../../../provider/order_provider.dart';
import '../../widgets/bottom_navigation_bar.dart';
import '../../widgets/navbar_widget.dart';
import '../../widgets/text_widget.dart';
import '../carts/cart-provider.dart';

class YourOrderScreen extends StatelessWidget {
  OrderProvider? orderProvider;

  @override
  Widget build(BuildContext context) {
    orderProvider = Provider.of<OrderProvider>(context);
    orderProvider?.getOrderData();
    CartProvider cartProvider = Provider.of<CartProvider>(context);
    cartProvider.getCartData();
    return Scaffold(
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
              await Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => BottomNavigationBarWidget(
                        selectedIndex: 3,
                        setLocale: (Locale locale) {},
                      )));;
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
      body: orderProvider!.getOrderDataList.isEmpty
          ? Center(
              child: Text("NO DATA"),
            )
          : ListView(
              children: [
                Row(
                  children: [
                    IconButton(
                      icon: Icon(
                        CupertinoIcons.chevron_back,
                        size: 30,
                      ),
                      onPressed: () {
                        Navigator.pushNamed(context, "/profile");
                      },
                    ),
                    Expanded(
                      child: ListTile(
                        title: Center(
                          child: TextWidget(
                            text: "${translation(context).orderDetails}",
                            color: Colors.black,
                            textSize: 20,
                            isTile: true,
                          ),
                        ),
                        onTap: () {
                          //Navigator.pushNamed(context, "/profile");
                        },
                      ),
                    ),
                  ],
                ),
                Divider(
                  thickness: 2,
                ),
                ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: orderProvider!.getOrderDataList.length,
                  itemBuilder: (context, index) {
                    return SingleOrder(
                      productModel: orderProvider!.getOrderDataList[index],
                    );
                  },
                ),
              ],
            ),
    );
  }
}
