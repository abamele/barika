import 'package:barika/privates/orders/single_orders.dart';
import 'package:barika/privates/providers/orders-provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../constants/language_constants.dart';
import '../../publics/widgets/text_widget.dart';
import '../../services/auth_service.dart';

class OrdersPage extends StatelessWidget {
  Authentication _authentication = new Authentication();
  @override
  Widget build(BuildContext context) {
    OrdersProvider orderProvider = Provider.of<OrdersProvider>(context);
    orderProvider.getOrdersData();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF800f2f),
        elevation: 0.0,
        title: Text('Admin'),
        actions: <Widget>[
          IconButton(
            icon: Icon(
              Icons.exit_to_app,
              color: Colors.white,
            ),
            onPressed: () {
              _authentication.signOut(context);
              //Navigator.pushReplacementNamed(context, "/login");
            },
          )
        ],
      ),

      body: orderProvider.getOrdersDataList.isEmpty
          ? Center(
        child: Text("NO DATA"),
      )
          : ListView(
        children: [
          Row(
            children: [
              IconButton(
                icon: Icon(
                  CupertinoIcons.chevron_back,
                  size: 30,
                ),
                onPressed: () {
                  Navigator.pushNamed(context, "/profile");
                },
              ),
              Expanded(
                child: ListTile(
                  title: Center(
                    child: TextWidget(
                      text: "${translation(context).orderDetails}",
                      color: Colors.black,
                      textSize: 20,
                      isTile: true,
                    ),
                  ),
                  onTap: () {
                    //Navigator.pushNamed(context, "/profile");
                  },
                ),
              ),
            ],
          ),
          Divider(
            thickness: 2,
          ),
          ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: orderProvider.getOrdersDataList.length,
            itemBuilder: (context, index) {
              return SingleOrders(
                productModel: orderProvider.getOrdersDataList[index],
              );
            },
          ),
        ],
      ),
    );
  }
}
