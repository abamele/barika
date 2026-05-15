import 'package:barika/constants/colors.dart';
import 'package:barika/provider/user_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:provider/provider.dart';

import '../../constants/language_constants.dart';
import '../../services/auth_service.dart';
import 'bottom_navigation_bar.dart';

class NavberWidget extends StatelessWidget {
  NavberWidget({Key? key}) : super(key: key);
  Authentication _authentication = new Authentication();

  @override
  Widget build(BuildContext context) {
    UserProvider userProvider = Provider.of(context);
    userProvider.getUserData();
    return Drawer(
      backgroundColor: kPrimaryColor,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          UserAccountsDrawerHeader(
            accountName: Text(""),
            accountEmail: Text(""),
            /*currentAccountPicture: Container(
              alignment: Alignment.center,
              child: CircleAvatar(
                backgroundImage: AssetImage("assets/profile-image.jpg"),
                radius: 40,
              ),
            ),*/
            decoration: BoxDecoration(
                image: DecorationImage(
                    image: AssetImage("assets/logo.jpg"), fit: BoxFit.cover)),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: InkWell(
              child: Row(
                children: [
                  Icon(
                    IconlyLight.home,
                    color: Colors.white,
                  ),
                  SizedBox(
                    width: 20,
                  ),
                  Text(
                    '${translation(context).home}',
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.white,
                    ),
                    // style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => BottomNavigationBarWidget(
                          selectedIndex: 0,
                          setLocale: (Locale locale) {},
                        )));
              },
            ),
          ),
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
                  ),*/
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: InkWell(
              child: Row(
                children: [
                  Icon(
                    IconlyLight.category,
                    color: Colors.white,
                  ),
                  SizedBox(
                    width: 20,
                  ),
                  Text(
                    '${translation(context).categories}',
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.white,
                    ),
                    // style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => BottomNavigationBarWidget(
                              selectedIndex: 1,
                              setLocale: (Locale locale) {},
                            )));
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: InkWell(
              child: Row(
                children: [
                  Icon(
                    CupertinoIcons.heart,
                    color: Colors.white,
                  ),
                  SizedBox(
                    width: 20,
                  ),
                  Text(
                    '${translation(context).myFavourites}',
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.white,
                    ),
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
                  Icon(
                    IconlyLight.buy,
                    color: Colors.white,
                  ),
                  SizedBox(
                    width: 20,
                  ),
                  Text(
                    '${translation(context).myCart}',
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.white,
                    ),
                    // style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => BottomNavigationBarWidget(
                          selectedIndex: 2,
                          setLocale: (Locale locale) {},
                        )));
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: InkWell(
              child: Row(
                children: [
                  Icon(
                    IconlyLight.bag2,
                    color: Colors.white,
                  ),
                  SizedBox(
                    width: 20,
                  ),
                  Text(
                    '${translation(context).myOrder}',
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.white,
                    ),
                    // style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
              onTap: () {
                Navigator.pushNamed(context, "/your-order");
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: InkWell(
              child: Row(
                children: [
                  Icon(
                    IconlyLight.profile,
                    color: Colors.white,
                  ),
                  SizedBox(
                    width: 20,
                  ),
                  Text(
                    '${translation(context).myProfile}',
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.white,
                    ),
                    // style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => BottomNavigationBarWidget(
                          selectedIndex: 3,
                          setLocale: (Locale locale) {},
                        )));
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: InkWell(
              child: Row(
                children: [
                  Icon(
                    IconlyLight.logout,
                    color: Colors.white,
                  ),
                  SizedBox(
                    width: 20,
                  ),
                  Text(
                    '${translation(context).logout}',
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.white,
                    ),
                    // style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
              onTap: () {
                _authentication.signOut(
                  context,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
