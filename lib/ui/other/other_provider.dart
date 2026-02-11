
import 'package:core/core.dart';

class OtherProvider extends BaseProvider{
  int profileType = 0;
  int totalTrustLevel = 10;
  int currentTrustLevel = 08;
  String travelVlogDetails = "Details will be here";
  String businessName = "Business name";
  String businessPosition = "Position will be here";
  String balance = "00";

  List<String> addressList = [
    "148 Illinois Avenue \nPortland, OR 97205",
    "2201 Weekley Street \nSan Antonio, TX 78237"
  ];

  OtherProvider(super.context);

}