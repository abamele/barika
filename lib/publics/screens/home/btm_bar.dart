/*
import 'package:barika/publics/screens/my-cart/my_cart.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:flutter_zoom_drawer/config.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

import '../../../constants/colors.dart';
import '../../../constants/language_constants.dart';
import '../../../provider/category_provider.dart';
import '../../../provider/dark_theme_provider.dart';
import '../../../services/auth_service.dart';
import '../categories/categories-screen/categories_screen.dart';
import '../profile/profile_page.dart';
import 'home_page.dart';

class BottomBarScreen extends StatefulWidget {
  BottomBarScreen({Key? key, required this.setLocale}) : super(key: key);
  final void Function(Locale locale) setLocale;

  @override
  State<BottomBarScreen> createState() => _BottomBarScreenState();
}

class _BottomBarScreenState extends State<BottomBarScreen> {
  Authentication _authentication = new Authentication();

  int _selectedIndex = 0;
  final List<Map<String, dynamic>> _page = [
    {"page": const Body(), "title": "Home"},
    {"page": const CategoriesScreen(), "title": "Categories"},
    {"page": const MyCartScreen(), "title": "Cart"},
    {"page": const ProfileScreen(), "title": "Profilim"},
  ];

  void selectedPage(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    CategoryProvider cartProvider = Provider.of(context, listen: false);
    final themeState = Provider.of<DarkThemeProvider>(context, listen: false);
    bool _isDark = themeState.getDarkTheme;
    return Scaffold(
      body: ZoomDrawer(
        controller: z,
        borderRadius: 24,
        style: DrawerStyle.defaultStyle,
        showShadow: true,
        openCurve: Curves.fastOutSlowIn,
        slideWidth: MediaQuery.of(context).size.width * 0.65,
        duration: const Duration(milliseconds: 500),
        angle: 0.0,
        menuBackgroundColor: kPrimaryColor,
        mainScreen: _page[_selectedIndex]["page"],
        menuScreen: Theme(
          data: ThemeData.dark(),
          child: Scaffold(
            backgroundColor: kPrimaryColor,
            body: Container(
              margin: EdgeInsets.only(
                top: 30,
              ),
              child: ListView(
                children: [
                  DrawerHeader(
                      child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        alignment: Alignment.center,
                        child: CircleAvatar(
                          backgroundImage:
                              AssetImage("assets/profile-image.jpg"),
                          radius: 40,
                        ),
                      ),
                      Expanded(
                        child: ListTile(
                          title: Text(
                              "${Hive.box("userbox").get("displayName").toString()}",
                              style: TextStyle(fontSize: 22)),
                          subtitle: Text(
                              "${Hive.box("userbox").get("email").toString()}"),
                        ),
                      )
                    ],
                  )),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: InkWell(
                      child: Row(
                        children: [
                          Icon(IconlyLight.home),
                          SizedBox(
                            width: 20,
                          ),
                          Text(
                            'Home', style: TextStyle(fontSize: 18),
                            // style: TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                      onTap: () {
                        Navigator.pushNamed(context, "/home");
                      },
                    ),
                  ),
                  */
/* Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: InkWell(
                      child: Row(
                        children: [
                          Icon(IconlyLight.search),
                          SizedBox(
                            width: 20,
                          ),
                          Text(
                            'Search', style: TextStyle(fontSize: 22),
                            // style: TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                      onTap: () {
                        Navigator.pushNamed(context, "/search");
                      },
                    ),
                  ),*//*

                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: InkWell(
                      child: Row(
                        children: [
                          Icon(IconlyLight.category),
                          SizedBox(
                            width: 20,
                          ),
                          Text(
                            '${translation(context).categories}',
                            style: TextStyle(fontSize: 18),
                            // style: TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                      onTap: () {
                        Navigator.pushNamed(context, "/category");
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: InkWell(
                      child: Row(
                        children: [
                          Icon(CupertinoIcons.heart),
                          SizedBox(
                            width: 20,
                          ),
                          Text(
                            '${translation(context).myFavourites}',
                            style: TextStyle(fontSize: 18),
                            // style: TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                      onTap: () {
                        Navigator.pushNamed(context, "/wishlist");
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: InkWell(
                      child: Row(
                        children: [
                          Icon(IconlyLight.buy),
                          SizedBox(
                            width: 20,
                          ),
                          Text(
                            '${translation(context).myCart}',
                            style: TextStyle(fontSize: 18),
                            // style: TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                      onTap: () {
                        Navigator.pushNamed(context, "/cart");
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: InkWell(
                      child: Row(
                        children: [
                          Icon(IconlyLight.bag2),
                          SizedBox(
                            width: 20,
                          ),
                          Text(
                            '${translation(context).myOrder}',
                            style: TextStyle(fontSize: 18),
                            // style: TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                      onTap: () {
                        Navigator.pushNamed(context, "/my-order");
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: InkWell(
                      child: Row(
                        children: [
                          Icon(IconlyLight.profile),
                          SizedBox(
                            width: 20,
                          ),
                          Text(
                            '${translation(context).myProfile}',
                            style: TextStyle(fontSize: 18),
                            // style: TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                      onTap: () {
                        Navigator.pushNamed(context, "/profile");
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: InkWell(
                      child: Row(
                        children: [
                          Icon(IconlyLight.logout),
                          SizedBox(
                            width: 20,
                          ),
                          Text(
                            '${translation(context).logout}',
                            style: TextStyle(fontSize: 18),
                            // style: TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                      onTap: () {
                        _authentication.signOut(context);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      */
/* bottomNavigationBar: BottomNavigationBar(
        backgroundColor: _isDark ? Theme.of(context).cardColor : kPrimaryColor,
        unselectedItemColor: _isDark ? Colors.white10 : Colors.black12,
        selectedItemColor: _isDark ? Colors.lightBlue.shade200 : Colors.black87,
        type: BottomNavigationBarType.fixed,
        showUnselectedLabels: false,
        showSelectedLabels: false,
        currentIndex: _selectedIndex,
        onTap: selectedPage,
        items: [
          BottomNavigationBarItem(
              icon: Icon(
                _selectedIndex == 0 ? Icons.home : Icons.home,
                size: 35,
              ),
              label: "Home"),
          BottomNavigationBarItem(
              icon: Icon(
                _selectedIndex == 1
                    ? IconlyLight.category
                    : IconlyLight.category,
                size: 35,
              ),
              label: "Category"),
          BottomNavigationBarItem(
              icon: Badge(
                badgeContent: Text('${cartProvider.counter}', style: TextStyle(color: Colors.white),),
                child: Icon(
                  _selectedIndex == 2 ? IconlyLight.buy : IconlyLight.buy,
                  size: 35,
                ),
              ),
              label: "My Cart"),
          BottomNavigationBarItem(
              icon: Icon(
                _selectedIndex == 3 ? IconlyLight.profile : IconlyLight.profile,
                size: 35,
              ),
              label: "Profile"),
        ],
      ),*//*

    );
  }
}
*/
