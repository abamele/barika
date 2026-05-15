import 'dart:io';
import 'package:barika/main.dart';
import 'package:barika/provider/user_provider.dart';
import 'package:circle_flags/circle_flags.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_badged/flutter_badge.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart';

import 'package:barika/publics/screens/profile/edit_profile.dart';
import '../check-out/delivery-details/delivery-details.dart';
import '../../../constants/colors.dart';
import '../../../constants/language_constants.dart';
import '../../../models/language.dart';
import '../../../provider/auth_provider.dart';
import '../../../provider/dark_theme_provider.dart';

import '../../../services/auth_service.dart';
import '../../widgets/bottom_navigation_bar.dart';
import '../../widgets/navbar_widget.dart';
import '../../widgets/rounded-tems-folder/whatsapp_button.dart';
import '../../widgets/text_widget.dart';
import '../carts/cart-provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Authentication _authentication = new Authentication();
  AuthNotifier authNotifier = AuthNotifier();

  void launchWhatsapp(
    String phone,
    String message,
  ) async {
    final url = 'https://wa.me/90$phone?text=$message';

    await launchUrlString(
      url,
      mode: LaunchMode.externalApplication,
    );
  }

  String name = "Account Information";
  final Uri phonenumber = Uri.parse("https://wa.me/90546671680");
  void lunchWhatshapp({number, message}) async {
    String whatsappUrl_android = "https://wa.me/$number?text=$message";
    var whatsappUrl_ios = "https://wa.me/$number";
    if (Platform.isIOS) {
      if (await canLaunchUrl(Uri.parse(whatsappUrl_ios))) {
        await launchUrl(Uri.parse(whatsappUrl_ios));
      } else {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Whatsapp no installed")));
      }
    }
    if (await canLaunchUrl(Uri.parse(whatsappUrl_android))) {
      await launchUrl(Uri.parse(whatsappUrl_android));
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Whatsapp no installed")));
    }
  }

  String _value = 'one';
  @override
  Widget build(BuildContext context) {
    CartProvider cartProvider = Provider.of(context);
    cartProvider.getCartData();
    UserProvider userProvider = Provider.of(context);
    userProvider.getUserData();
    final themeState = Provider.of<DarkThemeProvider>(context);
    final Color color = themeState.getDarkTheme ? Colors.white : Colors.black;

    return Scaffold(
        appBar: AppBar(
          elevation: 0.0,
          backgroundColor: kPrimaryColor,
          title: Text("Barika Drinks"),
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
                await Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => BottomNavigationBarWidget(
                          selectedIndex: 2,
                          setLocale: (Locale locale) {},
                        )));
              },
            ),
          ],
        ),
        drawer: NavberWidget(),
        body: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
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
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => BottomNavigationBarWidget(
                                  selectedIndex: 0,
                                  setLocale: (Locale locale) {},
                                )));
                      },
                    ),
                    Expanded(
                      child: ListTile(
                        title: Center(
                          child: TextWidget(
                            text: "${userProvider.currentUserData?.firstName}",
                            color: color,
                            textSize: 18,
                            isTile: true,
                          ),
                        ),
                        subtitle: Center(
                          child: Text(
                            "${userProvider.currentUserData?.email}",
                            style: TextStyle(fontSize: 11),
                          ),
                        ),
                      ),
                    ),
                    Theme(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: DropdownButton<Language>(
                          dropdownColor: Colors.white,
                          underline: const SizedBox(),
                          icon: const Icon(
                            Icons.language,
                            color: Colors.grey,
                            size: 40,
                          ),
                          onChanged: (Language? language) async {
                            if (language != null) {
                              Locale _locale =
                                  await setLocale(language.languageCode);
                              MyApp.setLocale(context, _locale);
                            }
                            setState(() {});
                          },
                          items: Language.languageList()
                              .map<DropdownMenuItem<Language>>(
                                (e) => DropdownMenuItem<Language>(
                                  value: e,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: <Widget>[
                                      CircleFlag(
                                        e.flag,
                                        size: 30,
                                      ),
                                      Text(e.name, style: TextStyle(color: color),)
                                    ],
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                      ),
                      data: new ThemeData.dark(),
                    ),
                  ],
                ),
              ),
              /*Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ListTile(
                      //leading: Icon(IconlyLight.arrowLeft2, size: 30,),
                      title: TextWidget(
                        text: "${translation(context).myProfile}",
                        color: color,
                        textSize: 20,
                        isTile: true,
                      ),
                    ),
                  ),*/

              Container(
                margin: EdgeInsets.only(left: 8.0),
                child: ListTile(
                  leading: Icon(
                    IconlyLight.location,
                    size: 30,
                  ),
                  title: Text("${userProvider.currentUserData?.address}"),
                  onTap: () {},
                ),
              ),
              Divider(
                thickness: 2,
              ),
              SizedBox(
                height: 20,
              ),
              Container(
                child: ListTile(
                  title: TextWidget(
                    text: "${translation(context).accountInformation}",
                    color: color,
                    textSize: 22,
                  ),
                  leading: Icon(IconlyLight.profile),
                  trailing: Icon(IconlyLight.arrowRight2),
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => EditProfile(
                                  userProvider: userProvider,
                                )));
                  },
                ),
              ),
              ListTile(
                title: TextWidget(
                  text: "${translation(context).myOrder}",
                  color: color,
                  textSize: 22,
                ),
                leading: Icon(IconlyLight.bag2),
                trailing: Icon(IconlyLight.arrowRight2),
                onTap: () {
                  Navigator.pushNamed(context, "/your-order");
                },
              ),
              ListTile(
                title: TextWidget(
                  text: "${translation(context).myFavourites}",
                  color: color,
                  textSize: 22,
                ),
                leading: Icon(CupertinoIcons.heart),
                trailing: Icon(IconlyLight.arrowRight2),
                onTap: () {
                  Navigator.pushNamed(context, "/wishlist");
                },
              ),
              ListTile(
                title: TextWidget(
                  text: "${translation(context).myCart}",
                  color: color,
                  textSize: 22,
                ),
                leading: Icon(IconlyLight.buy),
                trailing: Icon(IconlyLight.arrowRight2),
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
              /* SwitchListTile(
                  title: TextWidget(
                    text: themeState.getDarkTheme
                        ? "${translation(context).lightMode}"
                        : "${translation(context).lightMode}",
                    color: color,
                    textSize: 18,
                  ),
                  secondary: Icon(themeState.getDarkTheme
                      ? Icons.dark_mode_outlined
                      : Icons.light_mode_outlined),
                  onChanged: (bool value) {
                    themeState.setDarkTheme = value;
                  },
                  value: themeState.getDarkTheme,
                ),*/
              ListTile(
                title: TextWidget(
                  text: "${translation(context).logout}",
                  color: color,
                  textSize: 22,
                ),
                leading: Icon(IconlyLight.logout),
                trailing: Icon(IconlyLight.arrowRight2),
                onTap: () {
                  _authentication.signOut(context);
                },
              ),
              /*   SizedBox(
                  height: 20,
                ),
                Container(
                  margin: EdgeInsets.only(right: 60),
                  alignment: Alignment.topRight,
                  child: IconButton(
                    icon: Icon(
                      Icons.whatsapp,
                      color: kPrimaryColor,
                      size: 70,
                    ),
                    onPressed: () {
                      launchWhatsApp();
                    },
                  ),
                ),*/
              /*InkWell(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        IconlyLight.call,
                        color: kPrimaryColor,
                        size: 40,
                      ),
                      Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                            border: Border.all(
                                color: kPrimaryColor,
                                width: MediaQuery.of(context).size.width * 0.01)),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            TextWidget(
                              text: "905319453804",
                              color: kPrimaryColor,
                              textSize: 20,
                              isTile: true,
                            ),
                            TextWidget(
                                text: "Contact Customer Service",
                                color: color,
                                textSize: 16)
                          ],
                        ),
                      ),
                    ],
                  ),
                  onTap: () async {
                    */ /*String whatsapp = "https://wa.me/905466716860";
                    await launchUrlString(whatsapp,
                    mode: LaunchMode.externalApplication);*/ /*
                    */ /* lunchWhatshapp(
                        number: "905466716860", message: "Bonjour");*/ /*
                    */ /*String telephoneUrl = "tel:$telephoneNumber";

                    if (await canLaunch(telephoneUrl)) {
                      await launch(telephoneUrl);
                    } else {
                      throw "Can't phone that number.";
                    }*/ /*
                    */ /*launchWhatsapp("5466716860", "Bonjour");*/ /*
                    launchWhatsApp();

                  },
                ),*/
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: Text(""),
              )
            ],
          ),
        ),
        floatingActionButton: WhatsappButton());
  }

  Widget _listTile(
      {required String title,
      String? subtitle,
      required IconData icon,
      required Color color,
      required Function onPress}) {
    return ListTile(
      title: TextWidget(
        text: subtitle == null ? "" : subtitle,
        color: color,
        textSize: 22,
        isTile: true,
      ),
      subtitle: TextWidget(
        text: subtitle == null ? "" : subtitle,
        color: color,
        textSize: 18,
      ),
      leading: Icon(icon),
      trailing: Icon(icon),
      onLongPress: () {
        onPress();
      },
    );
  }
}
