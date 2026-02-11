part of 'group_details_view.dart';

enum ImagePickerSelection { Profile, Id }

class GroupDetailsProvider extends BaseProvider {
  GroupArgument? argument;

  String? profileImageServerPath;
  String? profileImagePath;
  String? profileImage;
  String address = '';
  Placemark placeAddress = Placemark();
  List<Placemark> placeMarksAddress = [];
  String profileAddress = '';
  String idAddress = '';
  bool isPrivate = false;
  GeoTag? geoTag;

  // Addresses? profileAddresses;
  Addresses? idAddresses;

  TextEditingController groupNameController = TextEditingController();
  TextEditingController groupDescController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController homeAddressController = TextEditingController();

  final ChatRepository _chatRepository = Singletons.I<ChatRepository>();

  final formKey = GlobalKey<FormState>();

  GroupDetailsProvider(super.context, this.argument) {
    if (argument!.name == Groups.Update.name) {
      groupNameController.text = argument?.inboxDetails?.groupData?.name ?? "";
      groupDescController.text =
          argument?.inboxDetails?.groupData?.description ?? "";
      addressController.text =
          argument?.inboxDetails?.groupData?.geoTag?.address ?? "";
      homeAddressController.text =
          argument?.inboxDetails?.groupData?.geoTag?.address ?? "";
      geoTag = argument?.inboxDetails?.groupData?.geoTag;
      isPrivate = argument!.inboxDetails!.groupData!.private;
      profileImage = argument?.inboxDetails?.groupData?.image;
    }
  }
  commonSnackBar(text) {
    Fluttertoast.showToast(
        msg: text,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: context.theme.primaryColorDark,
        textColor: Colors.white,
        fontSize: 16.0);
  }

  Future<void> getImage(ImagePickerSelection imagePickerSelection) async {
    final pickedFile = await ImagePicker().pickImage(context);
    if (pickedFile != null) {
      if (imagePickerSelection.name == ImagePickerSelection.Profile.name) {
        profileImagePath = pickedFile.path;

        if (profileImagePath != null) {
          commonSnackBar("uploading…please wait");

          await processData<dynamic>(
              _chatRepository.uploadMultipleImage(
                  imagePaths: [profileImagePath!]), onSuccess: (response) {
            //  Log.success("UPLOAD_IMAGE: ${response["image"]}");
            profileImage = List<String>.from(response["images"]).first;
            commonSnackBar("upload complete");
          });
        }
        //print("path ${pickedFile.path.split('/').last}");
      }
      notifyListeners();
    }
  }

  void openMap(ImagePickerSelection imagePickerSelection) {
    if (argument!.name == Groups.Create.name) {
      Navigator.of(context)
          .pushNamed(LocationView.routeName,
              arguments: AddressArgument(type: 'newAddress'))
          .then((addresses) async {
        if (addresses != null && addresses is Addresses) {
          //       debugPrint("address is ${addresses.toJson()}");
          if (imagePickerSelection.name == ImagePickerSelection.Profile.name) {
            // profileAddresses = addresses;
          } else if (imagePickerSelection.name ==
              ImagePickerSelection.Id.name) {
            idAddresses = addresses;
          }
          getAddressFromLatLng(addresses.latitude, addresses.longitude,
              addresses, imagePickerSelection);
        }
      });
    } else {
      Navigator.of(context)
          .pushNamed(LocationView.routeName,
              arguments: AddressArgument(
                  longitude: argument
                          ?.inboxDetails?.groupData?.geoTag?.coordinates[0] ??
                      0.0,
                  latitude: argument
                          ?.inboxDetails?.groupData?.geoTag?.coordinates[1] ??
                      0.0,
                  type: "updateAddress"))
          .then((addresses) async {
        if (addresses != null && addresses is Addresses) {
          //   debugPrint("address is ${addresses.toJson()}");
          getAddressFromLatLng(addresses.latitude, addresses.longitude,
              addresses, imagePickerSelection);
        }
      });
    }
  }

  getAddressFromLatLng(double? latitude, double? longitude,
      Addresses? addresses, ImagePickerSelection imagePickerSelection) async {
    try {
      if (latitude == null && longitude == null) return;
      placeMarksAddress = await placemarkFromCoordinates(latitude!, longitude!);
      //  Log.debug("placeMarksAddress --> $placeMarksAddress");
      placeAddress = placeMarksAddress[0];
      //   Log.debug("placeAddress --> $placeAddress");

      address =
          '${placeAddress.street}, ${placeAddress.subLocality}, ${placeAddress.locality}, ${placeAddress.administrativeArea}, ${placeAddress.country}, ${placeAddress.postalCode}';

      geoTag = GeoTag(
          location: LocationData(
            type: "Point",
            coordinates: [longitude, latitude],
          ),
          address: address,
          name:
              "${placeAddress.locality}, ${placeAddress.administrativeArea}, ${placeAddress.country}");

      if (imagePickerSelection.name == ImagePickerSelection.Profile.name) {
        addressController.text = address;
      } else if (imagePickerSelection.name == ImagePickerSelection.Id.name) {
        homeAddressController.text = address;
      }

      // Log.debug("address ::: $address");
      notifyListeners();
    } catch (e) {
      //  Log.debug('E : $e');
    }
  }

