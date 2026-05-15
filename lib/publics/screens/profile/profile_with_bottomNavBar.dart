/*import 'package:barika/publics/screens/categories/categories-screen/categories_screen.dart';
import 'package:barika/publics/screens/home/home_page.dart';
import 'package:barika/publics/screens/profile/profile_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../constants/language_constants.dart';
import '../carts/your_cart.dart';

class ProfileWithBottomNavBar extends StatefulWidget {
  const ProfileWithBottomNavBar({Key? key}) : super(key: key);

  @override
  State<ProfileWithBottomNavBar> createState() =>
      _ProfileWithBottomNavBarState();
}

class _ProfileWithBottomNavBarState extends State<ProfileWithBottomNavBar> {
  int index = 3;
  final screen = [Body(), CategoriesScreen(), ReviewCart(isVisible: false,), ProfileScreen()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screen[index],
      bottomNavigationBar: NavigationBar(
          selectedIndex: index,
          onDestinationSelected: (index) => setState(() {
                this.index = index;
              }),
          destinations: [
            NavigationDestination(
                icon: Icon(CupertinoIcons.home), label: "${translation(context).home}"),
            NavigationDestination(
                icon: Icon(CupertinoIcons.circle_grid_3x3),
                label: "${translation(context).category}"),
            NavigationDestination(
                icon: Icon(CupertinoIcons.cart), label: "${translation(context).cart}"),
            NavigationDestination(
                icon: Icon(CupertinoIcons.person), label: "${translation(context).profile}"),
          ]),
    );
  }
}*/
