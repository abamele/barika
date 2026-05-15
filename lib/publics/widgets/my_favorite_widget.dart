import 'package:barika/constants/colors.dart';
import 'package:barika/publics/widgets/price_widget.dart';
import 'package:barika/publics/widgets/text_widget.dart';
import 'package:flutter/material.dart';

import '../../../components/utils.dart';

class MyFavoritesWidget extends StatefulWidget {
  const MyFavoritesWidget({Key? key}) : super(key: key);

  @override
  State<MyFavoritesWidget> createState() => _MyFavoritesWidgetState();
}

class _MyFavoritesWidgetState extends State<MyFavoritesWidget> {
  final _quantityTextController = TextEditingController();
  @override
  void initState() {
    _quantityTextController.text = "1";
    super.initState();
  }

  @override
  void dispose() {
    _quantityTextController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Color color = Utils(context).color;
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.only(top: 8.0, left: 8.0, right: 8.0),
        child: Card(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(3.0),
                child: Text(""),
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  /* FancyShimmerImage(
                    imageUrl:
                        "https://static.ticimax.cloud/37071/uploads/urunresimleri/buyuk/malta-erigi-yenidunya-494c-8.jpg",
                    width: size.width * 0.4,
                    height: size.height * 0.22,
                    boxFit: BoxFit.fill,
                  ),*/
                  Container(
                    width: 150,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset("assets/energy_drink_black.jpg"),
                    ),
                  ),
                  Column(
                    children: [
                      /* Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: TextWidget(
                          text: "1kg",
                          color: color,
                          textSize: 22,
                          isTile: true,
                        ),
                      ),*/
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: TextWidget(
                          text: "269ml Empty Printed...",
                          color: color,
                          textSize: 16,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: PriceWidget(
                          salePrice: 2,
                          price: 5,
                          textPrice: _quantityTextController.text,
                          isOnSale: true,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: TextWidget(
                          text: "min. Order: 2000 Boxes",
                          color: color,
                          textSize: 16,
                        ),
                      ),
                      SizedBox(
                        height: 8.0,
                      ),
                      Container(
                        decoration: BoxDecoration(
                            color: kPrimaryColor,
                            borderRadius: BorderRadius.circular(16)),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: TextWidget(
                            text: "Contact Supplier",
                            color: Colors.white,
                            textSize: 17,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(""),
                      )
                    ],
                  )
                ],
              ),
            ],
          ),
        ),
      ),
      onTap: () {
        /*Navigator.push(context,
            MaterialPageRoute(builder: (context) => BeverageDetails()));*/
      },
    );
  }
}

