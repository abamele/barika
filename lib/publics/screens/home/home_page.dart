import 'package:barika/responsive/responsive.dart';
import 'package:card_swiper/card_swiper.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_badged/flutter_badge.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

import '../../../components/utils.dart';
import '../../../constants/colors.dart';
import '../../../constants/language_constants.dart';
import '../../../provider/category_provider.dart';
import '../../../services/auth_service.dart';
import '../../widgets/bottom_navigation_bar.dart';
import '../../widgets/navbar_widget.dart';
import '../../widgets/rounded-tems-folder/whatsapp_button.dart';
import '../../widgets/text_widget.dart';
import '../carts/cart-provider.dart';
import '../carts/my_cart.dart';
import '../categories/categories-screen/categories_screen.dart';
import '../profile/profile_page.dart';

final ZoomDrawerController z = ZoomDrawerController();

class HomePage extends StatefulWidget {
  int selectedIndex = 0;
  HomePage(
      {Key? key,
      required void Function(Locale locale) setLocale,
      required this.selectedIndex})
      : super(key: key);

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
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
    return Scaffold(
      backgroundColor: kPrimaryColor,
      body: ZoomDrawer(
        controller: z,
        borderRadius: 24,
        style: DrawerStyle.defaultStyle,
        showShadow: true,
        openCurve: Curves.fastOutSlowIn,
        slideWidth: MediaQuery.of(context).size.width * 0.65,
        duration: const Duration(milliseconds: 500),
        angle: 0.0,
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
                              "${Hive.box("userbox").get("firstName").toString()}",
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
                            '${translation(context).home}',
                            style: TextStyle(fontSize: 18),
                            // style: TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                      onTap: () {
                        Navigator.pushNamed(context, "/home");
                      },
                    ),
                  ),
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
    );
  }
}

class Body extends StatefulWidget {
  const Body({Key? key}) : super(key: key);

  @override
  State<Body> createState() => _BodyState();
}

class _BodyState extends State<Body> with SingleTickerProviderStateMixin {
  late AnimationController controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 100),
    value: -1.0,
  );

  bool get isPanelVisible {
    final AnimationStatus status = controller.status;
    return status == AnimationStatus.completed ||
        status == AnimationStatus.forward;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: TwoPanels(
        controller: controller,
      ),
    );
  }
}

class TwoPanels extends StatefulWidget {
  final AnimationController controller;

  const TwoPanels({Key? key, required this.controller}) : super(key: key);

  @override
  _TwoPanelsState createState() => _TwoPanelsState();
}

class _TwoPanelsState extends State<TwoPanels> with TickerProviderStateMixin {
  User? user = FirebaseAuth.instance.currentUser;

  static const _images = [
    "asset/energy_drink_white.jpg",
    "asset/energy_drink_white.jpg",
    "asset/energy_drink_black.jpg",
    "asset/mango_energy_drink_green.jpg",
    "asset/energy_drink_whit_package.jpg",
  ];
  List<String> image = [
    "assets/logo.jpg",
    "assets/energy_drink_white.jpg",
    "assets/mango_energy_drink_green.jpg",
    "assets/energy_drink_black.jpg",
  ];
  List txt = ["Most Sales", "New Product", "Opportunity"];
  final ValueNotifier<int> selectButton = ValueNotifier<int>(0);

  List<Color> gridColor = [
    kPrimaryColor,
    kPrimaryColor,
    kPrimaryColor,
    kPrimaryColor,
  ];
  static const _headerHeight = 32.0;
  late TabController tabController = TabController(length: 3, vsync: this);

  Animation<RelativeRect> getPanelAnimation(BoxConstraints constraints) {
    final _height = constraints.biggest.height;
    final _backPanelHeight = _height - _headerHeight;
    const _frontPanelHeight = -_headerHeight;

    return RelativeRectTween(
      begin: RelativeRect.fromLTRB(
        0.0,
        _backPanelHeight,
        0.0,
        _frontPanelHeight,
      ),
      end: const RelativeRect.fromLTRB(0.0, 100, 0.0, 0.0),
    ).animate(
      CurvedAnimation(parent: widget.controller, curve: Curves.linear),
    );
  }

  @override
  void initState() {
    CategoryProvider cartProvider = Provider.of(context, listen: false);
    cartProvider.getCartData();
    cartProvider.counter;
    super.initState();
  }