  void onNext(BuildContext context) async {
    if (argument!.name == Groups.Create.name) {
      if (geoTag == null) {
        commonSnackBar(S.of(context).pleaseSelectLocationFromMap);

        return;
      }

      geoTag = GeoTag(
          location: LocationData(
            type: "Point",
            coordinates: geoTag?.coordinates ?? [],
          ),
          address: addressController.text.trim(),
          name: geoTag?.name);

      return await processData<dynamic>(
          _chatRepository.createGroup(map: {
            'title': groupNameController.text.trim(),
            'description': groupDescController.text.trim(),
            'address': addressController.text.trim(),
            'geoTag': geoTag,
            'isPrivate': isPrivate,
            'members': argument!.memberList.join(','),
            'image': profileImage ?? ""
          }), onSuccess: (response) {
        socket.emitWithAck(
          'createGroupConversation',
          data: {
            'userId': pref.userData?.id ?? "",
            'groupId': response['groupId']
          },
          handler: (data) async {
            data["senderId"] = pref.userData?.id;
            data["groupData"] = Group.fromJson(data["groupData"]);
            if (data["members"] != null) {
              data["members"] = (data["members"] as List)
                  .map((e) => ChatUser.fromJson(e))
                  .toList();
            }
            if (data["admins"] != null) {
              data["admins"] = (data["admins"] as List)
                  .map((e) => ChatUser.fromJson(e))
                  .toList();
            }

            if (data["createdDate"] == 0) {
              data["createdDate"] = DateTime.now().millisecondsSinceEpoch;
            }

            if (data["updatedDate"] == 0) {
              data["updatedDate"] = DateTime.now().millisecondsSinceEpoch;
            }
            Conversation conversation = Conversation.fromJson(data);
            await database.insertConversation(conversation);
            socket.join([conversation.chatId ?? ""]);

            var inbox = await database.getGroupInboxData(
                pref.userData!.id!, conversation.groupId!);

            // Navigator.of(context).pushNamed(GroupChatView.routeName, arguments: inbox);
            Navigator.of(context).pushNamedAndRemoveUntil(
                GroupChatView.routeName,
                ModalRoute.withName(MainView.routeName),
                arguments: inbox);
          },
        );
        notifyListeners();
      });
    } else {
      if (geoTag == null) {
        commonSnackBar(S.of(context).pleaseSelectLocationFromMap);

        return;
      }

      geoTag = GeoTag(
          location: LocationData(
            type: "Point",
            coordinates: geoTag?.coordinates ?? [],
          ),
          address: addressController.text.trim(),
          name: geoTag?.name);

      AddEditGroupData addEditGroupData = AddEditGroupData(
          title: groupNameController.text.trim(),
          description: groupDescController.text.trim(),
          address: addressController.text.trim(),
          image: profileImage ?? "",
          isPrivate: isPrivate,
          geoTag: geoTag);

      return processData(
          _chatRepository.editGroup(
            grouId: argument?.inboxDetails?.groupId ?? "",
            addEditGroupData: addEditGroupData,
          ), onSuccess: (data) {
        socket.emitWithAck(
          'createGroupConversation',
          data: {
            'userId': pref.userData?.id ?? "",
            'groupId': argument?.inboxDetails?.groupId ?? ""
          },
          handler: (data) async {
            data["senderId"] = pref.userData?.id;
            data["groupData"] = Group.fromJson(data["groupData"]);
            if (data["members"] != null) {
              data["members"] = (data["members"] as List)
                  .map((e) => ChatUser.fromJson(e))
                  .toList();
            }
            if (data["admins"] != null) {
              data["admins"] = (data["admins"] as List)
                  .map((e) => ChatUser.fromJson(e))
                  .toList();
            }

            if (data["createdDate"] == 0) {
              data["createdDate"] = DateTime.now().millisecondsSinceEpoch;
            }

            if (data["updatedDate"] == 0) {
              data["updatedDate"] = DateTime.now().millisecondsSinceEpoch;
            }
            Conversation conversation = Conversation.fromJson(data);
            await database.insertConversation(conversation);
            Singletons.I.eventBus.fire("editGroupInfo", addEditGroupData);

            Navigator.of(context).pop();
          },
        );
      });
    }
  }

  void onTapPrivateGroup() {
    isPrivate = !isPrivate;
    //Log.error("Is Private ::- $isPrivate");
    notifyListeners();
  }
}

class GroupArgument {
  List<String> memberList;
  String? name;
  InboxDetails? inboxDetails;

  GroupArgument({this.inboxDetails, this.memberList = const [], this.name});
}
