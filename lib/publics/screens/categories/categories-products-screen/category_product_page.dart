
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_badged/flutter_badge.dart';
import 'package:provider/provider.dart';

import 'package:barika/constants/colors.dart';
import 'package:barika/provider/category_provider.dart';
import 'package:barika/publics/screens/categories/single-products/single_product.dart';

import '../../../../constants/language_constants.dart';
import '../../../../provider/cart_provider.dart';
import '../../../widgets/bottom_navigation_bar.dart';
import '../../../widgets/rounded-tems-folder/whatsapp_button.dart';
import '../../carts/cart-provider.dart';

class CategoryProductPage extends StatefulWidget {
  CategoryProductPage({Key? key, required this.categoryName}) : super(key: key);
  String? categoryName;

  @override
  State<CategoryProductPage> createState() => _CategoryProductPageState();
}

class _CategoryProductPageState extends State<CategoryProductPage> {
  final ValueNotifier<String> _searchTextNotify = ValueNotifier<String>("");
  bool _isVisible = false;
  @override
  Widget build(BuildContext context) {
    CartProvider cartProvider = Provider.of(context);
    cartProvider.getCartData();
    CategoryProvider categoryProvider = Provider.of(context);
    categoryProvider.getProductByCategory(widget.categoryName);
    return Scaffold(
      appBar: AppBar(
        elevation: 0.0,
        backgroundColor: kPrimaryColor,
        title: Text("${widget.categoryName}"),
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
      //drawer: NavberWidget(),
      body: categoryProvider.getProductByCategoryList.isEmpty?Center(child: Text("No Data"),):ValueListenableBuilder(
          valueListenable: _searchTextNotify,
          builder: (BuildContext context, String searchValue, Widget? child) {
            return ListView(
              children: [
                Container(
                  margin: EdgeInsets.only(top: 20, right: 20, left: 20),
                  width: double.infinity,
                  height: 50,
                  decoration: BoxDecoration(color: Colors.white),
                  child: Center(
                    child: TextField(
                      textAlign: TextAlign.start,
                      decoration: InputDecoration(
                          suffixIcon: Icon(Icons.search),
                          hintText: '${translation(context).search}...',
                          border: OutlineInputBorder()),
                      onChanged: (value) {
                        _searchTextNotify.value = value;
                      },
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: categoryProvider.getProductByCategoryList.length,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      final findItem =
                          categoryProvider.getProductByCategoryList[index];

                      if (findItem.productDescription!
                          .contains(searchValue.toLowerCase())) {
                        return SingleProduct(
                          productModel:
                              categoryProvider.getProductByCategoryList[index],
                          isVisible: _isVisible,
                        );
                      } else {
                        return Container();
                      }
                    },
                  ),
                )
              ],
            );
          }),
      floatingActionButton: WhatsappButton(),
    );
  }
}
