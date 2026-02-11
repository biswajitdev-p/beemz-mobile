part of 'selfie_verification_view.dart';

class SelfieVerificationProvider extends BaseProvider {
  String? selfieImagePath;
  String? selfieImageServerPath;
  final AuthRepository _authRepository = Singletons.I<AuthRepository>();

  SelfieVerificationProvider(super.context) {
   // Log.debug("IdVerifySelfie: ${pref.userData?.idVerifySelfie}");
    selfieImageServerPath = pref.userData?.idVerifySelfie;
  }

  Future<void> getCameraImage({required prefix.ImageSource imageSource}) async {
    XFile? pickFile = await prefix.ImagePicker().pickImage(
      source: imageSource,
      preferredCameraDevice: CameraDevice.front,
    );
    var file = File(pickFile!.path);
    selfieImagePath = file.path;
   // Log.debug("selectImagePath => $selfieImagePath");
    notifyListeners();
    final bytes = File(selfieImagePath!).readAsBytesSync();
    /*Log.debug("GetImageInBytes: $bytes");
    String img64 = base64Encode(bytes);
    Log.debug("GetImageBase64: $img64");*/
    //uploadSelfie(bytes);
    uploadImageFile();
  }

  void uploadImageFile() {
      processData<FileResponse>(_authRepository.fileUpload(imagePath: selfieImagePath!), onSuccess: (onSuccess){
        changeSelfieStatus(onSuccess.file);
      });
  }

  changeSelfieStatus(String file){
    processData<dynamic>(_authRepository.uploadSelfieV2(imagePath: file, status: 3),onSuccess: (data) {
      Navigator.of(context).pop(1);
    });
  }

  void uploadSelfie(Uint8List bytes) {
    processData<VerifySelfieResponse>(_authRepository.uploadSelfie(imagePath: selfieImagePath!, bytes: bytes),
      onSuccess: (data) {
        /*ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(data.message),
          ),
        );*/
        Navigator.of(context).pop(1);
        // eventBus.fire(AppConstants.trustSettingChange);
        // getUserProfile();
        /*selfieImageServerPath = data.file;
        notifyListeners();*/
      },
      onFailure: (exception) {
        /*selfieImageServerPath = null;
        selfieImagePath = null;
        notifyListeners();*/
      },
    );
  }

  getUserProfile() {
    processData<UserData>(_authRepository.getUserProfile(), showLoading: false, onSuccess: (data) {
      pref.userData = data;
      notifyListeners();
    },
  //   onFailure: (exception) {
  //   print("${exception}exception-------------------------------");
        
  //     //  if (exception is UnauthorizedException) {
  //         Navigator.of(context).pushReplacementNamed(LoginView.routeName);
  //          notifyListeners();
  //  //   onUnauthorized();
  //    // return;
  //   // } 
       
  //   },
    );
  }

  void verifySelfie() {
    processData<UploadFileResponse>(
      _authRepository.verifySelfie(verifySelfie: SelfieVerifyRequest(idVerifySelfie: selfieImageServerPath!)),
      onSuccess: (data) {
        pref.userData = pref.userData?.copyWith(idVerifySelfie: selfieImageServerPath);
        Navigator.of(context).pop();
      },
      onFailure: (exception) {},
    );
  }
}
