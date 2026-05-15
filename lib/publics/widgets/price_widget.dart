import 'package:barika/publics/widgets/text_widget.dart';
import 'package:flutter/material.dart';

class PriceWidget extends StatelessWidget {
  PriceWidget(
      {Key? key,
      required this.salePrice,
      required this.price,
      required this.textPrice,
      required this.isOnSale})
      : super(key: key);
  final num? salePrice, price;
  final String textPrice;
  final bool isOnSale;

  @override
  Widget build(BuildContext context) {
    //Color color = Utils(context).color;
    num? userPrice = isOnSale ? salePrice : price;
    return FittedBox(
      child: Row(
        children: [
          TextWidget(
            text: "\$${(userPrice! * num.parse(textPrice)).toStringAsFixed(2)}",
            color: Colors.green,
            textSize: 18,
            isTile: true,
          ),
          SizedBox(
            width: 5,
          ),
          Visibility(
            visible: isOnSale ? true : false,
            child: Text(
              "\$${(price! * num.parse(textPrice)).toStringAsFixed(2)}",
              style: TextStyle(
                  fontSize: 15,
                  color: Colors.black,
                  decoration: TextDecoration.lineThrough),
            ),
          ),
          TextWidget(
            text: "/Box",
            color: Colors.black,
            textSize: 20,
            isTile: true,
          )
        ],
      ),
    );
  }
}
