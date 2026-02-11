part of 'product_service.dart';

@JsonSerializable()
class AddProductReq {
  final List<String> imageUrl;
  final List<String> swapId;
  final String name;
  final int price;
  final String description;
  final CategoryDetailReq category;
  final String exchangeId;
  final double latitude;
  final double longitude;
  final String? country;
  const AddProductReq({
    required this.imageUrl,
    required this.swapId,
    required this.name,
    required this.price,
    required this.description,
    required this.category,
    required this.exchangeId,
    required this.latitude,
    required this.longitude,
    required this.country,
  });

  factory AddProductReq.fromJson(Map<String, dynamic> json) => _$AddProductReqFromJson(json);

  Map<String, dynamic> toJson() => _$AddProductReqToJson(this);
}

@JsonSerializable()
class CategoryDetailReq {
  final String mainCategory;
  final String subCategory;
  final String productType;

  const CategoryDetailReq({
    required this.mainCategory,
    required this.subCategory,
    required this.productType,
  });

  factory CategoryDetailReq.fromJson(Map<String, dynamic> json) => _$CategoryDetailReqFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryDetailReqToJson(this);
}
