part of 'open_share_media_view.dart';

class OpenShareMediaProvider extends BaseProvider {
  List<SharedMediaFile>? shareMediaList = [];
  List<LocalShareMediaData>? localShareMediaList = [];
  PageController pageController = PageController(initialPage: 0, viewportFraction: 1);

  OpenShareMediaProvider(super.context, {required this.shareMediaList}) {
    (shareMediaList ?? []).forEach((element) {
      localShareMediaList?.add(
        LocalShareMediaData(
          localPath: element.path,
          sharedReceivedMediaType: element.type.index,
          thumbnail: element.thumbnail,
        ),
      );
    });
  }

  void openLocalShareView() {
    Navigator.of(context).pushReplacementNamed(SendLocalShareView.routeName, arguments: LocalShareArguments(localShareMediaList: localShareMediaList ?? []));
  }
}
