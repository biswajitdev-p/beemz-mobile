import 'package:core/core.dart';

class DevelopmentConfig extends BaseConfig {
  const DevelopmentConfig();

  @override
  //String get baseUrl => 'http://192.168.29.210:7009/';
  String get baseUrl => "https://api.beemxyz.com/";

  String get mediaUrl => "https://beemzbucket.s3.amazonaws.com/";
  
  @override
  String get baseUrlIP => "https://api.beemxyz.com/";

  @override
  String get imageUrl => "${mediaUrl}uploads/images/";

  @override
  String get videoUrl => "${mediaUrl}uploads/videos/";

  @override
  String get userDocUrl => "${mediaUrl}uploads/files/";

  @override
  String get chatAttachmentUrl => "${mediaUrl}uploads/";

  @override
  String get socketUrl => baseUrl; // Live IP

  @override
  bool get isLogEnabled => true;

  @override
  String get decryptionIv => "290606C6A880BEA1";

  @override
  String get decryptionKey => "58F702E6036F411ACB725E9B8D45D5B3";

  @override
  String get encryptionIv => "F83808881B1D12E9";

  @override
  String get encryptionKey => "556E2E517AA6CEB6733D786D783B5469";

  @override
  String get userThumbNail => "${mediaUrl}uploads/video/";

  @override
  String get postImageVideo => "${mediaUrl}uploads/attachments/";

  @override
  String get postVideoThumbnail => "${mediaUrl}uploads/attachments/thumb/";

  @override
  String get imageVideo => "${mediaUrl}uploads/attachments/";

  @override
  String get videoThumbNail => "${mediaUrl}uploads/attachments/thumb/";
}
