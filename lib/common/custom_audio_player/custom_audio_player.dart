import 'dart:async';
import 'dart:io';

import 'package:audio_video_progress_bar/audio_video_progress_bar.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:beemz/di/dependency.dart';

import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:path_provider/path_provider.dart';
import 'package:resources/resources.dart';
import 'package:path/path.dart' as path;

class CustomAudioPlayer extends StatefulWidget {
  final String filePath;
  final String serverFilePath;
  final Duration voiceDuration;

  const CustomAudioPlayer({
    required this.filePath,
    required this.serverFilePath,
    required this.voiceDuration,
    super.key,
  });

  @override
  State<CustomAudioPlayer> createState() => _CustomAudioPlayerState();
}

class _CustomAudioPlayerState extends State<CustomAudioPlayer> {
  AudioPlayer audioPlayer = AudioPlayer();
  late Duration duration = widget.voiceDuration;
  Duration position = Duration.zero;
  var isPlaying = false;
  var isPause = false;
  double setVolume = 1;
  bool isFullVolume = true;
  // late AudioPlayerManager manager;
  double currentSliderValue = 0.0;

  @override
  void initState() {
    super.initState();
  }

  /*Future<void> init() async {
    FlutterAudioOutput.setListener(() async {
      Log.debug("-----changed-------");
      await _getInput();
      setState(() {});
    });

    await _getInput();
    if (!mounted) return;
    setState(() {});
  }

  _getInput() async {
    _currentInput = await FlutterAudioOutput.getCurrentOutput();
    Log.debug("current:$_currentInput");
    _availableInputs = await FlutterAudioOutput.getAvailableInputs();
    Log.debug("available $_availableInputs");
  }*/

  @override
  void dispose() {
    audioPlayer.stop();
    super.dispose();
  }

//  Future play() async {
//     setState(() {
//       isPlaying = true;
//     });
//    if (widget.filePath.isNotEmpty && await File(widget.filePath).exists()) {
//         await audioPlayer.play(DeviceFileSource(widget.filePath), volume: setVolume);
//       } else {
//         var downloadPath =  "${(await getApplicationDocumentsDirectory()).path}/voice_note/${path.basename(widget.serverFilePath)}";
//         Log.debug("GetDownloadPath: $downloadPath");

//         if (await File(downloadPath).exists()) {
//           await audioPlayer.play(DeviceFileSource(downloadPath),
//               volume: setVolume);
//         } else {
//           Singletons.I.dio.download(
//             "${Singletons.I.environment.config.chatAttachmentUrl}audio/${widget.serverFilePath}",
//             downloadPath,
//             onReceiveProgress: (progress, total) async {
//               if ((progress / total * 100).toStringAsFixed(0) == "100") {
//                 Log.debug("DownloadSuccess");
//                 await audioPlayer.play(DeviceFileSource(downloadPath),
//                     volume: setVolume);
//               }
//             },
//           );
//         }

//       }

//   }

  // Future play() async {
  //   debugPrint('1111111111111111-------------------->>>>>>>>>');
  //   //if (Platform.isAndroid) {

  //   if (widget.filePath.isNotEmpty && await File(widget.filePath).exists()) {
  //     debugPrint('22222222222-------------------->>>>>>>>>');

  //     setState(() {
  //       isPlaying = true;
  //     });

  //     audioPlayer.onDurationChanged.listen((d) {
  //       setState(() {
  //         duration = d;
  //       });
  //     });

  //     audioPlayer.onPositionChanged.listen((p) {
  //       setState(() {
  //         position = p;
  //         currentSliderValue = position.inSeconds.toDouble();
  //         debugPrint('currentSlider --------------->>>>${currentSliderValue}');
  //       });
  //     });

  //     audioPlayer.onPlayerComplete.listen((event) {
  //       setState(() {
  //         isPlaying = false;
  //         isPause = false;
  //         duration = widget.voiceDuration;
  //       });
  //       audioPlayer.stop();
  //       duration = widget.voiceDuration;
  //     });

  //     // await audioPlayer.play(UrlSource(
  //     //     'https://api.beemxyz.com/uploads/audio/${widget.serverFilePath}'));

  //     // await audioPlayer.play(DeviceFileSource(widget.filePath),
  //     //     volume: setVolume);
  //     // await audioPlayer.play(UrlSource('https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3'));
  //     // await audioPlayer.play(UrlSource('https://api.beemxyz.com/uploads/audio/Freemusic.mp3'));
  //     await audioPlayer.play(UrlSource(
  //         'https://api.beemxyz.com/uploads/audio/${widget.serverFilePath}'));

