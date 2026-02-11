import 'package:beemz/di/dependency.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';

class BusinessPermissionProvider extends BaseProvider {
  final AuthRepository _authRepository = Singletons.I<AuthRepository>();

  late SelectionChoice locationSharing = SelectionChoice.None;
  late SelectionChoice locationSharingWithSystem = SelectionChoice.None;
  late SelectionChoice locationSharingWithSpecificContact = SelectionChoice.None;
  late SelectionChoice locationSharingWithPublic = SelectionChoice.None;

  late SelectionChoice pictureVisibility = SelectionChoice.Yes;
  late SelectionChoice statusVisibility = SelectionChoice.Yes;
  late SelectionChoice postVisibility = SelectionChoice.Yes;

  late SelectionChoice acceptMessagesFromPublic = SelectionChoice.Yes;
  late SelectionChoice acceptMessagesFromContactList = SelectionChoice.Yes;
  late SelectionChoice acceptMessagesFromAdvertisements = SelectionChoice.Yes;
  late SelectionChoice editMessage = SelectionChoice.Yes;
  late SelectionChoice deleteMessage = SelectionChoice.Yes;
  late SelectionChoice employerDesignation = SelectionChoice.Yes;

  // CheckBox
  bool isPublicly = true;
  bool isLinkedUser = false;
  bool isWithBeemz = false;
  bool isNotShare = false;

  final BusinessData? businessId;

  BusinessPermissionProvider(super.context, this.businessId) {
    setData();
  }

  void setData() {
    isPublicly = businessId?.permissions?.location.withPublic ?? true;
    isLinkedUser = businessId?.permissions?.location.withLinkedContact ?? false;
    isWithBeemz = businessId?.permissions?.location.whileUsingApp ?? false;
    isNotShare = businessId?.permissions?.location.notShared ?? false;

    pictureVisibility = businessId?.permissions?.visibility.picture ?? true ? SelectionChoice.Yes : SelectionChoice.No;
    statusVisibility = businessId?.permissions?.visibility.status ?? true ? SelectionChoice.Yes : SelectionChoice.No;
    postVisibility = businessId?.permissions?.visibility.post ?? false ? SelectionChoice.Yes : SelectionChoice.No;

    acceptMessagesFromPublic = businessId?.permissions?.acceptMessage.public ?? false ? SelectionChoice.Yes : SelectionChoice.No;
    acceptMessagesFromContactList = businessId?.permissions?.acceptMessage.contact ?? false ? SelectionChoice.Yes : SelectionChoice.No;
    acceptMessagesFromAdvertisements = businessId?.permissions?.acceptMessage.marketing ?? false ? SelectionChoice.Yes : SelectionChoice.No;
    editMessage = businessId?.permissions?.acceptMessage.editMessage ?? true ? SelectionChoice.Yes : SelectionChoice.No;
    deleteMessage = businessId?.permissions?.acceptMessage.deleteMessage ?? true ? SelectionChoice.Yes : SelectionChoice.No;

    notifyListeners();
  }

  void saveSettings() {
    var req = Permissions(
        location: LocationPermissionRequest(notShared: isNotShare, withPublic: isPublicly, withLinkedContact: isLinkedUser, whileUsingApp: isWithBeemz),
        visibility: VisibilityReq(
          picture: pictureVisibility.name == SelectionChoice.Yes.name,
          status: statusVisibility.name == SelectionChoice.Yes.name,
          post: postVisibility.name == SelectionChoice.Yes.name,
          designation: true,
        ),
        acceptMessage: AcceptMessage(
          public: acceptMessagesFromPublic.name == SelectionChoice.Yes.name,
          contact: acceptMessagesFromContactList.name == SelectionChoice.Yes.name,
          marketing: acceptMessagesFromAdvertisements.name == SelectionChoice.Yes.name,
          editMessage: editMessage.name == SelectionChoice.Yes.name,
          deleteMessage: deleteMessage.name == SelectionChoice.Yes.name,
        ));

    //print("req is ${req.toJson()}");
    profileSetting(req);
  }

  void profileSetting(Permissions permissions) {
    processData<dynamic>(
      _authRepository.businessPermissionV2(permissions: permissions, id: businessId?.id.toString() ?? ""),
      onSuccess: (data) {
        getBusinessProfile();
      },
    );
  }

  BusinessData? businessData;

  getBusinessProfile() {
    processData<BusinessData>(_authRepository.getBusinessProfile(id: businessId?.id.toString() ?? ""), onSuccess: (data) {
      businessData = data;
      pref.businessData = data;
      Navigator.of(context).pop(businessData!);
    });
  }

  void onChangeCheckBox(bool value, int type) {
    switch (type) {
      case 1:
        isPublicly = true;
        isLinkedUser = false;
        isWithBeemz = false;
        isNotShare = false;
        break;
      case 2:
        isLinkedUser = true;
        isPublicly = false;
        isWithBeemz = false;
        isNotShare = false;
        break;
      case 3:
        isLinkedUser = false;
        isPublicly = false;
        isWithBeemz = true;
        isNotShare = false;
        break;
      case 4:
        isLinkedUser = false;
        isPublicly = false;
        isWithBeemz = false;
        isNotShare = true;
        break;
    }
    notifyListeners();
  }

  void onChange(String key, SelectionChoice? p1) {
    if (key == "location") {
      locationSharing = p1!;
    } else if (key == "locationWithSystem") {
      locationSharingWithSystem = p1!;
    } else if (key == "locationWithContact") {
      locationSharingWithSpecificContact = p1!;
    } else if (key == "locationWithPublic") {
      locationSharingWithPublic = p1!;
    } else if (key == "pictureVisibility") {
      pictureVisibility = p1!;
    } else if (key == "statusVisibility") {
      statusVisibility = p1!;
    } else if (key == "postVisibility") {
      postVisibility = p1!;
    } else if (key == "messageFromPublic") {
      acceptMessagesFromPublic = p1!;
    } else if (key == "messageFromContact") {
      acceptMessagesFromContactList = p1!;
    } else if (key == "messageFromThirdParty") {
      acceptMessagesFromAdvertisements = p1!;
    } else if (key == "editMessage") {
      editMessage = p1!;
    } else if (key == "deleteMessage") {
      deleteMessage = p1!;
    } else if (key == "employerDesignation") {
      employerDesignation = p1!;
    }
    notifyListeners();
  }
}

enum SelectionChoice { Yes, No, None }
