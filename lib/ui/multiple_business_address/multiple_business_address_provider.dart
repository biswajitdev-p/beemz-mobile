part of 'multiple_business_address.dart';

class MultipleBusinessAddressProvider extends BaseProvider {
  final AuthRepository _authRepository = Singletons.I<AuthRepository>();

  TextEditingController searchController = TextEditingController();
  bool isExpanded = false;
  ScrollController scrollController = ScrollController();
  List<Data> rowDetailList = [];
  List<BulkAddressModel> bulkAddressModel = [];
  List<BusinessAddress> addressList = [];
  List<BusinessAddress> addressSearchList = [];
  List<String> searchString = [];
  var excel = Excel.createExcel();
  final BusinessData? businessId;
  var selectedSearchIndex = 0;
  String path = "";

  Dio dio = Dio();
  String searchMode = '';

  MultipleBusinessAddressProvider(super.context, this.businessId) {
    searchString.add("Name");
    searchString.add("Number");
    searchString.add("Email");
    searchString.add("Address");
    searchMode = searchString.first;
    getAllAddresses(false);
  }

  void changeSearchMode() {
    showDialog(
        context: context,
        builder: (context) {
          return Dialog(
            insetPadding: const EdgeInsets.symmetric(horizontal: 20),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 16),
              child: ListView.separated(
                itemCount: searchString.length,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      searchMode = searchString[index];
                      selectedSearchIndex = index;
                      notifyListeners();
                      Navigator.of(context).pop();
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: AppColor.lightGrey,
                      ),
                      child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Text(
                            searchString[index],
                            style: context.textTheme.headlineLarge?.copyWith(color: context.colorScheme.onSecondary),
                          )),
                    ),
                  );
                },
                separatorBuilder: (context, index) => const Gap(20),
              ),
            ),
          );
        });
  }

  void getAllAddresses(bool isSearch) {
    var data = SearchParam(
      businessName: searchMode == "Name" ? searchController.text.trim().toString() : null,
      mobile: searchMode == "Number" ? searchController.text.trim().toString() : null,
      email: searchMode == "Email" ? searchController.text.trim().toString() : null,
      physicalAddress: searchMode == "Address" ? searchController.text.trim().toString() : null,
    );
    addressList.clear();
    addressSearchList.clear();
    processData<List<BusinessAddress>>(_authRepository.getAllBusinessAddresses(id: businessId?.id ?? "", searchParam: !isSearch ? null : data),
        onSuccess: (data) {
      addressList.addAll(data);
      addressSearchList.addAll(data);
      addressList.sort((a, b) {
        if (b.primaryAddress) {
          return 1;
        }
        return -1;
      });
      notifyListeners();
    });
  }

  void deleteAddress(String id) {
    if (id.isNullOrEmpty) return;
    processData<MessageResponse>(_authRepository.deleteBusinessAddress(businessId?.id ?? "", id), onSuccess: (data) {
      addressList.removeWhere((element) => element.id == id);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(data.message)),
      );
      addressList.clear();
      addressSearchList.clear();
      getAllAddresses(false);
      notifyListeners();
    });
  }

  void addNewAddress() {
    Navigator.of(context).pushNamed(AddAddressView.routeName, arguments: AddressArgument(businessData: businessId, type: 'newAddress')).then((value) {
      if (value == true) {
        addressList.clear();
        addressSearchList.clear();
        getAllAddresses(false);
      }
    });
    notifyListeners();
  }

  void updateAddress(BusinessAddress businessAddress) {
    Navigator.of(context)
        .pushNamed(AddAddressView.routeName,
            arguments: AddressArgument(businessData: businessId, type: 'updateAddress', businessAddress: businessAddress))
        .then((value) {
      if (value == true) {
        addressList.clear();
        addressSearchList.clear();
        getAllAddresses(false);
      }
    });
    notifyListeners();
  }

  onExpandedChange(value, index) {
    if (index == index) {
      isExpanded = value;
      notifyListeners();
    }
  }

  Future<void> navigateUser(double latitude, double longitude) async {
    String googleUrl = 'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude';
    launchUrl(googleUrl);
  }

  void searchAddress(String value) {
    if (value.isNullOrEmpty) {
      addressSearchList = List<BusinessAddress>.from(addressList);
      for (var element in addressSearchList) {
        element.isExpanded = false;
      }
    } else {
      addressSearchList.clear();
      for (var element in addressSearchList) {
        element.isExpanded = false;
      }
      var list = addressList.where((e) => getSearchMode(e).toLowerCase().contains(value.toLowerCase())).toList();
      addressSearchList = list;
    }

    notifyListeners();
  }

  String getSearchMode(BusinessAddress businessAddress) {
    for (var element in addressSearchList) {
      element.isExpanded = false;
    }
    switch (selectedSearchIndex) {
      case 0:
        return businessAddress.businessName ?? "";
      case 1:
        return businessAddress.mobile ?? "";
      case 2:
        return businessAddress.email ?? "";
      case 3:
        return businessAddress.physicalAddress ?? "";
      default:
        return businessAddress.businessName ?? "";
    }
  }

  void onTapOpenMap(double lat, double long) {
    Navigator.of(context).pushNamed(BusinessMapView.routeName, arguments: LatLongs(lat: lat, long: long));
  }

  Future<void> openExcelSheet() async {
    var results;
    BulkAddressModel? data;
    //if (path.isNotEmpty) {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        allowedExtensions: ['xlsx', 'csv'],
        type: FileType.custom,
      );
    //  Log.success("Pdf file are ::-- ${result?.files.single.path!}");
      if (result != null) {
        results = result;
        File file = File(result.files.single.path!);
        var bytes = File(file.path).readAsBytesSync();
        var excel = Excel.decodeBytes(bytes);
        for (var table in excel.tables.keys) {
        //  print(excel.tables[table]?.maxCols);
          excel.tables[table]?.removeRow(0);
     //     print(excel.tables[table]?.maxRows);
          for (var element in excel.tables[table]!.rows) {
            rowDetailList = element.cast<Data>();
            data = BulkAddressModel(
              businessNameController: TextEditingController(text: element[0]?.value),
              businessLocationNameController: TextEditingController(text: element[1]?.value),
              physicalAddressController: TextEditingController(text: element[2]?.value),
              latitude: element[5]?.value,
              longitude: element[6]?.value,
              descriptionController: TextEditingController(text: element[7]?.value),
              emailController: TextEditingController(text: element[3]?.value),
              mobileController: TextEditingController(text: element[4]?.value.toString()),
            );
            bulkAddressModel.add(data);
           // Log.success("Data Are ::- ${data.businessNameController.text}");


          }
        }
        Navigator.of(context).pushNamed(BulkAddressView.routeName, arguments: BulkArgument(bulkAddressModel: bulkAddressModel)).then((value) {
          if(value == true){
            getAllAddresses(true);
          }
        });
        uploadMultipleFile(results!.files);
      }
    /*} else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(S.of(context).pleaseDownloadDemoFile)),
      );
    }*/

    notifyListeners();
  }

  Future<void> uploadMultipleFile(List<PlatformFile> files) async {
    if (files.isNotEmpty) {
      var onlyFiles = List<PlatformFile>.from(files);
      //onlyFiles.removeAt(0);
      final listFiles = await Future.wait(onlyFiles.map((e) {
        String? minType;
        // if (e.extension!.toLowerCase() == "jpeg" || e.extension!.toLowerCase() == "png" || e.extension!.toLowerCase() == "jpg") {
        minType = mime.lookupMimeType(e.path ?? "");
        // }

        return MultipartFile.fromFile(
          e.path ?? "",
          filename: e.path?.split("/").last,
          contentType: minType == null ? null : MediaType.parse(minType),
        );
      }));

      processData<List<String>>(_authRepository.uploadMultipleFile(file: listFiles), onSuccess: (data) {});
    }
    notifyListeners();
  }

  Future<void> onTapDownload() async {
    /* var fileName = 'https://docs.google.com/spreadsheets/d/1WeQAGzv5sMq_nTkRtyeMxP4tntTVRMX9H8iestNc-wc/edit#gid=0';

    var downloadPath = Platform.isIOS
        ? "${(await path_provider.getApplicationDocumentsDirectory()).path}/${fileName.split('/').last}"
        : "${(await path_provider.getExternalStorageDirectory())?.path}/${fileName.split('/').last}";

    Log.success("Download are ::- $downloadPath");
    notifyListeners();
    return downloadPath;*/

    //

    showDialog(
      context: context,
      builder: (ctx) => AppDialog(
        title: S.of(context).download,
        subTitle: S.of(context).areYouSureYouWantToDownloadDemoFile,
        positiveButton: AppDialogButton(
            label: S.of(context).btnCancel,
            onPressed: () {
              Navigator.pop(context);
            }),
        negativeButton: AppDialogButton(
          label: S.of(context).yes,
          onPressed: () async {
            return await processData<dynamic>(
              _authRepository.getBulkFile(),
              onSuccess: (data) async {
                path = "${Singletons.I.environment.config.baseUrl}${data['path']}";
               // Log.success("Path are ::- ${path.toString()}");
                var downloadPath = Platform.isIOS
                    ? "${(await path_provider.getApplicationDocumentsDirectory()).path}/${path.split('/').last}"
                    : "${(await path_provider.getExternalStorageDirectory())?.path}/${path.split('/').last}";
             //   Log.success("Download path are ::- $downloadPath");
                // path = downloadPath;
                Navigator.of(context).pop();
                Singletons.I.dio.download(
                  path,
                  downloadPath,
                  onReceiveProgress: (progress, total) {
                    /*ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("downloading....")),
                    );*/
                    if ((progress / total * 100).toStringAsFixed(0) == "100") {
                      //Log.debug("DownloadSuccess");

                      openFile(downloadPath);
                    }
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }

  void deleteBulkAddress(String id) {
    showDialog(
      context: context,
      builder: (ctx) => AppDialog(
        title: S.of(context).titleDeleteAddress,
        subTitle: S.of(context).areYouSureWantToDeleteBulkAddress,
        positiveButton: AppDialogButton(
            label: S.of(context).btnCancel,
            onPressed: () {
              Navigator.pop(context);
            }),
        negativeButton: AppDialogButton(
            label: S.of(context).delete,
            onPressed: () {
              Navigator.pop(context);
              deleteAddress(id);
            }),
      ),
    );
  }

  void changePrimaryAddress() {
    showDialog(
        context: context,
        builder: (context) {
          return Dialog(
            insetPadding: const EdgeInsets.symmetric(horizontal: 20),
            child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "select primary address",
                      style: context.textTheme.headlineLarge?.copyWith(fontSize: 16),
                    ),
                    const Gap(8),
                    ListView.separated(
                      itemCount: addressList.length,
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        return InkWell(
                          onTap: () {
                            Navigator.of(context).pop();
                            // statusController.text = userStatusList[index];
                            callChangeAddressAPI(addressList[index]);
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(top: 12, right: 12, bottom: 12),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    "${addressList[index].businessName} - ${addressList[index].businessLocationName}",
                                    style: context.textTheme.headlineLarge?.copyWith(fontSize: 14),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                if (addressList[index].primaryAddress) ...[
                                  const AppImage.asset(
                                    AppImages.selectedIcon,
                                    height: 18,
                                    width: 18,
                                  )
                                ],
                              ],
                            ),
                          ),
                        );
                      },
                      separatorBuilder: (context, index) => const Gap(6),
                    ),
                  ],
                )),
          );
        });
  }

  void callChangeAddressAPI(BusinessAddress addressData) {
    processData<dynamic>(
      _authRepository.changePrimaryAddress(businessId: businessId?.id ?? "", addressId: addressData.id ?? ""),
      showLoading: true,
      onSuccess: (data) {
        getAllAddresses(false);
      },
    );
  }
}

class LatLongs {
  double? lat;
  double? long;

  LatLongs({this.lat, this.long});
}
