import 'dart:io';

import 'package:barika/privates/models/product.dart';
import 'package:barika/privates/providers/product_provider.dart';
import 'package:barika/privates/providers/product_details.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../../constants/colors.dart';
import '../buttons/default_button.dart';
import '../edit-product/edit_product.dart';


class AddProduct extends StatefulWidget {
  const AddProduct({Key? key}) : super(key: key);

  @override
  State<AddProduct> createState() => _AddProductState();
}

class _AddProductState extends State<AddProduct> {
  final _basicDetailsFormKey = GlobalKey<FormState>();
  final _describeProductFormKey = GlobalKey<FormState>();
  final _uploadImagesFormKey = GlobalKey<FormState>();
  File? _pickedImage;

  Product product = Product("");

  final List<String> productCategory = [
    "Choose Product Type",
    "Beverages",
    "Foods",
    "Home and Appliances",
    "Health and Personal Care"
  ];
  String dropdownValue = "Choose Product Type";
  final TextEditingController modelNodController = TextEditingController();
  final TextEditingController mainIngredientController =
      TextEditingController();
  final TextEditingController packageMaterialController =
      TextEditingController();
  final TextEditingController typeController = TextEditingController();
  final TextEditingController certificationController = TextEditingController();
  final TextEditingController shelfLifeController = TextEditingController();
  final TextEditingController originalPriceController = TextEditingController();
  final TextEditingController discountPriceController = TextEditingController();
  final TextEditingController productWeight = TextEditingController();
  final TextEditingController productContainerLoadage = TextEditingController();
  final TextEditingController minOrderController = TextEditingController();
  final TextEditingController productCapacityController =
      TextEditingController();
  final TextEditingController productSpecifController = TextEditingController();
  final TextEditingController coverageController = TextEditingController();

