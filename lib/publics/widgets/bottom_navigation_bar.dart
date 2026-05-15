import 'package:barika/publics/screens/home/home_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../constants/colors.dart';
import '../screens/carts/your_cart.dart';
import '../screens/categories/categories-screen/categories_screen.dart';
import '../screens/profile/profile_page.dart';

class BottomNavigationBarWidget extends StatefulWidget {
  int selectedIndex = 0;
  BottomNavigationBarWidget(
      {Key? key,
      required void Function(Locale locale) setLocale,
      required this.selectedIndex})
      : super(key: key);

  @override
  State<BottomNavigationBarWidget> createState() =>
      _BottomNavigationBarWidgetState();
}

class _BottomNavigationBarWidgetState extends State<BottomNavigationBarWidget> {
  int _currentIndex = 0;
  final screen = [
    Body(),
    CategoriesScreen(),
    ReviewCart(
      isVisible: false,
    ),
    ProfileScreen()
  ];

  final PageStorageBucket bucket = PageStorageBucket();

  @override
  Widget build(BuildContext context) {
    Widget currentScreen = _currentIndex == 0
        ? Body()
        : _currentIndex == 1
            ? CategoriesScreen()
            : _currentIndex == 2
                ? ReviewCart(
                    isVisible: false,
                  )
                : ProfileScreen();
    return Scaffold(
      body: PageStorage(bucket: bucket, child: currentScreen),
      bottomNavigationBar: BottomAppBar(
        elevation: 20.0,
        shape: CircularNotchedRectangle(),
        notchMargin: 8.0,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: <Widget>[
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(
                    CupertinoIcons.home,
                    size: 20,
                    color: _currentIndex==0 ? kPrimaryColor : Colors.grey,
                  ),
                  onPressed: () {
                    setState(() {
                      currentScreen = Body();
                      _currentIndex = 0;
                    });
                  },
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Text("",
                      style: TextStyle(
                          color: _currentIndex==0 ? kPrimaryColor : Colors.grey,
                          fontSize: 17)),
                )
              ],
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(
                    CupertinoIcons.circle_grid_3x3,
                    size: 20,
                    color: _currentIndex==1 ? kPrimaryColor : Colors.grey,
                  ),
                  onPressed: () {
                    setState(() {
                      currentScreen = CategoriesScreen();
                      _currentIndex = 1;
                    });
                  },
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Text("",
                      style: TextStyle(
                          color: _currentIndex==1 ? kPrimaryColor : Colors.grey,
                          fontSize: 17)),
                )
              ],
            ),
            SizedBox(), // Orta bölgeyi boş bırakmak için SizedBox ekleyin
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(
                    CupertinoIcons.cart,
                    size: 20,
                    color: _currentIndex==2 ? kPrimaryColor : Colors.grey,
                  ),
                  onPressed: () {
                    setState(() {
                      currentScreen = ReviewCart(isVisible: false);
                      _currentIndex = 2;
                    });
                  },
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Text("",
                      style: TextStyle(
                          color: _currentIndex==2 ? kPrimaryColor : Colors.grey,
                          fontSize: 17)),
                )
              ],
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(
                    CupertinoIcons.person,
                    size: 20,
                    color: _currentIndex==3 ? kPrimaryColor : Colors.grey,
                  ),
                  onPressed: () {
                    setState(() {
                      currentScreen = ProfileScreen();
                      _currentIndex = 3;
                    });
                    // İstediğiniz sayfayı açabilirsiniz
                  },
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Text("",
                      style: TextStyle(
                          color: _currentIndex==3 ? kPrimaryColor : Colors.grey,
                          fontSize: 17)),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