  //     // https://api.beemxyz.com/uploads/audio/bcc03fed75824673c4980b876fd1ea09-1709555578742.m4a

  //     debugPrint(
  //         'link--------------->>>> https://api.beemxyz.com/uploads/audio/${widget.serverFilePath}');
  //     debugPrint('filePath--------------->>>> ${widget.filePath}');
  //     debugPrint('filePath--------------->>>> ${widget.serverFilePath}');
  //     debugPrint('filePath--------------->>>> ${widget.voiceDuration}');
  //   } else {
  //     debugPrint('3333333333333-------------------->>>>>>>>>');

  //     debugPrint('else--------------->>>> ');

  //     var downloadPath =
  //         "${(await getApplicationDocumentsDirectory()).path}/voice_note/${path.basename(widget.serverFilePath)}";
  //     // Log.debug("GetDownloadPath: $downloadPath");

  //     if (await File(downloadPath).exists()) {
  //       await audioPlayer.play(DeviceFileSource(downloadPath),
  //           volume: setVolume);
  //     } else {
  //       Singletons.I.dio.download(
  //         "${Singletons.I.environment.config.chatAttachmentUrl}audio/${widget.serverFilePath}",
  //         downloadPath,
  //         onReceiveProgress: (progress, total) async {
  //           if ((progress / total * 100).toStringAsFixed(0) == "100") {
  //             // Log.debug("DownloadSuccess");
  //             await audioPlayer.play(DeviceFileSource(downloadPath),
  //                 volume: setVolume);
  //           }
  //         },
  //       );
  //     }
  //     //await audioPlayer.play(UrlSource("${Singletons.I.environment.config.chatAttachmentUrl}audio/${widget.serverFilePath}"),volume: setVolume);
  //   }
  //   /*} else {
  //     Log.debug("iOSPlayWithThis: ${Singletons.I.environment.config.chatAttachmentUrl}audio/${widget.serverFilePath}");

  //     var downloadPath =  "${(await getApplicationDocumentsDirectory()).path}/voice_note/${path.basename(widget.serverFilePath)}";
  //     Log.debug("GetDownloadPath: $downloadPath");

  //     Singletons.I.dio.download(
  //       "${Singletons.I.environment.config.chatAttachmentUrl}audio/${widget.serverFilePath}",
  //       downloadPath,
  //       onReceiveProgress: (progress, total) async {
  //         if ((progress / total * 100).toStringAsFixed(0) == "100") {
  //           Log.debug("DownloadSuccess");
  //           await audioPlayer.play(DeviceFileSource(downloadPath),
  //               volume: setVolume);
  //         }
  //       },
  //     );
  //   }*/
  // }

  Future<void> play() async {
    print("i am in play function -------------------------------");
    // Check if the local file path is not empty and the file exists.
    if (widget.filePath.isNotEmpty && await File(widget.filePath).exists()) {
      print("i tttttuyftuyftueiwtfui------");
      setState(() {
        isPlaying = true;
      });
      // Subscribe to audio player state changes.
      audioPlayer.onDurationChanged.listen((d) {
        print("${d} dddddddddddddd--------------------------------");
        setState(() {
          duration = d;
        });
      });
      audioPlayer.onPositionChanged.listen((p) {
        setState(() {
          position = p;
          currentSliderValue = position.inSeconds.toDouble();
        });
      });
      audioPlayer.onPlayerComplete.listen((event) {
        setState(() {
          isPlaying = false;
          isPause = false;
          position = Duration.zero; // Reset position to start.
        });
        audioPlayer.stop();
      });

      // Attempt to play the audio from the URL.
      try {
        await audioPlayer.play(UrlSource(
            '${Singletons.I.environment.config.chatAttachmentUrl}audio/${widget.serverFilePath}'));
      } catch (e) {
        // Handle error, such as logging or showing an error message.
        print("Error playing audio: $e");
        setState(() {
          isPlaying = false;
        });
      }
    } else {
      // The local file does not exist; attempt to download it.
      String downloadPath =
          "${(await getApplicationDocumentsDirectory()).path}/voice_note/${path.basename(widget.serverFilePath)}";
      double downloadProgress = 0.0;

// File does not exist locally, proceed to download.
      try {
        await Singletons.I.dio.download(
          "${Singletons.I.environment.config.chatAttachmentUrl}audio/${widget.serverFilePath}",
          downloadPath,
          onReceiveProgress: (progress, total) {
            // Calculate download progress
            setState(() {
              downloadProgress = progress / total;
            });
          },
        );

        await audioPlayer.play(DeviceFileSource(downloadPath),
            volume: setVolume);

        setState(() {
          downloadProgress = 1.0;
          isPlaying = true;
        });

        audioPlayer.onDurationChanged.listen((d) {
          print("${d} dddddddddddddd--------------------------------");
          setState(() {
            duration = d;
          });
        });

        audioPlayer.onPositionChanged.listen((p) {
          setState(() {
            position = p;
            currentSliderValue = position.inSeconds.toDouble();
          });
        });

        audioPlayer.onPlayerComplete.listen((event) {
          setState(() {
            isPlaying = false;
            isPause = false;
            position = Duration.zero;
          });
          audioPlayer.stop();
        });
      } catch (e) {
        print("Error downloading or playing audio: $e");
      }

      LinearProgressIndicator(
        value: downloadProgress,
      );
    }
  }

