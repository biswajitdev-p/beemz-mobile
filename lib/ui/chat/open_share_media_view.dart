import 'dart:io';

import 'package:beemz/common/status_name.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/ui/chat/send_local_share_view.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:open_filex/open_filex.dart';
import 'package:photo_view/photo_view.dart';
import 'package:provider/provider.dart';
import 'package:receive_sharing_intent/receive_sharing_intent.dart';
import 'package:resources/resources.dart';

part 'open_share_media_provider.dart';

class OpenShareMediaView extends StatefulWidget {
  const OpenShareMediaView({Key? key}) : super(key: key);

  static const String routeName = "/open_share_media_view";

  static Widget builder(BuildContext context) {
    var args = context.args as List<SharedMediaFile>?;
   // Log.debug("GetShareFilePath: $args");
    return ChangeNotifierProvider(
      create: (context) => OpenShareMediaProvider(context, shareMediaList: args ?? []),
      child: const OpenShareMediaView(),
    );
  }

  @override
  State<OpenShareMediaView> createState() => _OpenShareMediaViewState();
}

class _OpenShareMediaViewState extends State<OpenShareMediaView> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          backgroundColor: AppColor.black,
          body: Stack(
            children: [
              PageView.builder(
                itemBuilder: (BuildContext context, int index) {
                  var imageVideoData = (context.read<OpenShareMediaProvider>().localShareMediaList ?? [])[index];
                  return Stack(
                    children: [
                      imageVideoData.sharedReceivedMediaType == SharedMediaType.image.index
                          ? Image.file(
                              File(imageVideoData.localPath),
                              fit: BoxFit.contain,
                              height: context.height,
                              width: context.width,
                            )
                          : Image.file(
                              File(imageVideoData.thumbnail ?? ""),
                              fit: BoxFit.contain,
                              height: context.height,
                              width: context.width,
                            ),
                      if (imageVideoData.sharedReceivedMediaType == SharedMediaType.video.index && (imageVideoData.thumbnail ?? "").isNotEmpty) ...[
                        InkWell(
                          onTap: () {
                            openFile(imageVideoData.localPath);
                          },
                          child: Align(
                            alignment: Alignment.center,
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(color: Colors.black.withOpacity(0.5), shape: BoxShape.circle),
                              height: 48,
                              width: 48,
                              child: const AppImage.asset(
                                AppImages.playIcon,
                                color: AppColor.white,
                                height: 24,
                                width: 24,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  );
                },
                itemCount: (context.read<OpenShareMediaProvider>().localShareMediaList ?? []).length,
                controller: context.read<OpenShareMediaProvider>().pageController,
                onPageChanged: (values) {
                 // Log.debug("GetPageChangeIndex: $values");
                },
              ),
              Positioned(
                top: 0,
                left: 0,
                child: InkWell(
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Icon(
                      Icons.arrow_back,
                      size: 30,
                      color: context.colorScheme.surface,
                    ),
                  ),
                ),
              ),
            ],
          ),
          floatingActionButton: Container(
            margin: EdgeInsetsDirectional.only(bottom: context.mediaQueryPadding.bottom),
            child: FloatingActionButton(
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadiusDirectional.circular(30)),
              onPressed: () {
                context.read<OpenShareMediaProvider>().openLocalShareView();
              },
              child: Container(
                height: 46,
                width: 46,
                padding: const EdgeInsetsDirectional.all(12),
                decoration: BoxDecoration(
                  color: context.colorScheme.primary,
                  shape: BoxShape.circle,
                ),
                child: const AppImage.asset(AppImages.chatSend),
              ),
            ),
          )),
    );
  }
}
