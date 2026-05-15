import 'package:barika/provider/category_provider.dart';
import 'package:barika/publics/screens/send-order/send_multiple_order.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_badged/flutter_badge.dart';
import 'package:provider/provider.dart';
import '../../../constants/colors.dart';
import '../../widgets/bottom_navigation_bar.dart';
import '../../widgets/text_widget.dart';
import '../categories/single-products/single_product.dart';

class MyCartScreen extends StatefulWidget {
  const MyCartScreen({Key? key}) : super(key: key);

  @override
  State<MyCartScreen> createState() => _MyCartScreenState();
}

class _MyCartScreenState extends State<MyCartScreen> {
  int idx = 0;
  @override
  Widget build(BuildContext context) {
    CategoryProvider cartProvider = Provider.of(context);
    cartProvider.getCartData();
    return Scaffold(
      backgroundColor: greyWhiteColor,
      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        elevation: 0.0,
        title: TextWidget(
          text: "Barika",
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
                  itemCount: cartProvider.counter,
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
      //drawer: NavberWidget(),
      body: ListView(
        children: [
          /* Container(
              margin: EdgeInsets.only(top: 20, right: 20, left: 20),
              width: double.infinity,
              height: 50,
              decoration: BoxDecoration(color: Colors.white),
              child: Center(
                child: TextField(
                  textAlign: TextAlign.start,
                  decoration: InputDecoration(
                      suffixIcon: Icon(Icons.search),
                      hintText: 'Search...',
                      border: OutlineInputBorder()),
                  onChanged: (value) {
                    //_searchTextNotify.value = value;
                  },
                ),
              ),
            ),*/
          ListView.builder(
            physics: NeverScrollableScrollPhysics(),
            itemCount: cartProvider.cartDataList.length,
            shrinkWrap: true,
            itemBuilder: (context, index) {
              idx = index;
              var data = cartProvider.cartDataList[idx];

              return SingleProduct(
                productModel: data,
                isVisible: true,
              );
            },
          )
        ],
      ),
      bottomNavigationBar: Container(
        color: Colors.white,
        height: MediaQuery.of(context).size.height * 0.12,
        child: ListTile(
          title: TextWidget(
            text: "Total Count",
            color: Colors.black,
            textSize: 18,
            isTile: true,
          ),
          subtitle: TextWidget(
            text: "\$ ${cartProvider.sumCart()}",
            color: Colors.black,
            textSize: 18,
            isTile: true,
          ),
          trailing: Container(
            width: MediaQuery.of(context).size.width * 0.5,
            child: MaterialButton(
              height: 40,
              child: TextWidget(
                text: "Send Order",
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
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => SendMultipleOrder(
                              total: cartProvider.sumCart(),
                            )));
              },
            ),
          ),
        ),
      ),
      //floatingActionButton: WhatsappButton()
    );
  }
}
