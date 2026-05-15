import 'package:barika/privates/widgets/side-bar-screen/category_widget.dart';
import 'package:barika/privates/widgets/side-bar-screen/dashboard_widget.dart';
import 'package:barika/privates/widgets/side-bar-screen/order_widget.dart';
import 'package:barika/privates/widgets/side-bar-screen/product_widget.dart';
import 'package:barika/privates/widgets/side-bar-screen/upload_banner_widget.dart';
import 'package:barika/privates/widgets/side-bar-screen/vendor_widget.dart';
import 'package:barika/privates/widgets/side-bar-screen/withdrawal_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_admin_scaffold/admin_scaffold.dart';
import 'package:flutter_iconly/flutter_iconly.dart';

class AdminHomePage extends StatefulWidget {
  const AdminHomePage({Key? key}) : super(key: key);

  @override
  State<AdminHomePage> createState() => _AdminHomePageState();
}

class _AdminHomePageState extends State<AdminHomePage> {
  Widget _selectedItem = DashboardWidget();

  screenSelector(item) {
    switch (item.route) {
      case DashboardWidget.routeName:
        setState(() {
          _selectedItem = DashboardWidget();
        });
        break;
      case VendorWidget.routeName:
        setState(() {
          _selectedItem = VendorWidget();
        });
        break;
      case WithdrawalWidget.routeName:
        setState(() {
          _selectedItem = WithdrawalWidget();
        });
        break;
      case OrderWidget.routeName:
        setState(() {
          _selectedItem = OrderWidget();
        });
        break;
      case ProductWidget.routeName:
        setState(() {
          _selectedItem = ProductWidget();
        });
        break;
      case UploadBannerWidget.routeName:
        setState(() {
          _selectedItem = UploadBannerWidget();
        });
        break;
      case CategoryWidget.routeName:
        setState(() {
          _selectedItem = CategoryWidget();
        });
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return AdminScaffold(
      appBar: AppBar(
        elevation: 0.0,
        title: Text("Management"),
      ),
      sideBar: SideBar(
        items: [
          AdminMenuItem(
              title: 'Dashboard',
              icon: Icons.dashboard,
              route: DashboardWidget.routeName),
          AdminMenuItem(
              title: 'Vendors',
              icon: CupertinoIcons.person_3,
              route: VendorWidget.routeName),
          AdminMenuItem(
              title: 'Withdrawal',
              icon: CupertinoIcons.money_dollar,
              route: WithdrawalWidget.routeName),
          AdminMenuItem(
              title: 'Orders', icon: CupertinoIcons.shopping_cart, route: '/'),
          AdminMenuItem(
              title: 'Products',
              icon: Icons.shop,
              route: ProductWidget.routeName),
          AdminMenuItem(
              title: 'Upload Banners',
              icon: CupertinoIcons.add,
              route: UploadBannerWidget.routeName),
          AdminMenuItem(
              title: 'Categories',
              icon: IconlyLight.category,
              route: CategoryWidget.routeName),
        ],
        selectedRoute: '',
        onSelected: (item){
          screenSelector(item);
        },
        header: Container(
          height: 50,
          width: double.infinity,
          color: const Color(0xff444444),
          child: const Center(
            child: Text(
              'header',
              style: TextStyle(
                color: Colors.white,
              ),
            ),
          ),
        ),
        footer: Container(
          height: 50,
          width: double.infinity,
          color: const Color(0xff444444),
          child: const Center(
            child: Text(
              'footer',
              style: TextStyle(
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
      body: _selectedItem,
    );
  }
}
