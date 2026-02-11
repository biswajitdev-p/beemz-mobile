part of 'photos_permission_view.dart';

class PhotosPermissionProvider extends BaseProvider {
  List<PhotoPermissionData> photoPermissionDataList = [];
  PhotoPermissionData? selectedPermissionData;
  PhotosArguments photosArguments;

  PhotosPermissionProvider(super.context, {required this.photosArguments}) {
    photoPermissionDataList = [
      PhotoPermissionData(id: 0, name: "public", isSelect: photosArguments.photosVideoData == null, leadingIcon: AppImages.iconEarth),
      PhotoPermissionData(id: 1, name: "follow list", leadingIcon: AppImages.iconUserRight),
      PhotoPermissionData(id: 2, name: "link list", leadingIcon: AppImages.linkIcon),
      PhotoPermissionData(id: 3, name: "link and follow list", leadingIcon: AppImages.linkIcon),
      PhotoPermissionData(id: -1, name: "none", leadingIcon: AppImages.iconLock),
    ];
    if (photosArguments.isBusiness) {
      photoPermissionDataList.removeWhere((element) => element.id == 2);
      photoPermissionDataList.removeWhere((element) => element.id == 3);
    }
    if (photosArguments.photosVideoData == null) {
      selectedPermissionData = photoPermissionDataList.first;
    } else {
      var index = photoPermissionDataList.indexWhere((element) => element.id == photosArguments.photosVideoData?.permission);
      if (index != -1) {
        photoPermissionDataList[index].isSelect = true;
        selectedPermissionData = photoPermissionDataList[index];
      }
    }
  }

  void selectPermission() {
    Navigator.of(context).pop(selectedPermissionData);
  }

  void selectItem(PhotoPermissionData permissionData) {
    var oldIndex = photoPermissionDataList.indexWhere((element) => element.id == selectedPermissionData?.id);
    var selectedIndex = photoPermissionDataList.indexWhere((element) => element.id == permissionData.id);
    photoPermissionDataList[oldIndex].isSelect = false;
    photoPermissionDataList[selectedIndex].isSelect = true;
    selectedPermissionData = photoPermissionDataList[selectedIndex];
    notifyListeners();
  }
}

class PhotosArguments {
  String filePath;

  // String serverPath;
  VideoResponse? videoData;
  PhotosVideoData? photosVideoData;
  bool isBusiness;

  // int selectedPermissionType;

  PhotosArguments({
    this.filePath = "",
    // this.serverPath = "",
    this.isBusiness = false,
    this.videoData,
    this.photosVideoData,
    // this.selectedPermissionType = -2,
  });
}

class PhotoPermissionData {
  int id;
  String name;
  bool isSelect;
  String leadingIcon;

  PhotoPermissionData({
    required this.id,
    required this.name,
    required this.leadingIcon,
    this.isSelect = false,
  });
}
