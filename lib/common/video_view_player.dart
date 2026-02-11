import 'package:beemz/di/dependency.dart';
import 'package:beemz/ui/feed/common_view/video_view.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:photo_view/photo_view.dart';
import 'package:resources/resources.dart';

class OpenVideoView extends StatefulWidget {
  const OpenVideoView({Key? key, required this.userVideo, required this.baseUrlPath}) : super(key: key);

  final VideoResponse userVideo;
  final String baseUrlPath;

  @override
  State<OpenVideoView> createState() => _OpenVideoViewState();
}

class _OpenVideoViewState extends State<OpenVideoView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: context.colorScheme.onSurfaceVariant,
        appBar: AppBar(
          title: const Text(""),
          backgroundColor: AppColor.black,
          leading: InkWell(
            onTap: () {
              Navigator.of(context).pop();
            },
            child: AppImage.asset(
              AppImages.backArrow,
              color: context.colorScheme.surface,
            ),
          ),
          elevation: 0,
        ),
        body:
            VideoWidget(play: true, videoResponse: widget.userVideo, id: "12",baseUrlPath:widget.baseUrlPath));
  }
}
