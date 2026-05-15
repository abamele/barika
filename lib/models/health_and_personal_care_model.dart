class HealthAndPersonalCareModel {
  //Quicks Details
  final String? quickModelNo;
  final String? quickMainIngredient;
  final String? quickPackagingMaterial;
  final String? quickType;
  final String? quickCertification;
  final String? quickShelfLife;
  //product Details
  final String? healthAndPersonalId;
  final String? healthAndPersonalImage;
  final String? healthAndPersonalSpecification;
  final int? healthAndPersonalPrice;
  final String? healthAndPersonalWieght;
  final String? healthAndPersonalShelfLife;
  final String? healthAndPersonalContainerLoadage;
  final String? healthAndPersonalMinOrder;
  final String? healthAndPersonalCoverage;

  HealthAndPersonalCareModel(
      {this.healthAndPersonalId,
      this.healthAndPersonalImage,
      this.healthAndPersonalSpecification,
      this.healthAndPersonalPrice,
      this.healthAndPersonalWieght,
      this.healthAndPersonalShelfLife,
      this.healthAndPersonalContainerLoadage,
      this.healthAndPersonalMinOrder,
      this.healthAndPersonalCoverage,
      this.quickModelNo,
      this.quickMainIngredient,
      this.quickPackagingMaterial,
      this.quickType,
      this.quickCertification,
      this.quickShelfLife});
}
