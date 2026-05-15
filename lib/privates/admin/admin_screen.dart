import 'package:barika/privates/edit-product/edit_product.dart';
import 'package:flutter/material.dart';

import '../../publics/widgets/text_widget.dart';
import '../../services/auth_service.dart';
import '../add-new-product/add_product.dart';
import '../orders/orders-page.dart';

class AdminScreen extends StatefulWidget {
  const AdminScreen({Key? key}) : super(key: key);

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  Authentication _authentication = new Authentication();
  @override
  Widget build(BuildContext context) {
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
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ListTile(
              trailing: Icon(Icons.chevron_right),
              title: TextWidget(
                text: "Add New Product",
                color: Colors.black,
                textSize: 20,
                isTile: true,
              ),
              onTap: () async {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => AddProduct()));
              },
            ),
          ), //
          Divider(
            thickness: 2,
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ListTile(
              trailing: Icon(Icons.chevron_right),
              title: TextWidget(
                text: "Manage My Products",
                color: Colors.black,
                textSize: 20,
                isTile: true,
              ),
              onTap: () async {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => EditProduct(),
                  ),
                );
              },
            ),
          ),
          Divider(
            thickness: 2,
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ListTile(
              trailing: Icon(Icons.chevron_right),
              title: TextWidget(
                text: "Orders",
                color: Colors.black,
                textSize: 20,
                isTile: true,
              ),
              onTap: () async {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => OrdersPage(),
                  ),
                );
              },
            ),
          ),
          Divider(
            thickness: 2,
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ListTile(
              trailing: Icon(Icons.chevron_right),
              title: TextWidget(
                text: "My Customers List",
                color: Colors.black,
                textSize: 20,
                isTile: true,
              ),
              onTap: () async {
                /*Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Customers(),
                  ),
                );*/
              },
            ),
          ),
          Divider(
            thickness: 2,
          ),
        ],
      ),
    );
  }
}