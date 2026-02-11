import 'package:beemz/di/dependency.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:video_player/video_player.dart';

import '../../../widgets/new/src/chewie_player.dart';

class VideoWidget extends StatefulWidget {
  final bool play;
  final VideoResponse videoResponse;
  final String baseUrlPath;
  final String id;

  const VideoWidget(
      {Key? key,
      required this.play,
      required this.videoResponse,
      required this.baseUrlPath,
      required this.id})
      : super(key: key);

  @override
  _VideoWidgetState createState() => _VideoWidgetState();
}

class _VideoWidgetState extends State<VideoWidget> with RouteAware {
  late VideoPlayerController _videoPlayerController;
  late ChewieController? chewieController;

  late Future<void> _initializeVideoPlayerFuture;

  @override
  void initState() {
    print("${widget.baseUrlPath} baseUrlPath-------------------------------");
    super.initState();
    initializeVideoPlayer();
  }

  @override
  void didUpdateWidget(VideoWidget oldWidget) {
    print("${oldWidget.play} oldWidget-------------------------------");
    if (oldWidget.play != widget.play) {
      if (widget.play) {
        _videoPlayerController.play();
        _videoPlayerController.setLooping(false);
      } else {
        _videoPlayerController.pause();
      }
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  void didPushNext() {
    // print("didPushNext");
    super.didPushNext();
    _videoPlayerController.pause();
  }

  @override
  void dispose() {
    _videoPlayerController.dispose();
    chewieController?.dispose();
    super.dispose();
  }

  Future<void> initializeVideoPlayer() async {
    // ignore: deprecated_member_use
    _videoPlayerController = VideoPlayerController.network(
        "${widget.baseUrlPath}${widget.videoResponse.video}");
    _initializeVideoPlayerFuture =
        _videoPlayerController.initialize().then((value) {
      chewieController = ChewieController(
          fullScreenByDefault: false,
          videoPlayerController: _videoPlayerController,
          autoPlay: true,
          looping: true,
          deviceOrientationsOnEnterFullScreen: [DeviceOrientation.portraitUp]);
      if (widget.play) {
        _videoPlayerController.play();
        _videoPlayerController.setLooping(true);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _initializeVideoPlayerFuture,
      builder: (context, snapshot) {
        return (snapshot.connectionState == ConnectionState.done)
            ? Chewie(
                key: Key(widget.id.toString() ?? ''),
                controller: chewieController!,
              )
            :

            // AppImage.network(
            //     "${Singletons.I.environment.config.postVideoThumbnail}${widget.videoResponse.thumbnail}",
            //     fit: BoxFit.cover,
            //   );

            CachedNetworkImage(
                imageUrl:
                    "${Singletons.I.environment.config.postVideoThumbnail}${widget.videoResponse.thumbnail}",
                imageBuilder: (context, imageProvider) => Container(
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: imageProvider,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              );
      },
    );
  }
}
