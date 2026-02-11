import 'package:data/data.dart';
import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';
import 'package:injectable/injectable.dart';
import 'package:mime/mime.dart' as mime;
import 'package:network/network.dart';

@lazySingleton
class ProductRepository extends BaseRepository {
  final ProductService _service = ProductService();

  ProductRepository({required Dio dio,required CacheService cacheService}) : super(dio: dio,cacheService: cacheService);

  // ProductRepository({
  //   required super.dio,
  //   required super.cacheService,
  // });

  Stream<DataEvent<dynamic>> addProduct({
    required List<String> imagePath,
    required List<String> swapId,
    required String name,
    required int price,
    required String description,
    required String mainCategory,
    required String subCategory,
    required String type,
    required String exchangeId,
    required double latitude,
    required double longitude,
    required String country,
  }) async* {
    List<String> listImages = [];
    final listFiles = await Future.wait(imagePath.map((e) {
      var mimeType = mime.lookupMimeType(e);
      return MultipartFile.fromFile(
        e,
        filename: e.split("/").last,
        contentType: mimeType == null ? null : MediaType.parse(mimeType),
      );
    }));
    await for (var event in processApi(_service.imageUpload(listFiles))) {
      if (event is SuccessEvent<List<String>>) {
        listImages = event.data;
        break;
      } else if (event is FailureEvent<List<String>>) {
        yield event;
        return;
      } else {
        yield event;
      }
    }
    final data = AddProductReq(
      imageUrl: listImages,
      swapId: swapId,
      name: name,
      price: price,
      description: description,
      category: CategoryDetailReq(
          mainCategory: mainCategory, subCategory: subCategory, productType: type),
      exchangeId: exchangeId,
      latitude: latitude,
      longitude: longitude,
      country: country,
    );
    yield* processApi(_service.addProduct(data));
  }

  Stream<DataEvent<dynamic>> sendInterestList({required List<String> interestList}) async* {
    yield* processApi(_service.sendInterestList(interestList));
  }

  Stream<DataEvent<dynamic>> updateInterestList({required List<String> interestList}) async* {
    yield* processApi(_service.updateInterestList(interestList));
  }
}
