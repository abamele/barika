import 'dart:io';

import 'package:barika/models/product_model.dart';
import 'package:barika/publics/widgets/text_widget.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../../components/utils.dart';
import '../../constants/colors.dart';
import '../../provider/category_provider.dart';
import '../providers/product_provider.dart';

class EditProduct extends StatefulWidget {
  const EditProduct({Key? key}) : super(key: key);

  @override
  State<EditProduct> createState() => _EditProductState();
}

class _EditProductState extends State<EditProduct> {
  final _formKey = GlobalKey<FormState>();
  CategoryProvider? allProduct;

  File? _pickedImage;
  // this method to upload the images from device to firebase
  Future<void> _pickImage() async {
    if (!kIsWeb) {
      final ImagePicker _picker = ImagePicker();
      XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        var selected = File(image.path);
        print("................${selected}");
        setState(() {
          _pickedImage = selected;
        });
      } else {
        print('No image has been picked');
      }
    } else if (kIsWeb) {
      final ImagePicker _picker = ImagePicker();
      XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        var f = await image.readAsBytes();
        setState(() {
          //webImage = f;
          _pickedImage = File('a');
        });
      } else {
        print('No image has been picked');
      }
    } else {
      print('Something went wrong');
    }
  }

  void _clearForm() {
    setState(() {
      _pickedImage = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    allProduct = Provider.of<CategoryProvider>(context);
    allProduct?.getProductData();
    Size size = Utils(context).screensSize;
    Color color = Utils(context).color;
    return Scaffold(
      backgroundColor: lightCadetBlueColor,
      appBar: AppBar(
        elevation: 0.0,
        backgroundColor: darkRedColor,
        title: Text("Edit Product"),
        centerTitle: true,
      ),
      body: allProduct!.getProductDataList.isEmpty
          ? Container(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Icon(
                      FontAwesomeIcons.boxOpen,
                      size: 80,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextWidget(
                      text: 'Nothing to show',
                      color: Colors.black,
                      textSize: 20,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextWidget(
                      text: 'Add Your First Product to sell',
                      color: Colors.black,
                      textSize: 24,
                      isTile: true,
                    ),
                  )
                ],
              ),
            )
          : Container(
              child: ListView(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ListTile(
                      title: Center(
                        child: TextWidget(
                          text: 'Your Products',
                          color: Colors.black,
                          textSize: 28,
                          isTile: true,
                        ),
                      ),
                      subtitle: Center(
                        child: TextWidget(
                          text: 'Swipe RIGHT to Delete or to Edit',
                          color: Colors.black,
                          textSize: 18,
                        ),
                      ),
                    ),
                  ),
                  ListView.builder(
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: allProduct?.getProductDataList.length,
                      itemBuilder: (context, index) {
                        ProductModel data =
                            allProduct!.getProductDataList[index];
                        return Padding(
                          padding: const EdgeInsets.all(3.0),
                          child: Slidable(
                            key: Key("${data.productId}"),
                            endActionPane:
                                ActionPane(motion: ScrollMotion(), children: [
                              SlidableAction(
                                onPressed: (BuildContext context) {
                                  showProdEdit(
                                      data.productId,
                                      data.productCategory,
                                      data.productImage,
                                      data.productDescription,
                                      data.productOriginalPrice,
                                      data.productDiscountPrice,
                                      data.productCapacity,
                                      data.productWieght,
                                      data.productShelfLife,
                                      data.productContainerLoadage,
                                      data.orderQuantity,
                                      data.productCoverage,
                                      data.quickModelNo,
                                      data.quickMainIngredient,
                                      data.quickPackagingMaterial,
                                      data.quickType,
                                      data.quickCertification,
                                      data.quickShelfLife);
                                  setState(() {});
                                  print(
                                      "........................${data.productId}");
                                },
                                icon: Icons.edit,
                                backgroundColor: exColor,
                              ),
                              SlidableAction(
                                onPressed: (BuildContext context) {
                                  print("${data.productId}");
                                  setState(() {
                                    allProduct?.deleteProduct(data.productId);
                                  });
                                  /*productDelete(id);
                                showSortingUpdateDialog();*/
                                },
                                icon: Icons.cancel,
                                backgroundColor: crimsonColor,
                              ),
                            ]),
                            child: Card(
                              key: ValueKey(2),
                              child: Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: FancyShimmerImage(
                                      imageUrl: "${data.productImage}",
                                      width: size.width * 0.4,
                                      height: size.height * 0.2,
                                      boxFit: BoxFit.fill,
                                    ),
                                  ),
                                  Expanded(
                                    child: Column(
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
                                            text:
                                                "${data.productDescription}",
                                            color: color,
                                            textSize: 16,
                                          ),
                                        ),
                                        Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Text(
                                                "23") /*PriceWidget(
                                  salePrice: 23,
                                  price: productModel.productDiscountPrice,
                                  textPrice: _quantityTextController.text,
                                  isOnSale: true,
                              ),*/
                                            ),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: TextWidget(
                                            text: "20/ Boxes",
                                            color: color,
                                            textSize: 16,
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Text(""),
                                        )
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                ],
              ),
            ),
    );
  }

  showProdEdit(
    String? productId,
    String? productCategory,
    String? productImage,
    String? productSpecification,
    num? productOriginalPrice,
    num? productDiscountPrice,
    num? productCapacity,
    String? productWieght,
    String? productShelfLife,
    String? productContainerLoadage,
    num? productMinOrder,
    String? productCoverage,
    String? quickModelNo,
    String? quickMainIngredient,
    String? quickPackagingMaterial,
    String? quickType,
    String? quickCertification,
    String? quickShelfLife,
  ) {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          final product =
              Provider.of<AddProductProvider>(context, listen: false);
          Size size = Utils(context).screensSize;
          Color color = Utils(context).color;
          return AlertDialog(
            title: Center(child: const Text("Update Product")),
            content: SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    GestureDetector(
                      child: Stack(
                        children: [
                          SizedBox(
                              height: 150,
                              width: 250,
                              child: Padding(
                                padding: const EdgeInsets.all(5.0),
                                child: _pickedImage == null
                                    ? FancyShimmerImage(
                                        alignment: Alignment.bottomCenter,
                                        imageUrl: "${productImage}",
                                        width: size.width * 0.4,
                                        height: size.height * 0.22,
                                        boxFit: BoxFit.fill,
                                      )
                                    : Image.file(_pickedImage!,
                                        fit: BoxFit.fill),
                              )),
                          Positioned(
                            top: 30,
                            left: 40,
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: IconButton(
                                icon: Icon(
                                  Icons.add_a_photo,
                                  color: Colors.white,
                                  size: 40,
                                ),
                                color: Color(0xFF757575),
                                onPressed: () async {
                                  _pickImage();
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                      onTap: () async {},
                    ),
                    SizedBox(
                      height: 30,
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextFormField(
                        initialValue: productCategory,
                        validator: (value) {
                          return null;
                        },
                        onSaved: (newvalue) {
                          productCategory = newvalue;
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextFormField(
                        initialValue: productSpecification,
                        validator: (value) {
                          return null;
                        },
                        onSaved: (newvalue) {
                          productSpecification = newvalue;
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextFormField(
                        initialValue: productOriginalPrice.toString(),
                        validator: (value) {
                          return null;
                        },
                        onSaved: (newvalue) {
                          productOriginalPrice = num.parse(newvalue!);
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextFormField(
                        initialValue: productDiscountPrice.toString(),
                        validator: (value) {
                          return null;
                        },
                        onSaved: (newvalue) {
                          productDiscountPrice = num.parse(newvalue!);
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextFormField(
                        initialValue: productCapacity.toString(),
                        validator: (value) {
                          return null;
                        },
                        onSaved: (newvalue) {
                          productCapacity = num.parse(newvalue!);
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextFormField(
                        initialValue: productWieght,
                        validator: (value) {
                          return null;
                        },
                        onSaved: (newvalue) {
                          productWieght = newvalue;
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextFormField(
                        initialValue: productShelfLife,
                        validator: (value) {
                          return null;
                        },
                        onSaved: (newvalue) {
                          productShelfLife = newvalue;
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextFormField(
                        initialValue: productContainerLoadage,
                        validator: (value) {
                          return null;
                        },
                        onSaved: (newvalue) {
                          productContainerLoadage = newvalue;
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextFormField(
                        initialValue: productMinOrder.toString(),
                        validator: (value) {
                          return null;
                        },
                        onSaved: (newvalue) {
                          productMinOrder = num.parse(newvalue!);
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextFormField(
                        initialValue: productCoverage,
                        validator: (value) {
                          return null;
                        },
                        onSaved: (newvalue) {
                          productCoverage = newvalue;
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextFormField(
                        initialValue: quickModelNo,
                        validator: (value) {
                          return null;
                        },
                        onSaved: (newvalue) {
                          quickModelNo = newvalue;
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextFormField(
                        initialValue: quickMainIngredient,
                        validator: (value) {
                          return null;
                        },
                        onSaved: (newvalue) {
                          quickMainIngredient = newvalue;
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextFormField(
                        initialValue: quickPackagingMaterial,
                        validator: (value) {
                          return null;
                        },
                        onSaved: (newvalue) {
                          quickPackagingMaterial = newvalue;
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextFormField(
                        initialValue: quickType,
                        validator: (value) {
                          return null;
                        },
                        onSaved: (newvalue) {
                          quickType = newvalue;
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextFormField(
                        initialValue: quickCertification,
                        validator: (value) {
                          return null;
                        },
                        onSaved: (newvalue) {
                          quickCertification = newvalue;
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextFormField(
                        initialValue: quickShelfLife,
                        validator: (value) {
                          return null;
                        },
                        onSaved: (newvalue) {
                          quickShelfLife = newvalue;
                        },
                      ),
                    ),
                    SizedBox(
                      height: 30,
                    ),
                    Center(
                      child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              minimumSize: Size(290, 50),
                              backgroundColor: darkSlateBlueColor),
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              _formKey.currentState!.save();
                              product.updateProductData(
                                uuid: productId,
                                productCategory: productCategory,
                                productImage: _pickedImage.toString(),
                                productSpecification: productSpecification,
                                productContainerLoadage:
                                    productContainerLoadage,
                                productWieght: productWieght,
                                productMinOrder: productMinOrder,
                                productCapacity: productCapacity,
                                productOriginalPrice: productOriginalPrice,
                                productDiscountPrice: productDiscountPrice,
                                productShelfLife: productShelfLife,
                                productCoverage: productCoverage,
                                quickModelNo: quickModelNo,
                                quickMainIngredient: quickMainIngredient,
                                quickPackagingMaterial: quickPackagingMaterial,
                                quickType: quickType,
                                quickCertification: quickCertification,
                                quickShelfLife: quickShelfLife,
                              );
                              print("${productId}");
                              print("${productCategory}");
                              print("${productImage}");
                              print("${productSpecification}");
                              print("${productContainerLoadage}");
                              print("${productWieght}");
                              print("${productCapacity}");
                              Navigator.pop(context);
                            }
                          },
                          child: const Text("Kaydet")),
                    )
                  ],
                ),
              ),
            ),
          );
        });
  }
}
