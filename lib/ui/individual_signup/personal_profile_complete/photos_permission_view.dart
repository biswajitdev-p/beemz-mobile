import 'dart:io';

import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

part 'photos_permission_provider.dart';

class PhotosPermissionView extends StatefulWidget {
  const PhotosPermissionView({Key? key}) : super(key: key);

  static const String routeName = "photos_permission_view";

  static Widget builder(BuildContext context) {
    var args = context.args as PhotosArguments;
    return ChangeNotifierProvider(
      create: (context) => PhotosPermissionProvider(context, photosArguments: args),
      child: const PhotosPermissionView(),
    );
  }

  @override
  State<PhotosPermissionView> createState() => _PhotosPermissionViewState();
}

class _PhotosPermissionViewState extends State<PhotosPermissionView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: const Text("photos permission"),
      ),
      body: SingleChildScrollView(
        child: Padding(
          //insetPadding: const EdgeInsets.symmetric(horizontal: 20),
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (context.read<PhotosPermissionProvider>().photosArguments.filePath.isNotEmpty)...[
                Image.file(
                  File(context.read<PhotosPermissionProvider>().photosArguments.filePath),
                  fit: BoxFit.cover,
                  height: context.width * 2 / 4,
                  width: double.infinity,
                ),
              ] else if ((context.read<PhotosPermissionProvider>().photosArguments.photosVideoData?.image ?? "").isNotEmpty)...[
                SizedBox(
                  height: context.width * 2 / 4,
                  width: double.infinity,
                  child: AppImage.squareNetwork(
                    "${Singletons.I.environment.config.imageUrl}${(context.read<PhotosPermissionProvider>().photosArguments.photosVideoData?.image ?? "")}",
                    fit: BoxFit.cover,
                    radius: 12,
                    placeHolder: AppImages.galleryPlaceholder,
                  ),
                )
              ] else if ((context.read<PhotosPermissionProvider>().photosArguments.photosVideoData?.thumb ?? "").isNotEmpty)...[
                Stack(
                  children: [
                    SizedBox(
                      height: context.width * 2 / 4,
                      width: double.infinity,
                      child: AppImage.squareNetwork(
                        "${Singletons.I.environment.config.imageUrl}${(context.read<PhotosPermissionProvider>().photosArguments.photosVideoData?.thumb ?? "")}",
                        fit: BoxFit.cover,
                        radius: 12,
                        placeHolder: AppImages.galleryPlaceholder,
                      ),
                    ),
                    const Positioned(
                        top: 65,
                        left: 65,
                        right: 65,
                        bottom: 65,
                        child: CircleAvatar(
                          child: AppImage.asset(AppImages.playIcon),
                        )),
                  ],
                )
              ] else if (context.read<PhotosPermissionProvider>().photosArguments.videoData != null)...[
                Stack(
                  children: [
                    Image.file(
                      File(context.read<PhotosPermissionProvider>().photosArguments.videoData?.thumbnail ?? ""),
                      fit: BoxFit.cover,
                      height: context.width * 2 / 4,
                      width: double.infinity,
                    ),
                    const Positioned(
                        top: 65,
                        left: 65,
                        right: 65,
                        bottom: 65,
                        child: CircleAvatar(
                      child: AppImage.asset(AppImages.playIcon),
                    )),
                  ],
                ),
              ] ,
              const Gap(18),
              Text(
                "who can see this photo?",
                textAlign: TextAlign.center,
                style: context.textTheme.displayLarge?.copyWith(fontSize: 14),
              ),
              Text(
                "your photo may appear on your profile ",
                textAlign: TextAlign.center,
                style: context.textTheme.bodyMedium?.copyWith(fontSize: 14),
              ),
              if((context.read<PhotosPermissionProvider>().photosArguments.photosVideoData?.image ?? "").isEmpty)...[
                const Gap(12),
                Center(
                  child: Text.rich(
                    TextSpan(style: context.textTheme.labelLarge, children: [
                      const TextSpan(text: "default permission is"),
                      const TextSpan(text: "  "),
                      TextSpan(
                        text: "public,",
                        style: context.textTheme.displayMedium?.copyWith(color: context.colorScheme.onSecondary),
                      ),
                      const TextSpan(text: "  "),
                      const TextSpan(text: "but you can change the permission of this specific photo."),
                    ]),
                  ),
                ),
              ],
              const Gap(18),
              Text(
                "choose permission",
                textAlign: TextAlign.center,
                style: context.textTheme.displayLarge?.copyWith(fontSize: 14),
              ),
              const Gap(8),
              ListView.separated(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (BuildContext context, int index) {
                  var permissionData = context.watch<PhotosPermissionProvider>().photoPermissionDataList[index];
                  return ListTile(
                    //leading: AppImage.circleAsset(permissionData.leadingIcon),
                    horizontalTitleGap: 0,
                    contentPadding: const EdgeInsets.all(0),
                    trailing: InkWell(
                        onTap: () {
                          context.read<PhotosPermissionProvider>().selectItem(permissionData);
                        },
                        child: AppImage.circleAsset(permissionData.isSelect ? AppImages.fillRadio : AppImages.emptyRadio)),
                    title: Text(
                      permissionData.name,
                      style: context.textTheme.displayLarge?.copyWith(fontSize: 14),
                    ),
                  );
                },
                separatorBuilder: (context, index) => const Gap(0),
                itemCount: context.read<PhotosPermissionProvider>().photoPermissionDataList.length,
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        padding: EdgeInsets.only(left: 16, right: 16, bottom: context.bottomPadding + 16, top: 8),
        child: ElevatedButton(
          onPressed: () {
            context.read<PhotosPermissionProvider>().selectPermission();
          },
          child: const Text("upload"),
        ),
      ),
    );
  }
}
