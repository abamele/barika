import 'package:barika/constants/context_extension.dart';
import 'package:barika/publics/screens/categories/categories-products-screen/category_product_page.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';

import '../../../components/utils.dart';
import '../../../models/cotegory_model.dart';
import '../../widgets/text_widget.dart';

class SingleCategory extends StatefulWidget {
  SingleCategory({Key? key, required this.categoryModel}) : super(key: key);
  CategoryModel? categoryModel;

  @override
  State<SingleCategory> createState() => _SingleCategoryState();
}

class _SingleCategoryState extends State<SingleCategory> {
  @override
  Widget build(BuildContext context) {
    Size size = Utils(context).screensSize;
    return GestureDetector(
      child: Container(
        width: context.dynamicWidth(0.28),
        height: context.dynamicHeight(0.36),
        child: Card(
          elevation: 3.0,
          color: Colors.white,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              FancyShimmerImage(
                imageUrl: "${widget.categoryModel?.categoryImage}",
                height: size.height * 0.2,
                boxFit: BoxFit.fill,
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextWidget(
                  text: "${widget.categoryModel?.productCategory}",
                  color: Color(0xff4F4F4F),
                  textSize: 15,
                  isTile: true,
                ),
              )
            ],
          ),
        ),
      ),
      onTap: () async {
        await Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => CategoryProductPage(
                      categoryName: widget.categoryModel?.productCategory,
                    )));
      },
    );
  }
}
