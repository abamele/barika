import 'package:barika/models/product_model.dart';
import 'package:barika/publics/screens/carts/cart-provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../components/utils.dart';
import '../../../widgets/text_widget.dart';

class OrderItem extends StatelessWidget {
  final ProductModel e;

  OrderItem({required this.e});

  @override
  Widget build(BuildContext context) {
    CartProvider cartProvider = Provider.of<CartProvider>(context);
    Size size = Utils(context).screensSize;
    Color color = Utils(context).color;
    return Column(
      children: [
        CheckboxListTile(
          controlAffinity: ListTileControlAffinity.leading,
          title: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(
                  right: 8.0,
                ),
                child: FancyShimmerImage(
                  alignment: Alignment.bottomCenter,
                  imageUrl: "${e.productImage}",
                  width: size.width * 0.3,
                  height: size.height * 0.12,
                  boxFit: BoxFit.fill,
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 8.0),
                          child: Text("Desc:"),
                        ),
                        Flexible(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: TextWidget(
                              text: "${e.productDescription!}",
                              color: color,
                              textSize: 17,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 8.0),
                          child: Text("Qte:"),
                        ),
                        Flexible(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: TextWidget(
                              text: "${e.orderQuantity} Pieces",
                              color: color,
                              textSize: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 8.0),
                          child: Text(
                            "Total:",
                            style: TextStyle(fontSize: 14),
                          ),
                        ),
                        Flexible(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: TextWidget(
                              text: "\$${(e.totalUnit).toStringAsFixed(2)}",
                              textSize: 14,
                              color: Colors.black,
                              isTile: true,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          value: e.isChecked,
          onChanged: (value) {
            cartProvider.updateCartItem(e, value!);
            updateTotalPrice(context, e.totalPrice);
          },
        ),
        Divider(
          thickness: 3,
        )
      ],
    );
  }

  void updateTotalPrice(BuildContext context, num totalPrice) async {
    CollectionReference cartCollection =
        FirebaseFirestore.instance.collection('cart');
    QuerySnapshot snapshot = await cartCollection.get();

    if (snapshot.docs.isNotEmpty) {
      DocumentSnapshot doc = snapshot.docs.first;
      await cartCollection.doc(doc.id).update({'totalPrice': totalPrice});
    } else {
      await cartCollection.add({'totalPrice': totalPrice});
    }
  }
}
