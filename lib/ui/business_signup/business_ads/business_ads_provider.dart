import 'package:beemz/common/path_provider.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/record_audio/recoed_audio_view.dart';
import 'package:beemz/widgets/audio_player.dart';
import 'package:beemz/widgets/image_picker.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:just_audio/just_audio.dart' as ap;
import 'package:layout/layout.dart';
import 'package:resources/resources.dart';
import 'package:video_thumbnail/video_thumbnail.dart';

class BusinessAdsProvider extends BaseProvider {
  final AuthRepository _authRepository = Singletons.I<AuthRepository>();
  String? idImagePath;
  String? idImageServerPath;
  String? businessAdvertisementFilePath;
  String? businessAdvertisementFilePathThumb;

  String? mediaServerPath;
  String? videoServerPath;
  String? audioServerPath;

  GlobalKey<FormState> idVerificationKey = GlobalKey();

  TextEditingController adMessageController = TextEditingController();

  String? audioPath;
  ap.AudioSource? audioSource;

  final BusinessData? businessId;

  BusinessAdsProvider(super.context, this.businessId) {
    setData();
  }

  void setData() {
    adMessageController.text = businessId?.advertisement?.message ?? "";
  }

  void submit() {
    if (idVerificationKey.currentState?.validate() == true) {
      if (mediaServerPath.isNullOrEmpty && videoServerPath.isNullOrEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Please upload Video/Image")),
        );
        return;
      }
      if (audioServerPath.isNullOrEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Please upload audio")),
        );
        return;
      }
      var data = Advertisement(image: mediaServerPath, video: videoServerPath, audio: audioServerPath, message: adMessageController.text.trim().toString());

      print(data.toJson());
      processData<dynamic>(
        _authRepository.postAdvertisement(advertisement: data, id: businessId?.id.toString() ?? ""),
        onSuccess: (data) {
          getBusinessProfile();
        },
      );
    }
  }

  BusinessData? businessData;

  getBusinessProfile() {
    processData<BusinessData>(_authRepository.getBusinessProfile(id: businessId?.id.toString() ?? ""), onSuccess: (data) {
      businessData = data;
      Navigator.of(context).pop(businessData!);
    });
  }

  Future<void> onRecordAudio() async {
    var result = await Navigator.of(context).pushNamed(RecordAudio.routeName);
    if (result != null) {
      audioSource = ap.AudioSource.uri(Uri.parse(result.toString()));
      audioPath = result.toString();
      uploadAudio(audioPath!);
      notifyListeners();
    }
  }

  void onPlayTap() {
    showDialog(
      context: context,
      builder: (_) {
        return Center(
          child: SizedBox(
            height: 205,
            child: Dialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              backgroundColor: context.colorScheme.onPrimary,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  audioSource != null
                      ? AudioPlayer(
                          source: audioSource!,
                        )
                      : const SizedBox.shrink(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void uploadImage(String selectImagePath) {
    processData<ImageResponse>(
      _authRepository.uploadImageForBusiness(imagePath: selectImagePath),
      onSuccess: (data) {
        mediaServerPath = data.image;
        videoServerPath = null;
        idImageServerPath = Singletons.I.environment.config.imageUrl + data.image;
        notifyListeners();
      },
      onFailure: (exception) {
        idImageServerPath = null;
      },
    );
  }

  void uploadVideo(String selectImagePath, String thumb) {
    processData<VideoResponse>(
      _authRepository.uploadVideoForBusiness(videoPath: selectImagePath),
      onSuccess: (data) {
        mediaServerPath = null;
        idImageServerPath = "https://eade-136-232-118-126.in.ngrok.io/uploads/video/" + data.thumbnail;
        videoServerPath = data.video;
        notifyListeners();
      },
    );
  }

  void uploadAudio(String selectImagePath) {
    processData<AudioResponse>(
      _authRepository.uploadAudioForBusiness(audioPath: selectImagePath),
      onSuccess: (data) {
        audioServerPath = data.audio;
        notifyListeners();
      },
    );
  }

  Future<void> getImage() async {
    final pickedFile = await ImagePicker().pickImage(context);
    if (pickedFile != null) {
      uploadImage(pickedFile.path);
     // debugPrint("idImageServerPath $idImageServerPath");
      notifyListeners();
    }
  }

  Future<void> pickMedia({bool hasRemoveOption = false, VoidCallback? onRemove}) async {
    var mediaType = await _MediaOptionChooser.show(
      context: context,
      hasRemoveOption: hasRemoveOption,
      onRemove: onRemove,
    );

  //  print(mediaType);

    if (mediaType == null) return;
    if (mediaType == MediaType.Image) {
      getImage();
    } else {
      getVideo();
    }
  }

  Future<void> getVideo() async {
    final pickedFile = await ImagePicker().pickVideo(context);
    businessAdvertisementFilePath = pickedFile?.path;
   // print("path ${pickedFile?.path}");

    businessAdvertisementFilePathThumb = await VideoThumbnail.thumbnailFile(
      video: pickedFile!.path,
      thumbnailPath: await tempDirectory(),
      imageFormat: ImageFormat.WEBP,
      maxHeight: 96,
      // specify the height of the thumbnail, let the width auto-scaled to keep the source aspect ratio
      quality: 75,
    );

    uploadVideo(pickedFile.path, businessAdvertisementFilePathThumb.toString());

   // debugPrint("businessAdvertisementFilePathThumb $businessAdvertisementFilePathThumb");

    notifyListeners();
  }
}

enum MediaType { Image, Video }

class _MediaOptionChooser extends StatelessWidget {
  final bool hasRemoveOption;
  final VoidCallback? onRemove;

  const _MediaOptionChooser({Key? key, this.hasRemoveOption = false, this.onRemove}) : super(key: key);

  static Future<MediaType?> show({
    required BuildContext context,
    bool hasRemoveOption = false,
    VoidCallback? onRemove,
  }) {
    return showDialog<MediaType>(
      context: context,
      builder: (context) => _MediaOptionChooser(hasRemoveOption: hasRemoveOption, onRemove: onRemove),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dialogTheme = theme.dialogTheme;
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    return Dialog(
      clipBehavior: Clip.hardEdge,
      backgroundColor: AppColor.white,
      elevation: 8,
      insetPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        padding: const EdgeInsetsDirectional.fromSTEB(0, 24, 0, 8),
        constraints: const BoxConstraints(maxHeight: AdaptiveBreakpoints.small),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(S.of(context).titileSelectMediaType, style: dialogTheme.titleTextStyle, textAlign: TextAlign.center),
            const Gap(16),
            ListTile(
              onTap: () => Navigator.of(context).pop(MediaType.Image),
              title: Text(S.current.image),
              horizontalTitleGap: 0,
            ),
            ListTile(
              onTap: () => Navigator.of(context).pop(MediaType.Video),
              title: Text(S.current.video),
              horizontalTitleGap: 0,
            ),
            InkWell(
              onTap: Navigator.of(context).pop,
              splashColor: context.colorScheme.error.withOpacity(0.1),
              highlightColor: context.colorScheme.error.withOpacity(0.05),
              child: Container(
                alignment: Alignment.center,
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  S.of(context).btnCancel,
                  style: textTheme.labelLarge?.copyWith(color: colorScheme.error),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
