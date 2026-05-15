class ProductModel {
  final String? productCategory;
  //Quicks Details
  final String? quickModelNo;
  final String? quickMainIngredient;
  final String? quickPackagingMaterial;
  final String? quickType;
  final String? quickCertification;
  final String? quickShelfLife;
  //product Details
  final String? productId;
  final String? productImage;
  final String? productDescription;
  final num productOriginalPrice;
  final num productDiscountPrice;
  final int? productCapacity;
  final String? addresse;
  final String? productWieght;
  final String? productShelfLife;
  final String? productContainerLoadage;
  late final int orderQuantity;
  final String? productCoverage;
  final List? favourites;

  //Seller detail
  final String? sellerId;
  final String? sellerName;
  final String? sellerEmail;
  final String? sellerPhoneNumber;
  final String? dateAdded;
  final String? timeAdded;
  final num? total;
  final num totalUnit;
  final String? status;
  final int? orderNumber;
  bool isChecked;

  ProductModel(
      {this.productId,
      this.productCategory,
      this.productImage,
      this.productDescription,
      required this.productOriginalPrice,
      required this.productDiscountPrice,
       this.productCapacity,
      this.addresse,
      this.productWieght,
      this.productShelfLife,
      this.productContainerLoadage,
      required this.orderQuantity,
      this.productCoverage,
      this.quickModelNo,
      this.quickMainIngredient,
      this.quickPackagingMaterial,
      this.quickType,
      this.quickCertification,
      this.quickShelfLife,
      this.favourites,
      this.sellerId,
      this.sellerName,
      this.sellerEmail,
      this.sellerPhoneNumber,
      this.orderNumber,
      this.total,
      required this.totalUnit,
      this.dateAdded,
      this.timeAdded,
      this.status,
      required this.isChecked});

  /*factory ProductModel.fromSnapshot(DocumentSnapshot snap) {
    var snapshot = snap.data() as Map<String, dynamic>;

    return ProductModel(
      productId: snapshot["id"],
      productCertification: snapshot['email'],
      productWieght: snapshot['name'],
      productShelfLife: snapshot['password'],
      productContainerLoadage: snapshot['password'],
      productMinOrder: snapshot['password'],
      productCoverage: snapshot['password'],
    );
  }*/

  /*Map<String, dynamic> toJson() => {
        "productId": productId,
        "productImage": productImage,
        "productSpecification": productSpecification,
        "productOriginalPrice": productOriginalPrice,
        "productDiscountPrice": productDiscountPrice,
        "OrderQuantity": orderQuantity,
        "productCapacity": productCapacity,
      };*/

  num get totalPrice => productDiscountPrice * orderQuantity;
}