  Widget bothPanels(BuildContext context, BoxConstraints constraints) {
    CartProvider cartProvider = Provider.of(context);
    cartProvider.getCartData();
    final utils = Utils(context);
    Size size = utils.screensSize;
    return Stack(
      children: <Widget>[
        Scaffold(
          backgroundColor: darkSlateBlueColor,
          appBar: AppBar(
            backgroundColor: darkSlateBlueColor,
            title: Text("Barika Drinks"),
            elevation: 0.0,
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
          body: Responsive(
            mobile: Container(),
            tablet: Container(),
            desktop: ListView(
              children: [
                AspectRatio(
                  aspectRatio: 3,
                  child: Swiper(
                    itemBuilder: (context, index) {
                      final images = image[index];
                      return Image.asset(
                        images,
                        fit: BoxFit.fill,
                      );
                    },
                    duration: 500,
                    indicatorLayout: PageIndicatorLayout.COLOR,
                    autoplay: true,
                    itemCount: image.length,
                    pagination: const SwiperPagination(
                        alignment: Alignment.bottomCenter,
                        builder: DotSwiperPaginationBuilder(
                            color: Colors.white, activeColor: Colors.red)),
                    //control: const SwiperControl(color: Colors.black),
                  ),
                ),
                SizedBox(
                  height: 30,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                        child:
                        filtreTextWidget(0, translation(context).mostSales)),
                    Expanded(
                        child:
                        filtreTextWidget(1, translation(context).newProduct)),
                    Expanded(
                        child: filtreTextWidget(
                            2, translation(context).opportunity)),
                  ],
                ),
                const SizedBox(
                  height: 10,
                ),
                ValueListenableBuilder(
                    valueListenable: selectButton,
                    builder: (BuildContext context, int value, Widget? child) {
                      int lastminute = 0;
                      if (value == 0) {
                        lastminute = 1;
                      } else if (value == 1) {
                        lastminute = 2;
                      } else if (value == 2) {
                        lastminute = 3;
                      }
                      return SizedBox(
                        height: 200,
                        child: ListView.builder(
                            shrinkWrap: true,
                            itemCount: lastminute,
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (BuildContext context, index) {
                              return buildDataTable(lastminute, txt[index]);
                            }),
                      );
                    }),
                SizedBox(
                  height: 30,
                ),
              ],
            ),
            paddingWidth: size.width * 0.15,
            bgColor: darkSlateBlueColor,
          ),
          floatingActionButton: WhatsappButton(),
          //bottomNavigationBar: BottomNavigationBarWidget(),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: bothPanels,
    );
  }

  Widget filtreTextWidget(int index, String txt) {
    return ValueListenableBuilder(
      valueListenable: selectButton,
      builder: (BuildContext context, int value, Widget? child) {
        return Column(
          children: [
            TextButton(
              child: TextWidget(
                text: txt,
                color: value == index ? kPrimaryColor : Colors.black38,
                textSize: 16,
                isTile: true,
              ),
              onPressed: () {
                setState(() {
                  selectButton.value = index;
                });
              },
            ),
            Container(
              height: 5.0,
              width: 100,
              decoration: BoxDecoration(
                  color: value == index ? kPrimaryColor : Colors.white),
            )
          ],
        );
      },
    );
  }

  Widget buildDataTable(int orderInfo, index) {
    /*List ordersDetails = orderInfo["orderDetails"];
    double orderPrice = orderInfo["orderPrice"].runtimeType == int
        ? orderInfo["orderPrice"].toDouble()
        : orderInfo["orderPrice"];*/
    if (orderInfo == 1) {
      return SizedBox(
        height: 200,
        child: ListView.builder(
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            itemCount: orderInfo,
            itemBuilder: (context, index) {
              return GestureDetector(
                child: Card(
                  margin: EdgeInsets.all(10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15.0),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset("assets/energy_drink_whit_package.jpg"),
                  ),
                ),
                onTap: () {
                  /*Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => FoodDetails()));*/
                },
              );
            }),
      );
    } else if (orderInfo == 2) {
      return SizedBox(
        height: 200,
        child: ListView.builder(
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            itemCount: orderInfo,
            itemBuilder: (context, index) {
              return GestureDetector(
                child: Card(
                  margin: EdgeInsets.all(10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15.0),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset("assets/black_drink_palet.jpg"),
                  ),
                ),
                onTap: () {
                  /*Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => FoodDetails()));*/
                },
              );
            }),
      );
    } else {
      return SizedBox(
        height: 200,
        child: ListView.builder(
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            itemCount: orderInfo,
            itemBuilder: (context, index) {
              return GestureDetector(
                child: Card(
                  margin: EdgeInsets.all(10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15.0),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset("assets/opp_image.jpg"),
                  ),
                ),
                onTap: () {
                  /*Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => FoodDetails()));*/
                },
              );
            }),
      );
    }
  }

  Widget _imageView(String image) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: ClipRRect(
        clipBehavior: Clip.antiAlias,
        borderRadius: BorderRadius.circular(8),
        child: Image.network(image, fit: BoxFit.cover),
      ),
    );
  }

  ///[IndicatorWidgetBuilder]
  Widget? _indicatorBuilder(BuildContext context, int index, int length) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(8),
          topRight: Radius.circular(8),
          bottomRight: Radius.circular(8),
          bottomLeft: Radius.circular(8),
        ),
      ),
      child: RichText(
        text: TextSpan(
          text: '${index + 1}',
          style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF6D5EF7),
              fontWeight: FontWeight.w500),
          children: [
            const TextSpan(
              text: '/',
              style: TextStyle(fontSize: 14, color: Color(0xFF6D5EF7)),
            ),
            TextSpan(
              text: '$length',
              style: const TextStyle(
                  fontSize: 16,
                  color: Color(0xFF6D5EF7),
                  fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }

  ///预加载图片
  Future<void> precache() async {
    for (var image in _images) {
      precacheImage(AssetImage(image), context);
    }
  }
}
