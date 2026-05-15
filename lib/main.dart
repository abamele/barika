import 'package:barika/privates/providers/orders-provider.dart';
import 'package:barika/provider/check-out-provider.dart';
import 'package:barika/provider/order_provider.dart';
import 'package:barika/provider/user_provider.dart';
import 'package:barika/provider/wishList_provider.dart';
import 'package:barika/publics/screens/carts/cart-submit.dart';
import 'package:barika/publics/screens/carts/cart-provider.dart';
import 'package:barika/publics/screens/categories/categories-screen/categories_screen.dart';
import 'package:barika/publics/screens/oders/your_order_screen.dart';
import 'package:barika/publics/screens/profile/profile_page.dart';
import 'package:barika/publics/screens/users/login_screen.dart';
import 'package:barika/publics/screens/phone-auth/phone_auth_screen.dart';
import 'package:barika/publics/screens/wishList/wishList_screen.dart';
import 'package:barika/publics/widgets/bottom_navigation_bar.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:barika/provider/auth_provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'constants/language_constants.dart';

import 'package:barika/provider/category_provider.dart';
import 'package:barika/provider/dark_theme_provider.dart';
import 'package:barika/provider/health_and_personal_care_provider.dart';
import 'package:barika/provider/home_and_appliance_provider.dart';
import 'package:barika/provider/product_provider.dart';
import 'package:barika/publics/screens/onboarding/onboarding.dart';
import 'package:barika/publics/screens/users/login_page.dart';
import 'package:barika/privates/providers/product_provider.dart';
import 'package:barika/privates/providers/product_details.dart';
import 'package:barika/privates/admin/admin_screen.dart';

void main() async {
  await Hive.initFlutter("localdatabase");
  await Hive.openBox("userbox");
  // await Hive.openBox("rememberbox");
  // Hive.box("rememberbox").clear();
  // Hive.box("userbox").clear();
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
      options: FirebaseOptions(
          apiKey: "AIzaSyAy8VOqUdbRDIzcGB8j3l1h_Pv7Hrnw84o",
          authDomain: "barika-8bfa5.firebaseapp.com",
          projectId: "barika-8bfa5",
          storageBucket: "barika-8bfa5.appspot.com",
          messagingSenderId: "119373247023",
          appId: "1:119373247023:web:ff4246d13baaf3c2aa4cda",
          measurementId: "G-52JP4P0NNG"
      ));

  await Future.delayed(Duration(seconds: 5));
  FlutterNativeSplash.remove();

  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();

  static void setLocale(BuildContext context, Locale newLocale) {
    _MyAppState? state = context.findAncestorStateOfType<_MyAppState>();
    state?.setLocale(newLocale);
  }
}

class _MyAppState extends State<MyApp> {
  /*DarkThemeProvider themeChangeProvider = DarkThemeProvider();

  void getCurrentAppTheme() async {
    themeChangeProvider.setDarkTheme =
        await themeChangeProvider.darkThemePrefs.getTheme();
  }

  @override
  void initState() {
    getCurrentAppTheme();
    super.initState();
  }*/
  Locale? _locale;
  void setLocale(Locale locale) {
    _locale = locale;
    setState(() {});
  }

  @override
  void didChangeDependencies() {
    getLocale().then((locale) => {setLocale(locale)});
    super.didChangeDependencies();
  }

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AuthNotifier>(
            create: (context) => AuthNotifier()),
        ChangeNotifierProvider<CategoryProvider>(
            create: (context) => CategoryProvider()),
        ChangeNotifierProvider<ProductDetail>(
            create: (context) => ProductDetail()),
        ChangeNotifierProvider<DarkThemeProvider>(
          create: (context) => DarkThemeProvider(),
        ),
        ChangeNotifierProvider<ProductProvider>(
          create: (context) => ProductProvider(),
        ),
        ChangeNotifierProvider<HomeAndApplianceProvider>(
          create: (context) => HomeAndApplianceProvider(),
        ),
        ChangeNotifierProvider<HealthAndPersonalCareProvider>(
          create: (context) => HealthAndPersonalCareProvider(),
        ),
        ChangeNotifierProvider<AddProductProvider>(
          create: (context) => AddProductProvider(),
        ),
        ChangeNotifierProvider<WishlistProvider>(
          create: (context) => WishlistProvider(),
        ),
        ChangeNotifierProvider<OrderProvider>(
          create: (context) => OrderProvider(),
        ),
        ChangeNotifierProvider<UserProvider>(
          create: (context) => UserProvider(),
        ),
        ChangeNotifierProvider<CartProvider>(
          create: (context) => CartProvider(),
        ),
        ChangeNotifierProvider<OrdersProvider>(
          create: (context) => OrdersProvider(),
        ),
        ChangeNotifierProvider<CheckoutProvider>(
          create: (context) => CheckoutProvider(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: _locale,
        title: 'Flutter Demo',
        routes: {
          "/welcome": (context) => WelcomeScreen(),
          "/login": (context) => LoginPage(),
          LoginScreen.id: (context) => LoginScreen(),
          PhoneAuthScreen.id: (context) => PhoneAuthScreen(),
          "/home": (context) => BottomNavigationBarWidget(
                setLocale: setLocale, selectedIndex: 0,
              ),
          "/admin": (context) => AdminScreen(),
          "/category": (context) => CategoriesScreen(),
          "/cart": (context) => CartPage(),
          "/your-order": (context) => YourOrderScreen(),
          "/wishlist": (context) => WishlistScreen(),
          "/profile": (context) => ProfileScreen(),
        },
        initialRoute: "/login",
      ),
    );
  }
}