  // this method to upload the images from device to firebase
  Future<void> _pickImage() async {
    final imgSource = await showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: Text("Choose image source"),
          content: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // button for pick image from camera
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context, ImageSource.camera);
                      },
                      child: Text('Camera')),
                ),
                // button for pick image from gallery
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context, ImageSource.gallery);
                      },
                      child: Text('Gallery')),
                )
              ]),
        ));

    if (!kIsWeb) {
      final ImagePicker _picker = ImagePicker();
      XFile? image = await _picker.pickImage(source: imgSource);
      if (image != null) {
        var selected = File(image.path);
        print("................${selected}");
        setState(() {
          _pickedImage = selected;
        });
      } else {
        print('No image has been picked');
      }
    }
    /*else if (kIsWeb) {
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
    }*/
  }

  void _clearForm() {
    setState(() {
      _pickedImage = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: darkRedColor,
        elevation: 0.0,
        centerTitle: true,
        title: Text('Add Product'),
      ),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: SizedBox(
            width: double.infinity,
            child: Form(
              key: _basicDetailsFormKey,
              child: Column(
                children: [
                  SizedBox(height: 10),
                  Text(
                    "Fill Product Details",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      height: 1.5,
                    ),
                  ),
                  SizedBox(height: 30),
                  // basic details form
                  ExpansionTile(
                    maintainState: true,
                    title: Text(
                      "Basic Details",
                      style: TextStyle(color: Color(0XFF8B8B8B), fontSize: 18),
                    ),
                    leading: Icon(
                      Icons.shop,
                      color: darkRedColor,
                    ),
                    childrenPadding: EdgeInsets.symmetric(vertical: 20),
                    children: [
                      SizedBox(height: 20),
                      // model
                      TextFormField(
                        controller: modelNodController,
                        keyboardType: TextInputType.name,
                        decoration: InputDecoration(
                          hintText: "e.g., a",
                          labelText: "Model No",
                          floatingLabelBehavior: FloatingLabelBehavior.always,
                        ),
                        validator: (_) {
                          if (modelNodController.text.isEmpty) {
                            return "This field is required";
                          }
                          return null;
                        },
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                      ),
                      SizedBox(height: 20),
                      // Main Ingredient
                      TextFormField(
                        controller: mainIngredientController,
                        keyboardType: TextInputType.name,
                        decoration: InputDecoration(
                          hintText: "e.g., Sugar-free",
                          labelText: "Main Ingredient",
                          floatingLabelBehavior: FloatingLabelBehavior.always,
                        ),
                        validator: (_) {
                          if (mainIngredientController.text.isEmpty) {
                            return "This field is required";
                          }
                          return null;
                        },
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                      ),
                      SizedBox(height: 20),
                      //Packagin Material
                      TextFormField(
                        controller: packageMaterialController,
                        keyboardType: TextInputType.name,
                        decoration: InputDecoration(
                          hintText: "e.g., Plastic Packaging",
                          labelText: "Packaging Material",
                          floatingLabelBehavior: FloatingLabelBehavior.always,
                        ),
                        validator: (_) {
                          if (packageMaterialController.text.isEmpty) {
                            return "This field is required";
                          }
                          return null;
                        },
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                      ),
                      SizedBox(height: 20),
                      // Type
                      TextFormField(
                        controller: typeController,
                        keyboardType: TextInputType.name,
                        decoration: InputDecoration(
                          hintText: "e.g., Sparkling Water Drink",
                          labelText: "Type",
                          floatingLabelBehavior: FloatingLabelBehavior.always,
                        ),
                        validator: (_) {
                          if (typeController.text.isEmpty) {
                            return "This field is required";
                          }
                          return null;
                        },
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                      ),
                      SizedBox(height: 20),
                      // Certification
                      TextFormField(
                        controller: certificationController,
                        keyboardType: TextInputType.name,
                        decoration: InputDecoration(
                          hintText: "e.g., ISO, HCCP",
                          labelText: "Certification",
                          floatingLabelBehavior: FloatingLabelBehavior.always,
                        ),
                        validator: (_) {
                          if (certificationController.text.isEmpty) {
                            return "This field is required";
                          }
                          return null;
                        },
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                      ),
                      SizedBox(height: 20),
                      // Shelf Life
                      TextFormField(
                        controller: shelfLifeController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          hintText: "e.g., 12 Months",
                          labelText: "Shelf Life",
                          floatingLabelBehavior: FloatingLabelBehavior.always,
                        ),
                        validator: (_) {
                          if (shelfLifeController.text.isEmpty) {
                            return "This field is required";
                          }
                          return null;
                        },
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                      ),
                      SizedBox(height: 20),
                      // original price
                      TextFormField(
                        controller: originalPriceController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          hintText: "e.g., 5999.0",
                          labelText: "Original Price",
                          floatingLabelBehavior: FloatingLabelBehavior.always,
                        ),
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'Please enter a price';
                          }
                          if (value.contains(',')) {
                            return 'Please use dot instead of comma';
                          }
                          return null;
                        },
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                      ),
                      SizedBox(height: 20),
                      // discount price
                      TextFormField(
                        controller: discountPriceController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          hintText: "e.g., 2499.0",
                          labelText: "Discount Price",
                          floatingLabelBehavior: FloatingLabelBehavior.always,
                        ),
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'Please enter a price';
                          }
                          if (value.contains(',')) {
                            return 'Please use dot instead of comma';
                          }
                          return null;
                        },
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                      ),
                      SizedBox(height: 20),
                      // min order
                      TextFormField(
                        controller: productWeight,
                        keyboardType: TextInputType.name,
                        decoration: InputDecoration(
                          hintText: "e.g., 24 KG",
                          labelText: "Weight",
                          floatingLabelBehavior: FloatingLabelBehavior.always,
                        ),
                        validator: (_) {
                          if (productWeight.text.isEmpty) {
                            return "This field is required";
                          }
                          return null;
                        },
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                      ),
                      SizedBox(height: 20),
                      TextFormField(
                        controller: productContainerLoadage,
                        keyboardType: TextInputType.name,
                        decoration: InputDecoration(
                          hintText: "e.g., 240",
                          labelText: "Container Loadage",
                          floatingLabelBehavior: FloatingLabelBehavior.always,
                        ),
                        validator: (_) {
                          if (productContainerLoadage.text.isEmpty) {
                            return "This field is required";
                          }
                          return null;
                        },
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                      ),
                      SizedBox(height: 20),
                      TextFormField(
                        controller: minOrderController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          hintText: "e.g., 2000",
                          labelText: "Minimum Order",
                          floatingLabelBehavior: FloatingLabelBehavior.always,
                        ),
                        validator: (_) {
                          if (minOrderController.text.isEmpty) {
                            return "This field is required";
                          }
                          return null;
                        },
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                      ),
                      // production capacity
                      TextFormField(
                        controller: productCapacityController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          hintText: "e.g., 500000 cartons",
                          labelText: "Production Capacity",
                          floatingLabelBehavior: FloatingLabelBehavior.always,
                        ),
                        validator: (_) {
                          if (productCapacityController.text.isEmpty) {
                            return "This field is required";
                          }
                          return null;
                        },
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                      ),
                      SizedBox(height: 20),
                    ],
                  ),
                  SizedBox(height: 10),
                  // description form
                  Form(
                    key: _describeProductFormKey,
                    child: ExpansionTile(
                      maintainState: true,
                      title: Text(
                        "Describe Product",
                        style: TextStyle(
                          color: Color(0XFF8B8B8B),
                          fontSize: 18,
                        ),
                      ),
                      leading: Icon(
                        Icons.description,
                        color: darkRedColor,
                      ),
                      childrenPadding: EdgeInsets.symmetric(vertical: 20),
                      children: [
                        // highlights field
                        TextFormField(
                          controller: productSpecifController,
                          keyboardType: TextInputType.multiline,
                          decoration: InputDecoration(
                            hintText: "e.g., OEM 350ml Fruit Flavor...",
                            labelText: "Product Specification",
                            floatingLabelBehavior: FloatingLabelBehavior.always,
                          ),
                          validator: (_) {
                            if (productSpecifController.text.isEmpty) {
                              return "This field is required";
                            }
                            if (productSpecifController.text.length < 8) {
                              return "at least one sentence required";
                            }
                            return null;
                          },
                          maxLines: null,
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                        ),
                        SizedBox(height: 20),
                        // description field
                        TextFormField(
                          controller: coverageController,
                          keyboardType: TextInputType.multiline,
                          decoration: InputDecoration(
                            hintText:
                                "e.g., Energy Drink/beverage, Carbonated Drink/beverage, Aloe Vera Drink/beverage...",
                            labelText: "Coverage",
                            floatingLabelBehavior: FloatingLabelBehavior.always,
                          ),
                          validator: (_) {
                            if (coverageController.text.isEmpty) {
                              return "This field is required";
                            }
                            if (coverageController.text.length < 8) {
                              return "at least one sentence required";
                            }
                            return null;
                          },
                          maxLines: null,
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                        ),
                      ],
                    ),
                  ),
                  // upload images form
                  SizedBox(height: 10),
                  Form(
                    key: _uploadImagesFormKey,
                    child: ExpansionTile(
                      maintainState: true,
                      title: Text(
                        "Upload Images",
                        style: TextStyle(
                          color: Color(0XFF8B8B8B),
                          fontSize: 18,
                        ),
                      ),
                      leading: Icon(
                        Icons.image,
                        color: darkRedColor,
                      ),
                      childrenPadding: EdgeInsets.symmetric(vertical: 20),
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: IconButton(
                            icon: Icon(
                              Icons.add_a_photo,
                              color: darkRedColor,
                            ),
                            color: Color(0xFF757575),
                            onPressed: () {
                              // add images function
                              //addImages();
                              _pickImage();
                            },
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                                height: 150,
                                width: 250,
                                child: Padding(
                                  padding: const EdgeInsets.all(5.0),
                                  child: _pickedImage == null
                                      ? Icon(Icons.image)
                                      : Image.file(_pickedImage!,
                                          fit: BoxFit.fill),
                                ))
                          ],
                        )
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  // product type drop down
                  Container(
                    width: MediaQuery.of(context).size.width*0.65,
                      padding: EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Color(0xFF757575),
                          width: 1,
                        ),
                        borderRadius: BorderRadius.all(
                          Radius.circular(28),
                        ),
                      ),
                      child: DropdownButtonFormField<String>(
                        value: dropdownValue,
                        items: productCategory
                            .map(
                                (e) => DropdownMenuItem(value: e, child: Text(e)))
                            .toList(),
                        elevation: 0,

                        hint: Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: kPrimaryColor.withOpacity(0.3),
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(color: kPrimaryColor),
                          ),
                          child: Text('Choose Product Type'),
                        ),
                        style: TextStyle(
                          color: Color(0xFF757575),
                          fontSize: 16,
                        ),
                        onChanged: (value) {
                          if (value == "Choose Product Type" && value!.isEmpty) {
                            return;
                          }
                          setState(() {
                            dropdownValue = value!;
                          });
                          print("${dropdownValue}");

                        },
                        validator: (value) {
                          if (value == 'Choose Product Type') {
                            return 'Please select an option';
                          }
                          return null; // No validation error
                        },
                      )),
                  // product search tags

                  /* SizedBox(height: 20),
                  ExpansionTile(
                    maintainState: true,
                    title: Text(
                      "Search Tags",
                      style: TextStyle(
                        color: Color(0XFF8B8B8B),
                        fontSize: 18,
                      ),
                    ),
                    leading: Icon(
                      Icons.check_circle_sharp,
                      color: Color(0xFF800f2f),
                    ),
                    childrenPadding: EdgeInsets.symmetric(vertical: 20),
                    children: [
                      Text("Your product will be searched for this Tags"),
                      SizedBox(height: 15),
                      Consumer<ProductDetail>(
                          builder: (context, productDetail, child) {
                            return Tags(
                              key: _tagStateKey,
                              horizontalScroll: true,
                              heightHorizontalScroll: 80,
                              textField: TagsTextField(
                                lowerCase: true,
                                constraintSuggestion: true,
                                keyboardType: TextInputType.name,
                                width: 120,
                                onSubmitted: (String str) {
                                  productDetail.addSearchTags(str.toLowerCase());
                                },
                                hintText: "Add Search Tags",
                              ),
                              itemCount: productDetail.searchTags.length,
                              itemBuilder: (index) {
                                return ItemTags(
                                  index: index,
                                  active: true,
                                  activeColor: kPrimaryColor,
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 8,
                                  ),
                                  title: productDetail.searchTags[index],
                                  alignment: MainAxisAlignment.spaceBetween,
                                  removeButton: ItemTagsRemoveButton(
                                      backgroundColor: Colors.white,
                                      color: Color(0xFF757575),
                                      onRemoved: () {
                                        productDetail.removeSearchTags(index: index);
                                        return true;
                                      }),
                                );
                              },
                            );
                          })
                    ],
                  ),*/
                  // default button
                  Padding(
                    padding: const EdgeInsets.all(25.0),
                    child: DefaultButton(
                      text: "Save Product",
                      press: () {
                        // save product method
                        saveProduct();
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  bool validateBasicDetailsForm() {
    if (_basicDetailsFormKey.currentState!.validate()) {
      _basicDetailsFormKey.currentState!.save();
      product.quickModelNo = modelNodController.text;
      product.quickMainIngredient = mainIngredientController.text;
      product.quickPackagingMaterial = packageMaterialController.text;
      product.quickType = typeController.text;
      product.quickCertification = certificationController.text;
      product.quickShelfLife = shelfLifeController.text;
      product.originalPrice = double.parse(originalPriceController.text);
      product.discountPrice = double.parse(discountPriceController.text);
      product.OrderQuantity = int.parse(minOrderController.text);
      product.productCapacity = double.parse(productCapacityController.text);
      return true;
    }
    return false;
  }

  bool validateDescribeProductForm() {
    if (_describeProductFormKey.currentState!.validate()) {
      _describeProductFormKey.currentState!.save();
      product.productSpecification = productSpecifController.text;
      product.productCoverage = coverageController.text;
      return true;
    }
    return false;
  }

  // save product method
  Future<void> saveProduct() async {
    /*if (validateBasicDetailsForm() == false) {
      Fluttertoast.showToast(
          msg: "Errors in Basic Details Form",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.grey,
          textColor: Colors.white);
      return;
    }

    if (validateDescribeProductForm() == false) {
      Fluttertoast.showToast(
          msg: "Errors in Describe Product Form",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.grey,
          textColor: Colors.white);
      return;
    }*/
    final product = Provider.of<AddProductProvider>(context, listen: false);
    if (_basicDetailsFormKey.currentState!.validate()) {
      _basicDetailsFormKey.currentState!.save();
      final productDetail = Provider.of<ProductDetail>(context, listen: false);
      print("${dropdownValue}.............");
      String uniqueFileName = DateTime.now().microsecondsSinceEpoch.toString();
      Reference referenceRoot = FirebaseStorage.instance.ref();
      Reference referenceDirImages = referenceRoot.child("images");

      Reference referenceImageToUpload =
          referenceDirImages.child(uniqueFileName);
      await referenceImageToUpload.putFile(_pickedImage!);
      //success:get the download url
      var uploadImage = await referenceImageToUpload.getDownloadURL();
      product.addProductData(
          productCategory: dropdownValue,
          productImage: uploadImage,
          quickModelNo: modelNodController.text,
          quickMainIngredient: mainIngredientController.text,
          quickPackagingMaterial: packageMaterialController.text,
          quickType: typeController.text,
          quickCertification: certificationController.text,
          quickShelfLife: shelfLifeController.text,
          productOriginalPrice: num.parse(originalPriceController.text),
          productDiscountPrice: num.parse(discountPriceController.text),
          productMinOrder: num.parse(minOrderController.text),
          productCapacity: num.parse(productCapacityController.text),
          productContainerLoadage: productContainerLoadage.text,
          productWieght: productWeight.text,
          productShelfLife: shelfLifeController.text,
          productSpecification: productSpecifController.text,
          productCoverage: coverageController.text);
      _clearForm();
      modelNodController.clear();
      modelNodController.clear();
      mainIngredientController.clear();
      packageMaterialController.clear();
      packageMaterialController.clear();
      typeController.clear();
      certificationController.clear();
      shelfLifeController.clear();
      originalPriceController.clear();
      discountPriceController.clear();
      minOrderController.clear();
      productCapacityController.clear();
      productWeight.clear();
      shelfLifeController.clear();
      productSpecifController.clear();
      coverageController.clear();
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context) => EditProduct()));
    }
    /*final productDetail = Provider.of<ProductDetail>(context, listen: false);
    if (productDetail.selectedImages.length < 1) {
      Fluttertoast.showToast(
          msg: "Upload atleast One Image of Product",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.grey,
          textColor: Colors.white);
      return;
    }
    print("${productDetail.selectedImages}.............");
    print("${validateBasicDetailsForm()}.............");*/
/*    if (productDetail.productType == null) {
      Fluttertoast.showToast(
          msg: "Please select Product Type",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.grey,
          textColor: Colors.white);
      return;
    }

    if (productDetail.searchTags.length < 3) {
      Fluttertoast.showToast(
          msg: "Add atleast 3 search tags",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.grey,
          textColor: Colors.white);
      return;
    }*/
  }
}
