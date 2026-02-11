// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_service.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddProductReq _$AddProductReqFromJson(Map<String, dynamic> json) =>
    AddProductReq(
      imageUrl:
          (json['image_url'] as List<dynamic>).map((e) => e as String).toList(),
      swapId:
          (json['swap_id'] as List<dynamic>).map((e) => e as String).toList(),
      name: json['name'] as String,
      price: (json['price'] as num).toInt(),
      description: json['description'] as String,
      category:
          CategoryDetailReq.fromJson(json['category'] as Map<String, dynamic>),
      exchangeId: json['exchange_id'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      country: json['country'] as String?,
    );

Map<String, dynamic> _$AddProductReqToJson(AddProductReq instance) =>
    <String, dynamic>{
      'image_url': instance.imageUrl,
      'swap_id': instance.swapId,
      'name': instance.name,
      'price': instance.price,
      'description': instance.description,
      'category': instance.category.toJson(),
      'exchange_id': instance.exchangeId,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'country': instance.country,
    };

CategoryDetailReq _$CategoryDetailReqFromJson(Map<String, dynamic> json) =>
    CategoryDetailReq(
      mainCategory: json['main_category'] as String,
      subCategory: json['sub_category'] as String,
      productType: json['product_type'] as String,
    );

Map<String, dynamic> _$CategoryDetailReqToJson(CategoryDetailReq instance) =>
    <String, dynamic>{
      'main_category': instance.mainCategory,
      'sub_category': instance.subCategory,
      'product_type': instance.productType,
    };
