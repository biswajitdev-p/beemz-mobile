import 'package:dio/dio.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:network/network.dart';

part 'product_service.g.dart';

part 'request_model.dart';

class ProductService {
  ApiRequest<dynamic> addProduct(AddProductReq addProductReq) {
    return ApiRequest<dynamic>(RequestType.post, "product")
        ..data = (addProductReq.toJson())
        ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> sendInterestList(List<String> interestList) {
    return ApiRequest<dynamic>(RequestType.post, "interest")..data = ({"interest": interestList});
  }

  ApiRequest<List<String>> imageUpload(List<MultipartFile> file) {
    return ApiRequest<List<String>>(RequestType.post, 'uploadImage')
        ..data = (FormData.fromMap({'image': file}))
        ..responseParser = (value) => (value["image"] as List).cast<String>();
  }

  ApiRequest<dynamic> updateInterestList(List<String> interestList) {
    return ApiRequest<dynamic>(RequestType.patch, "updateInterest")..data = ({"interest": interestList});
  }
}
