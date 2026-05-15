class CartModel {
  final String? productId;
  final String? productImage;
  final String? productDescription;
  final num productOriginalPrice;
  final num productDiscountPrice;
  late final int productMinOrder;

  CartModel({
    this.productId,
    this.productImage,
    this.productDescription,
    required this.productOriginalPrice,
    required this.productDiscountPrice,
    required this.productMinOrder,
  });
}
