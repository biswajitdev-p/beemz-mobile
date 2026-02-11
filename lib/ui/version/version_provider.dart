part of 'version_view.dart';

class VersionProvider extends BaseProvider {
  VersionProvider(BuildContext context) : super(context) {
    version();
  }

  String? versions;

  void version() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    versions = packageInfo.version;
    notifyListeners();
   // print("version--> $versions");
  }
}
