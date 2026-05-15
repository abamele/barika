import 'package:barika/constants/colors.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../../constants/language_constants.dart';
import '../../../models/product_model.dart';
import '../../publics/widgets/text_widget.dart';

class SingleOrders extends StatelessWidget {
    ProductModel productModel;
    SingleOrders({Key? key, required this.productModel}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 20,
          ),
          ListTile(
            title: TextWidget(
              text: "${productModel.dateAdded}",
              color: Colors.black,
              textSize: 20,
            ),
            subtitle: TextWidget(
              text: "${productModel.timeAdded}",
              color: Colors.black,
              textSize: 18,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Center(
              child: FancyShimmerImage(
                alignment: Alignment.bottomCenter,
                imageUrl: "${productModel.productImage}",
                width: MediaQuery.of(context).size.width * 0.4,
                height: MediaQuery.of(context).size.height * 0.22,
                boxFit: BoxFit.fill,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: TextWidget(text: "Order by:", color: Colors.black, textSize: 18),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextWidget(
                          text: "${productModel.status}",
                          color: kPrimaryColor,
                          textSize: 18),
                    ),
                  ],
                ),

                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Text(
                        "Quantity: ",
                        style: TextStyle(fontSize: 20),
                      ),
                    ),
                    TextWidget(
                      text: "${productModel.orderQuantity}",
                      color: Colors.black,
                      textSize: 20,
                      isTile: true,
                    ),
                  ],
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Text(
                        "${translation(context).total}: ",
                        style: TextStyle(fontSize: 20),
                      ),
                    ),
                    TextWidget(
                      text: "\$${productModel.totalUnit?.toStringAsFixed(2)}",
                      color: Colors.black,
                      textSize: 20,
                      isTile: true,
                    ),
                  ],
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Text(
                        "Address: ",
                        style: TextStyle(fontSize: 20),
                      ),
                    ),
                    TextWidget(
                      text: "${productModel.addresse}",
                      color: Colors.black,
                      textSize: 20,
                      isTile: true,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
