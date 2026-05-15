class SellerModel {
  String? sellerId;
  String? sellerName;
  String? sellerEmail;
  String? sellerPhoneNumber;
  String? dateAdded;
  String? timeAdded;
  String? status;
  String? orderNumber;
  List<Map<String, dynamic>>? productSold;

  SellerModel(
      {this.sellerId,
      this.sellerName,
      this.sellerEmail,
      this.sellerPhoneNumber,
      this.dateAdded,
      this.timeAdded,
      this.status,
      this.orderNumber,
      this.productSold});
}
