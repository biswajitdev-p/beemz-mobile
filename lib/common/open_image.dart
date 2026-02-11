import 'package:beemz/di/dependency.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:photo_view/photo_view.dart';
import 'package:resources/resources.dart';

class OpenImage extends StatelessWidget {
  final String userImage;
  final bool isSocialPost;

  const OpenImage({super.key, required this.userImage, this.isSocialPost = false});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColor.black,
        body: Stack(
          children: [
            PhotoView(
              minScale: PhotoViewComputedScale.contained,
              imageProvider:
                  CachedNetworkImageProvider(isSocialPost ? userImage : Singletons.I.environment.config.imageUrl + userImage, 
              //     headers: {
              //   "accept": "application/json; charset=utf-8",
              //   "authorization": "Bearer ${Singletons.I.pref.userToken}",
              //   "content-type": "application/json"
              // }
              ),
            ),
            Align(
              alignment: Alignment.topRight,
              child: InkWell(
                onTap: () {
                  Navigator.of(context).pop();
                },
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Icon(
                    Icons.cancel,
                    size: 30,
                    color: context.colorScheme.surface,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
