part of 'splash_screen.dart';

class SplashPageProvider extends BaseProvider {
  double latitude = -26.204444;
  double longitude = 28.045556;
  double appOpenLatitude = 0.00;
  double appOpenLongitude = 0.00;
  double? lastLatitude;
  double circleRadius = 0.0;
  List<SocialsData> postList = [];
  TextEditingController searchController = TextEditingController();

  final SocialsRepository _socialsRepository =
      Singletons.I<SocialsRepository>();

  SplashPageProvider(super.context) {}

  @override
  void onCreate() {
    if (pref.isLogin) {
      // postList = jsonDataList.map((json) => SocialsData.fromJson(json)).toList();
      // getPostList(lastId: "", showLoading: true);
    }
    super.onCreate();
  }

  Future<void> getPostList(
      {required String lastId, required bool showLoading}) async {
    debugPrint('bhai ---------------->>>>> ');
    Map<String, dynamic> map = {};
    debugPrint('11111111 ---------------->>>>> ');

    map["lat"] = /*pref.filterLocation?.coordinates.last ?? */
        lat ?? '30.7123817';
    map["long"] = /*pref.filterLocation?.coordinates.first ?? */
        long ?? '76.7072858';
    map["lastId"] = lastId;
    await processData<List<SocialsData>>(_socialsRepository.postList(data: map),
        onSuccess: (response) {
      debugPrint('2222222222 ---------------->>>>> ');

      //Log.debug("GetPostResponseList: ${response.length}");
      postList.clear();
      response = List<SocialsData>.from(response
          .where((element) =>
              (element.userName ?? "")
                  .toLowerCase()
                  .contains(searchController.text.trim()) ||
              (element.title ?? "")
                  .toLowerCase()
                  .contains(searchController.text.trim()) ||
              (element.physicalAddress ?? "")
                  .toLowerCase()
                  .contains(searchController.text.trim()) ||
              (element.businessName ?? "")
                  .toLowerCase()
                  .contains(searchController.text.trim()) ||
              (element.repost?.title ?? "")
                  .toLowerCase()
                  .contains(searchController.text.trim()) ||
              (element.repost?.fullName ?? "")
                  .toLowerCase()
                  .contains(searchController.text.trim()))
          .toList());
      //Log.debug("GetPostResponseFilterList: ${response.length}");
      if (response.isNotEmpty) {
        debugPrint('33333333333 ---------------->>>>> ');

        postList = List<SocialsData>.from(response);
        postData = postList;
        savePostData().then((value) => showLoading = false);
      } else {
        debugPrint('444444444 ---------------->>>>> ');
      }
      notifyListeners();
    }, showLoading: showLoading);
  }



  Future<bool> savePostData() async {
    debugPrint('savedatastart----------------------->>>>> ');

    String jsonString = jsonEncode(postData);
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('key', jsonString);
    return true;
  }
}
