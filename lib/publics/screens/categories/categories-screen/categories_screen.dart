import 'package:barika/constants/context_extension.dart';
import 'package:barika/provider/category_provider.dart';
import 'package:barika/publics/screens/categories/single_category.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_badged/flutter_badge.dart';
import 'package:provider/provider.dart';

import '../../../../components/utils.dart';
import '../../../../constants/colors.dart';
import '../../../widgets/bottom_navigation_bar.dart';
import '../../../widgets/navbar_widget.dart';
import '../../../widgets/rounded-tems-folder/whatsapp_button.dart';
import '../../../widgets/text_widget.dart';
import '../../carts/cart-provider.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({
    Key? key,
  }) : super(key: key);

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  CategoryProvider? categoryProvider;
  final ValueNotifier<int> selectButton = ValueNotifier<int>(0);
  List itemMenu = [
    "Beverages",
    "Foods",
    "Home Appliances",
    "Health & Personal Care",
  ];

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    int crossAxisCount = screenWidth > 600 ? 2 : 2; // Tablet için 3 sütun, diğerleri için 2 sütun
    double aspectRatio = screenWidth > 600 ? 1.5 : 0.8; // Tablet için daha geniş, diğerleri için dengeli boyut oranı

    CartProvider cartProvider = Provider.of(context);
    cartProvider.getCartData();
    categoryProvider = Provider.of<CategoryProvider>(context);
    categoryProvider?.getCategoryData();
    categoryProvider?.getProductData();

    return Scaffold(
      backgroundColor: greyWhiteColor,
      appBar: AppBar(
        toolbarHeight: 60,
        backgroundColor: kPrimaryColor,
        elevation: 0.0,
        title: Container(
          margin: EdgeInsets.only(right: 35),
          child: Text("Barika Drinks"),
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
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
            gridDelegate:  SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                childAspectRatio: aspectRatio,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10),
            itemCount: categoryProvider?.getCategoryDataList.length,
            itemBuilder: (context, index) {
              return SingleCategory(
                  categoryModel: categoryProvider?.getCategoryDataList[index]);
            }),
      ),

      /*Container(
            margin: EdgeInsets.only(top: 20),
            child: ListView(
              children: [

              ],
            ),
          )*/
      floatingActionButton: WhatsappButton(),
    );
  }

  Widget selectMenuWidget(int index, Widget widget, String text) {
    return ValueListenableBuilder(
      valueListenable: selectButton,
      builder: (BuildContext context, int value, Widget? child) {
        return GestureDetector(
          child: Container(
            width: context.dynamicWidth(0.48),
            height: context.dynamicHeight(0.36),
            child: Card(
              elevation: 5.0,
              color: value == index ? kPrimaryColor : Colors.white,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  widget,
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextWidget(
                      text: text,
                      color: value == index ? Colors.white : Color(0xff4F4F4F),
                      textSize: 15,
                      isTile: true,
                    ),
                  )
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