  Future pause() async {
    setState(() {
      isPause = true;
      isPlaying = false;
    });
    await audioPlayer.pause();
  }

  Future resume() async {
    setState(() {
      isPlaying = true;
      isPause = false;
    });
    await audioPlayer.resume();
  }

  void seekToSecond(int second) {
    Duration newDuration = Duration(seconds: second);
    audioPlayer.seek(newDuration);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              //  Text('Total Duration: ${duration.inSeconds} seconds'),
              //  Text('Current Position: ${position.inSeconds} seconds'),
              Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                        color: context.colorScheme.background,
                        borderRadius:
                            const BorderRadius.all(Radius.circular(60))),
                    child: Center(
                      child: IconButton(
                        highlightColor: Colors.transparent,
                        splashColor: Colors.transparent,
                        onPressed: () {
                          debugPrint('onClick-------------------->>>>>>>>>');

                          isPlaying
                              ? pause()
                              : isPause
                                  ? resume()
                                  : play();
                        },
                        visualDensity: VisualDensity.compact,
                        icon: AppImage.circleAsset(
                          isPlaying
                              ? AppImages.pauseIcon
                              : isPause
                                  ? AppImages.resumeVoice
                                  : AppImages.playVoice,
                          size: 25,
                          color: context.colorScheme.primary,
                        ),
                      ),
                    ),
                  ),
                  const Gap(8),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: SizedBox(
                      width: context.height / 6.2,
                      child: ProgressBar(
                        progress: position,
                        total: duration,
                        onSeek: (value) {
                          audioPlayer.seek(value);
                        },
                        progressBarColor: AppColor.black,
                        baseBarColor: AppColor.enable.withOpacity(0.5),
                        thumbColor: AppColor.black,
                        barHeight: 3.0,
                        thumbRadius: 5.0,
                      ),
                    ),
                  ),
                  const Gap(8),
                  Container(
                    height: 30,
                    width: 30,
                    decoration: BoxDecoration(
                        color: context.colorScheme.background,
                        borderRadius:
                            const BorderRadius.all(Radius.circular(30))),
                    child: Center(
                      child: IconButton(
                        highlightColor: Colors.transparent,
                        splashColor: Colors.transparent,
                        onPressed: () async {
                          /*await _getInput();
                      if (_currentInput.port == AudioPort.speaker) {
                        isFullVolume =
                            await FlutterAudioOutput.changeToReceiver();
                        setState(() {
                          isFullVolume = false;
                        });
                        print("change to Receiver :$isFullVolume");
                      } else {
                        isFullVolume =
                            await FlutterAudioOutput.changeToSpeaker();
                        setState(() {
                          isFullVolume = true;
                        });
                        print("change to Speaker :$isFullVolume");
                      }*/
                          setState(() {
                            if (!isPlaying) {
                              if (isFullVolume) {
                                isFullVolume = false;
                                setVolume = 0.1;
                              } else {
                                isFullVolume = true;
                                setVolume = 1;
                              }
                            }
                          });
                        },
                        visualDensity: VisualDensity.compact,
                        icon: AppImage.circleAsset(
                          isFullVolume
                              ? AppImages.loudEnable
                              : AppImages.loudDisable,
                          size: 15,
                          color: context.colorScheme.primary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ]));
  }
}


