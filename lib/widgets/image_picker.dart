import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:helpers/helpers.dart';
import 'package:image_picker/image_picker.dart' as image_picker;
import 'package:image_picker/image_picker.dart';
import 'package:layout/layout.dart';
import 'package:path/path.dart' as path;
import 'package:resources/resources.dart';

import '../common/path_provider.dart';
import '../generated/l10n.dart';
import '../permission/permission_helper.dart';

class ImagePicker {
  image_picker.ImageSource?  imageSource;

  ImagePicker({this.imageSource});

  Future<File?> pickImage(BuildContext context,
      {bool hasRemoveOption = false,
      VoidCallback? onRemove,
      bool isShowDialog = true}) async {
    try {
      if (isShowDialog) {
        imageSource ??= await ImagePickerDialog.show(
          context: context,
          hasRemoveOption: hasRemoveOption,
          onRemove: onRemove,
        );
      }
      if (imageSource == null) return null;
      switch (imageSource!) {
        case ImageSource.camera:
          var cameraPermission =
              await PermissionHelper.camera(context).checkPermission();
          if (!cameraPermission) return null;
          break;
        case ImageSource.gallery:
          var photosPermission =
              await PermissionHelper.photos(context).checkPermission();
      //    print("photosPermission -> $photosPermission");
          if (!photosPermission) return null;
          break;
      }
      var pickedImage = await imageSource?.also((it) async {
        image_picker.XFile? pickedImage = await image_picker.ImagePicker()
            .pickImage(source: it, imageQuality: 80);
        return pickedImage;
      });
      if (pickedImage != null) {
        var compressedImage = await _compressFile(File(pickedImage.path));

        return Future(() => File(compressedImage!.path));
      }
    } on Exception catch (exception) {
    //  debugPrint("ImagePicker :: pickImage -> $exception");
    }
    return null;
  }

  Future<File?> pickVideo(BuildContext context,
      {bool hasRemoveOption = false,
      VoidCallback? onRemove,
      bool isShowDialog = true}) async {
    try {
      if (isShowDialog) {
        imageSource ??= await ImagePickerDialog.show(
          context: context,
          hasRemoveOption: hasRemoveOption,
          isForVideo: true,
          onRemove: onRemove,
        );
      }

     // Log.success(imageSource);

      if (imageSource == null) return null;
      switch (imageSource!) {
        case ImageSource.camera:
          var cameraPermission =
              await PermissionHelper.camera(context).checkPermission();
          if (!cameraPermission) return null;
          break;
        case ImageSource.gallery:
          var photosPermission =
              await PermissionHelper.photos(context).checkPermission();
       //   print("photosPermission -> $photosPermission");
          if (!photosPermission) return null;
          break;
      }
      var pickedImage = await imageSource?.also((it) async {
        image_picker.XFile? pickedImage =
            await image_picker.ImagePicker().pickVideo(
          source: it,
        );
        return pickedImage;
      });
      if (pickedImage != null) {
      //  print("thumbnail path is ${pickedImage.path}");

        return Future(() => File(pickedImage.path));
      }
    } on Exception catch (exception) {
   //   debugPrint("ImagePicker :: pickImage -> $exception");
    }
    return null;
  }

  Future<List<File>?> pickMultipleImage(BuildContext context) async {
    try {
      var photosPermission =
          await PermissionHelper.photos(context).checkPermission();
      if (!photosPermission) return null;
      var listPickedImage = await imageSource?.also((it) async {
        List<image_picker.XFile>? listPickedImage =
            await image_picker.ImagePicker().pickMultiImage(imageQuality: 80);
        return listPickedImage;
      });
      if (listPickedImage != null) {
        List<File> listCompressedImage = [];
        for (var pickedImage in listPickedImage) {
          var compressedImage = await _compressFile(File(pickedImage.path));
          if (compressedImage != null) listCompressedImage.add(compressedImage as File);
        }
        return listCompressedImage;
      }
    } on Exception catch (exception) {
   //   debugPrint("ImagePicker :: pickMultipleImage -> $exception");
    }
    return null;
  }

  Future<FilePickerResult?> pickMultipleImageVideo(BuildContext context,
      {bool hasRemoveOption = false, VoidCallback? onRemove,bool isShowDialog = true}) async {
    try {
      if (isShowDialog) {
        imageSource ??= await ImagePickerDialog.show(
          context: context,
          hasRemoveOption: hasRemoveOption,
          onRemove: onRemove,
        );
      }
      if (imageSource == null) return null;
      switch (imageSource!) {
        case ImageSource.camera:
          var cameraPermission =
              await PermissionHelper.camera(context).checkPermission();
          if (!cameraPermission) return null;
          break;
        case ImageSource.gallery:
          var photosPermission =
              await PermissionHelper.photos(context).checkPermission();
          print("photosPermission -> $photosPermission");
          if (!photosPermission) return null;
          break;
      }

      FilePickerResult? pickedImage;

      if (imageSource == ImageSource.camera) {
        pickedImage = await imageSource?.also((it) async {
          image_picker.XFile? pickedImage =
              await image_picker.ImagePicker().pickImage(source: it);
          return FilePickerResult([
            PlatformFile(
                path: pickedImage!.path,
                name: pickedImage.name,
                size: File(pickedImage.path).readAsBytesSync().lengthInBytes)
          ]);
        });
      } else {
        pickedImage = await imageSource?.also((it) async {
          FilePickerResult? pickedImage = await FilePicker.platform.pickFiles(
            type: FileType.media,
            allowMultiple: true,
          );
          return pickedImage;
        });
      }

      if (pickedImage != null) {
        return Future(() => pickedImage);
      }
    } on Exception catch (exception) {
     // debugPrint("ImagePicker :: pickMultipleImageVideo -> $exception");
    }
    return null;
  }

