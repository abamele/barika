
import 'package:enum_to_string/enum_to_string.dart';

import 'model.dart';


enum ProductType {
  Beverage,
  Foods,
  Home_and_Appliances,
  Health_and_Personal_Care,
}

class Product extends Model {
  static const String IMAGES_KEY = "images";
  static const String QUICK_MODEL_KEY = "quick_model_no";
  static const String QUICK_MAIN_INGREDIENT_KEY = "quick_main_ingredient";
  static const String QUICK_PACKAGING_MATERIAL_KEY = "quick_packaging_material";
  static const String QUICK_TYPE_KEY = "quick_type";
  static const String QUICK_CERTIFICATION_KEY = "quick_certification";
  static const String QUICK_SHELF_LIFE_KEY = "quick_shelf_life";
  static const String DISCOUNT_PRICE_KEY = "discount_price";
  static const String ORIGINAL_PRICE_KEY = "original_price";
  static const String PRODUCT_MIN_ORDER_KEY = "product_min_oder";
  static const String PRODUCT_CAPACITY_KEY = "product_capacity";
  static const String RATING_KEY = "rating";
  static const String PRODUCT_SPECIFICATION_KEY = "product_specification";
  static const String PRODUCT_WEIGHT_KEY = "product_weight";
  static const String PRODUCT_SHELF_LIFE_KEY = "product_shelf_life";
  static const String PRODUCT_CONTAINER_LOADAGE_KEY = "product_container_loadage";
  static const String PRODUCT_COVERAGE_KEY = "product_coverage";
  static const String OWNER_KEY = "owner";
  static const String PRODUCT_TYPE_KEY = "product_type";
  static const String SEARCH_TAGS_KEY = "search_tags";

  List<String>? productImage;
  String? quickModelNo;
  String? quickMainIngredient;
  String? quickPackagingMaterial;
  String? quickType;
  String? quickCertification;
  String? quickShelfLife;
  num? discountPrice;
  num? originalPrice;
  num? OrderQuantity;
  num? productCapacity;
  String? productSpecification;
  String? productWieght;
  String? productShelfLife;
  String? productContainerLoadage;
  String? productCoverage;
  num? rating;
  bool? favourite;
  String? owner;
  ProductType? productType;
  List<String>? searchTags;

  Product(
      String id, {
        this.quickModelNo,
        this.quickMainIngredient,
        this.quickPackagingMaterial,
        this.quickType,
        this.quickCertification,
        this.quickShelfLife,
        this.discountPrice,
        this.favourite,
        this.productSpecification,
        this.productWieght,
        this.productShelfLife,
        this.productContainerLoadage,
        this.productCoverage,
        this.productCapacity,
        this.OrderQuantity,
        this.productImage,
        this.originalPrice,
        this.owner,
        this.productType,
        this.rating = 0.0,
        this.searchTags,
      }) : super(id);

  //fromMap
  factory Product.fromMap(Map<String, dynamic> map, {required String id}) {
    if (map[SEARCH_TAGS_KEY] == null) {
      map[SEARCH_TAGS_KEY] = [];
    }
    return Product(
      id,
      productImage: map[IMAGES_KEY].cast<String>(),
      productSpecification: map[PRODUCT_SPECIFICATION_KEY],
      discountPrice: map[DISCOUNT_PRICE_KEY],
      searchTags: map[SEARCH_TAGS_KEY].cast<String>(),
      productType:
      EnumToString.fromString(ProductType.values, map[PRODUCT_TYPE_KEY]),
      originalPrice: map[ORIGINAL_PRICE_KEY],
      OrderQuantity: map[ORIGINAL_PRICE_KEY],
      productCapacity: map[PRODUCT_CAPACITY_KEY],
      quickModelNo: map[QUICK_MODEL_KEY],
      owner: map[OWNER_KEY],
      quickMainIngredient: map[QUICK_MAIN_INGREDIENT_KEY],
      quickPackagingMaterial: map[QUICK_PACKAGING_MATERIAL_KEY],
      quickType: map[QUICK_TYPE_KEY],
      quickCertification: map[QUICK_CERTIFICATION_KEY],
      quickShelfLife: map[QUICK_SHELF_LIFE_KEY],
      productWieght: map[PRODUCT_WEIGHT_KEY],
      productContainerLoadage: map[Product.PRODUCT_CONTAINER_LOADAGE_KEY],
      productShelfLife: map[PRODUCT_SHELF_LIFE_KEY],
      productCoverage: map[Product.PRODUCT_COVERAGE_KEY],
      rating: map[RATING_KEY],
    );
  }

  @override
  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      IMAGES_KEY: productImage,
      PRODUCT_SPECIFICATION_KEY:productSpecification,
      PRODUCT_TYPE_KEY: EnumToString.convertToString(productType),
      DISCOUNT_PRICE_KEY: discountPrice,
      ORIGINAL_PRICE_KEY: originalPrice,
      RATING_KEY: rating,
      PRODUCT_MIN_ORDER_KEY: OrderQuantity,
      PRODUCT_CAPACITY_KEY: productCapacity,
      QUICK_MODEL_KEY: quickModelNo,
      QUICK_MAIN_INGREDIENT_KEY: quickMainIngredient,
      QUICK_PACKAGING_MATERIAL_KEY: quickPackagingMaterial,
      QUICK_TYPE_KEY: quickType,
      QUICK_CERTIFICATION_KEY: quickCertification,
      QUICK_SHELF_LIFE_KEY: quickShelfLife,
      PRODUCT_WEIGHT_KEY: productWieght,
      Product.PRODUCT_CONTAINER_LOADAGE_KEY: productContainerLoadage,
      PRODUCT_SHELF_LIFE_KEY: productShelfLife,
      Product.PRODUCT_COVERAGE_KEY: productCoverage,
      OWNER_KEY: owner,
      SEARCH_TAGS_KEY: searchTags,
    };
    return map;
  }

  @override
  Map<String, dynamic> toUpdateMap() {
    final map = <String, dynamic>{};
    if (productImage != null) map[IMAGES_KEY] = productImage;
    if (discountPrice != null) map[DISCOUNT_PRICE_KEY] = discountPrice;
    if (originalPrice != null) map[ORIGINAL_PRICE_KEY] = originalPrice;
    if (rating != null) map[RATING_KEY] = rating;
    if (productSpecification != null) map[PRODUCT_SPECIFICATION_KEY] = productSpecification;
    if (OrderQuantity != null) map[PRODUCT_MIN_ORDER_KEY] = OrderQuantity;
    if (productCapacity != null) map[PRODUCT_CAPACITY_KEY] = productCapacity;
    if (quickModelNo != null) map[QUICK_MODEL_KEY] = quickModelNo;
    if (quickMainIngredient != null) map[QUICK_MAIN_INGREDIENT_KEY] = quickMainIngredient;
    if (quickPackagingMaterial != null) map[QUICK_PACKAGING_MATERIAL_KEY] = quickPackagingMaterial;
    if (quickType != null) map[QUICK_TYPE_KEY] = quickType;
    if (quickCertification != null) map[QUICK_CERTIFICATION_KEY] = quickCertification;
    if (quickShelfLife != null) map[QUICK_SHELF_LIFE_KEY] = quickShelfLife;
    if (productType != null)
      map[PRODUCT_TYPE_KEY] = EnumToString.convertToString(productType);
    if (owner != null) map[OWNER_KEY] = owner;
    if (searchTags != null) map[SEARCH_TAGS_KEY] = searchTags;

    return map;
  }
}