//  my code -----------------------------------------------
// class CustomAudioPlayer extends StatefulWidget {
//   final String filePath;
//   final String serverFilePath;
//   final Duration voiceDuration;
//
//   const CustomAudioPlayer({
//     required this.filePath,
//     required this.serverFilePath,
//     required this.voiceDuration,
//     Key? key,
//   }) : super(key: key);
//
//   @override
//   State<CustomAudioPlayer> createState() => _CustomAudioPlayerState();
// }
//
// class _CustomAudioPlayerState extends State<CustomAudioPlayer> {
//   late AudioPlayerManager audioPlayerManager;
//
//   @override
//   void initState() {
//     super.initState();
//     audioPlayerManager = AudioPlayerManager();
//     audioPlayerManager.init(
//         'https://api.beemxyz.com/uploads/audio/${widget.serverFilePath}');
//   }
//
//   @override
//   void dispose() {
//     audioPlayerManager.dispose();
//     super.dispose();
//   }
//
//   Future<void> play() async {
//     audioPlayerManager.init(
//         'https://api.beemxyz.com/uploads/audio/${widget.serverFilePath}');
//     await audioPlayerManager.player.play();
//   }
//   Future<void> pause() async {
//     await audioPlayerManager.player.pause();
//   }
//
//   Future<void> resume() async {
//     await audioPlayerManager.player.stop();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(8.0),
//       child: StreamBuilder<DurationState>(
//         stream: audioPlayerManager.durationState,
//         builder: (context, snapshot) {
//           final durationState = snapshot.data;
//           final currentPosition = durationState?.progress ?? Duration.zero;
//           final totalDuration = durationState?.total ?? Duration.zero;
//           debugPrint(
//               'currentposition --------------------->>> ${currentPosition}');
//           return Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.end,
//             children: [
//               Row(
//                 children: [
//                   Container(
//                     decoration: BoxDecoration(
//                       color: context.colorScheme.background,
//                       borderRadius: const BorderRadius.all(Radius.circular(60)),
//                     ),
//                     child: Center(
//                       child: IconButton(
//                         highlightColor: Colors.transparent,
//                         splashColor: Colors.transparent,
//                         onPressed: () {
//                           audioPlayerManager.player.playing
//                               ? pause()
//                               // : audioPlayerManager.player.
//                               // ? resume()
//                               : play();
//                         },
//                         visualDensity: VisualDensity.compact,
//                         icon: AppImage.circleAsset(
//                           audioPlayerManager.player.playing
//                               ? AppImages.pauseIcon
//                               // : audioPlayerManager.isPaused
//                               // ? AppImages.resumeVoice
//                               : AppImages.playVoice,
//                           size: 25,
//                           color: context.colorScheme.primary,
//                         ),
//                       ),
//                     ),
//                   ),
//                   const Gap(8),
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 6),
//                     child: SizedBox(
//                       width: context.height / 6.2,
//                       child: ProgressBar(
//                         progress: currentPosition,
//                         buffered: durationState?.buffered ?? Duration.zero,
//                         total: totalDuration,
//                         onSeek: audioPlayerManager.player.seek,
//                         progressBarColor: AppColor.black,
//                         baseBarColor: AppColor.enable.withOpacity(0.5),
//                         thumbColor: AppColor.black,
//                         barHeight: 3.0,
//                         thumbRadius: 5.0,
//                       ),
//                     ),
//                   ),
//                   const Gap(8),
//                   Container(
//                     height: 30,
//                     width: 30,
//                     decoration: BoxDecoration(
//                       color: context.colorScheme.background,
//                       borderRadius: const BorderRadius.all(Radius.circular(30)),
//                     ),
//                     child: Center(
//                       child: IconButton(
//                         highlightColor: Colors.transparent,
//                         splashColor: Colors.transparent,
//                         onPressed: () async {
//                           setState(() {
//                             if (!audioPlayerManager.player.playing) {
//                               audioPlayerManager.player.volume;
//                             }
//                           });
//                         },
//                         visualDensity: VisualDensity.compact,
//                         icon: AppImage.circleAsset(
//                           // audioPlayerManager.durationState.
//                           //     ?
//                           AppImages.loudEnable,
//                           // : AppImages.loudDisable,
//                           size: 15,
//                           color: context.colorScheme.primary,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           );
//         },
//       ),
//     );
//   }
// }
