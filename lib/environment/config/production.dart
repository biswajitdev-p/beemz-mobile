import 'package:core/core.dart';

class ProductionConfig extends BaseConfig {
  const ProductionConfig();

  @override
  //String get baseUrl => "https://df08-2405-201-2046-c009-2127-b7de-172d-165e.ngrok-free.app/";
  String get baseUrl => "https://api.beemxyz.com/"; // "http://54.208.190.35:7009/";

  @override
  String get baseUrlIP => "https://api.beemxyz.com/";
  //String get baseUrlIP =>"https://df08-2405-201-2046-c009-2127-b7de-172d-165e.ngrok-free.app/"; // "http://54.208.190.35:7009/";

  String get mediaUrl => "https://beemzbucket.s3.amazonaws.com/";

  @override
  String get imageUrl => "${mediaUrl}uploads/images/";

  @override
  String get videoUrl => "${mediaUrl}uploads/video/";

  @override
  String get userDocUrl => "${mediaUrl}uploads/files/";

  @override
  String get chatAttachmentUrl => "${mediaUrl}uploads/";

  @override
  String get socketUrl => baseUrl;//"http://54.208.190.35:7009/";

  @override
  bool get isLogEnabled => false;

  @override
  String get decryptionIv => "7A24432646294A40";

  @override
  String get decryptionKey => "25432A462D4A614E645267556B586E32";

  @override
  String get encryptionIv => "2A462D4A614E6452";

  @override
  String get encryptionKey => "472D4B6150645367566B587032733576";

  @override
  String get userThumbNail => "${mediaUrl}uploads/video/";

  @override
  String get postImageVideo => "${mediaUrl}uploads/attachments/";

  @override
  String get postVideoThumbnail => "${mediaUrl}uploads/videos/attachments/";

  @override
  String get imageVideo => "${mediaUrl}uploads/attachments/";

  @override
  String get videoThumbNail => "${mediaUrl}uploads/attachments/thumb/";
}
