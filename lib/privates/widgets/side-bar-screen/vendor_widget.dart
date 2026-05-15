import 'package:flutter/material.dart';

class VendorWidget extends StatefulWidget {
  const VendorWidget({Key? key}) : super(key: key);
  static const String routeName = "\VendorWidget";

  @override
  State<VendorWidget> createState() => _VendorWidgetState();
}

class _VendorWidgetState extends State<VendorWidget> {
  Widget _rowHeader(String text, int flex) {
    return Expanded(
      flex: flex,
        child: Container(
      decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade700),
          color: Colors.yellow.shade700),
          child: Text(text),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            alignment: Alignment.topLeft,
            padding: const EdgeInsets.all(10),
            child: const Text(
              'Manage Vendor',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 36,
              ),
            ),
          ),
          Row(
            children: [
              _rowHeader("Logo", 1),
              _rowHeader(" name", 2),
              _rowHeader("City", 2),
              _rowHeader("state", 2),
              _rowHeader("Action", 2),
            ],
          )
        ],
      ),
    );
  }
}