  Future<FilePickerResult?> pickImageVideo(BuildContext context,
      {bool hasRemoveOption = false,
        VoidCallback? onRemove,
        bool isShowDialog = true}) async {
    try {
      if (isShowDialog) {
        imageSource ??= await ImagePickerDialog.show(
          context: context,
          hasRemoveOption: hasRemoveOption,
          onRemove: onRemove,
        );
      }
      if (imageSource == null) return null;
      switch (imageSource!) {
        case ImageSource.camera:
          var cameraPermission =
          await PermissionHelper.camera(context).checkPermission();
          if (!cameraPermission) return null;
          break;
        case ImageSource.gallery:
          var photosPermission =
          await PermissionHelper.photos(context).checkPermission();
          print("photosPermission -> $photosPermission");
          if (!photosPermission) return null;
          break;
      }
      FilePickerResult? pickedImage;
      await imageSource?.also((it) async {
        pickedImage = await FilePicker.platform.pickFiles(
          type: FileType.media,
          allowMultiple: false,
        );
       // Log.debug("GetFilesFromPicker: $pickedImage");
      });
      if (pickedImage != null) {
        return Future(() => pickedImage);
      }
    } on Exception catch (exception) {
   //   debugPrint("ImagePicker :: pickImage -> $exception");
    }
    return null;
  }

  Future<XFile?> _compressFile(File file) async {
    try {
      final extension = path.extension(file.path);
      CompressFormat compressFormat = extension.toLowerCase() == ".png"
          ? CompressFormat.png
          : CompressFormat.jpeg;
      final targetPath = (await cacheDirectory()) +
          "${Platform.pathSeparator}${path.basenameWithoutExtension(file.path)}_compress${path.extension(file.path)}";
      var result = await FlutterImageCompress.compressAndGetFile( file.absolute.path, targetPath,
        quality: 88,
      //  rotate: 180,
        // file.absolute.path,
        // targetPath,
        // quality: 80,
        // format: compressFormat,
      );
      return result;
    } on Exception catch (exception) {
   //   debugPrint("ImagePicker :: _compressFile -> $exception");
    }
    return null;
  }
}

class ImagePickerDialog extends StatelessWidget {
  final bool hasRemoveOption;
  final VoidCallback? onRemove;
  final bool isForVideo;
  final bool forMedia;

  const ImagePickerDialog({
    Key? key,
    this.hasRemoveOption = false,
    this.onRemove,
    this.isForVideo = false,
    this.forMedia = false,
  }) : super(key: key);

  static Future<image_picker.ImageSource?> show({
    required BuildContext context,
    bool hasRemoveOption = false,
    bool isForVideo = false,
    bool forMedia = false,
    VoidCallback? onRemove,
  }) {
    return showDialog<image_picker.ImageSource>(
      context: context,
      builder: (context) => ImagePickerDialog(
          hasRemoveOption: hasRemoveOption,
          onRemove: onRemove,
          forMedia: forMedia,
          isForVideo: isForVideo),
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
            Text(
                forMedia
                    ? S.of(context).selectMediaSource
                    : isForVideo
                        ? S.of(context).titleSelectVideoSource
                        : S.of(context).titleSelectImageSource,
                style: dialogTheme.titleTextStyle,
                textAlign: TextAlign.center),
            const Gap(16),
            ListTile(
              onTap: () =>
                  Navigator.of(context).pop(image_picker.ImageSource.gallery),
              title: Text(S.current.sourceGallery),
              leading: Icon(Icons.photo, color: colorScheme.onBackground),
              horizontalTitleGap: 0,
            ),
            ListTile(
              onTap: () =>
                  Navigator.of(context).pop(image_picker.ImageSource.camera),
              title: Text(S.of(context).sourceCamera),
              leading: Icon(Icons.camera, color: colorScheme.onBackground),
              horizontalTitleGap: 0,
            ),
            if (hasRemoveOption)
              ListTile(
                onTap: () {
                  Navigator.of(context).pop();
                  onRemove?.call();
                },
                title: Text(S.of(context).btnRemove),
                leading: Icon(Icons.close, color: colorScheme.onBackground),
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
