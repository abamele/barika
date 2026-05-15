import 'package:flutter/material.dart';

class WithdrawalWidget extends StatefulWidget {
  const WithdrawalWidget({Key? key}) : super(key: key);
  static const String routeName="\WithdrawalWidget";

  @override
  State<WithdrawalWidget> createState() => _WithdrawalWidgetState();
}

class _WithdrawalWidgetState extends State<WithdrawalWidget> {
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
              'withdrawal',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 36,
              ),
            ),
          ),
          Row(
            children: [
              _rowHeader("Logo", 1),
              _rowHeader(" Amount", 2),
              _rowHeader("Bank", 2),
              _rowHeader("Bank account", 2),
              _rowHeader("email", 2),
              _rowHeader("phone", 2),
            ],
          )
        ],
      ),
    );
  }
}
